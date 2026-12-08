.include "arena.inc"

.equ GUEST_NEON_ITERS, 64
.equ GUEST_SLICE,      32

// SoA array offsets relative to OFF_GUESTS (each 4KB = 0x1000)
.equ G_X,              0x0000
.equ G_Z,              0x1000
.equ G_Y,              0x2000
.equ G_VX,             0x3000
.equ G_VZ,             0x4000
.equ G_TX,             0x5000
.equ G_TZ,             0x6000
.equ G_STATE,          0x7000
.equ G_TIMER,          0x8000
.equ G_COLOR,          0x9000
.equ G_PHASE,          0xA000
.equ G_DIR,            0xB000
.equ G_SLOT,           0xC000

// Guest states
.equ GS_WALK,          0
.equ GS_TO_QUEUE,      1
.equ GS_IN_QUEUE,      2
.equ GS_RIDING,        3

// Train offsets (relative to OFF_TRAIN)
.equ TR_STATE,         0x08
.equ TR_BOARD_TMR,     0x0C
.equ TR_CARS,          0x20

.section __TEXT,__const
.p2align 2
k_guest_palette:
    .long 0xFFE63B3B, 0xFF3B82F6, 0xFFF59E0B, 0xFF10B981
    .long 0xFFEC4899, 0xFF8B5CF6, 0xFFF97316, 0xFF06B6D4
    .long 0xFFEF4444, 0xFF84CC16, 0xFFEAB308, 0xFF6366F1

k_dir_dx:   .float  1.0, -1.0,  0.0,  0.0
k_dir_dz:   .float  0.0,  0.0,  1.0, -1.0

k_g_one:        .float 1.0
k_g_max:        .float 47.0
k_g_eight:      .float 8.0
k_g_half:       .float 0.5
k_g_jitter_lo:  .float 0.2
k_g_jitter_s:   .float 0.6
k_g_speed_base: .float 1.6
k_g_speed_var:  .float 0.6
k_g_lookahead:  .float 0.55
k_g_q_x:        .float 24.5
k_g_q_z:        .float 21.5
k_g_exit_x:     .float 23.2
k_g_exit_z:     .float 22.8
k_g_seat_side:  .float 0.17
k_g_seat_up:    .float 0.15
k_g_seat_fore:  .float 0.22
k_g_q_z0:       .float 20.15
k_g_q_step:     .float 0.28
k_g_q_xoff:     .float 0.26
k_g_inv255:     .float 0.0039215686

.text
.p2align 2

// ---------------------------------------------------------------------------
// void _guests_init(void *arena [x0])
// Spawns 1,024 guests across walkable path/queue tiles in SoA arrays
// ---------------------------------------------------------------------------
.global _guests_init
_guests_init:
    stp x29, x30, [sp, #-64]!
    mov x29, sp
    stp x19, x20, [sp, #16]
    stp x21, x22, [sp, #32]
    stp x23, x24, [sp, #48]

    mov x19, x0
    ADD_PAGE x20, x19, OFF_TERRAIN_T
    ADD_PAGE x21, x19, OFF_SCRATCH      // store list of walkable (ix, iz) pairs

    // Collect all TILE_PATH (1) and TILE_QUEUE (3) cells in [1..47] x [1..47]
    mov w22, #0                         // tile_count
    mov w1, #1                          // iz
.Lgi_scan_z:
    mov w2, #1                          // ix
.Lgi_scan_x:
    lsl w3, w1, #6
    add w3, w3, w2
    ldrb w4, [x20, w3, uxtw]
    cmp w4, #TILE_PATH
    b.eq .Lgi_add_tile
    cmp w4, #TILE_QUEUE
    b.ne .Lgi_next_cell
.Lgi_add_tile:
    orr w5, w2, w1, lsl #8              // pack ix | (iz << 8)
    str w5, [x21, w22, uxtw #2]
    add w22, w22, #1
.Lgi_next_cell:
    add w2, w2, #1
    cmp w2, #48
    b.lt .Lgi_scan_x
    add w1, w1, #1
    cmp w1, #48
    b.lt .Lgi_scan_z

    // Fallback if 0 path tiles found
    cbnz w22, 1f
    mov w5, #(24 | (24 << 8))
    str w5, [x21]
    mov w22, #1
1:
    ADD_PAGE x23, x19, OFF_GUESTS
    mov w24, #0                         // guest idx i = 0..1023

.Lgi_spawn_loop:
    mov x0, x19
    bl _math_xorshift32
    mov w1, w0                          // rng1

    udiv w2, w1, w22
    msub w2, w2, w22, w1                // tile_idx = rng1 % tile_count
    ldr w3, [x21, w2, uxtw #2]
    and w4, w3, #0xFF                   // ix
    ubfx w5, w3, #8, #8                 // iz

    // x = ix + 0.2 + ((rng >> 8) & 255)/255 * 0.6
    // z = iz + 0.2 + ((rng >> 16) & 255)/255 * 0.6
    adrp x6, k_g_jitter_lo@PAGE
    add x6, x6, k_g_jitter_lo@PAGEOFF
    ldr s16, [x6, #0]                   // 0.2
    ldr s17, [x6, #4]                   // 0.6
    adrp x7, k_g_inv255@PAGE
    add x7, x7, k_g_inv255@PAGEOFF
    ldr s18, [x7]                       // 1/255

    ubfx w6, w1, #8, #8
    scvtf s0, w6
    fmul s0, s0, s18
    fmul s0, s0, s17
    fadd s0, s0, s16
    scvtf s1, w4
    fadd s0, s0, s1                     // gx

    ubfx w6, w1, #16, #8
    scvtf s1, w6
    fmul s1, s1, s18
    fmul s1, s1, s17
    fadd s1, s1, s16
    scvtf s2, w5
    fadd s1, s1, s2                     // gz

    add x8, x23, #G_X
    str s0, [x8, w24, uxtw #2]
    add x8, x23, #G_Z
    str s1, [x8, w24, uxtw #2]

    // Terrain height y
    mov x0, x19
    bl _math_terrain_height
    add x8, x23, #G_Y
    str s0, [x8, w24, uxtw #2]

    // Random dir 0..3 & speed
    mov x0, x19
    bl _math_xorshift32
    and w6, w0, #3
    add x8, x23, #G_DIR
    str w6, [x8, w24, uxtw #2]

    adrp x7, k_dir_dx@PAGE
    add x7, x7, k_dir_dx@PAGEOFF
    ldr s2, [x7, w6, uxtw #2]
    add x7, x7, #16
    ldr s3, [x7, w6, uxtw #2]

    ubfx w7, w0, #4, #8
    scvtf s4, w7
    fmul s4, s4, s18
    adrp x9, k_g_speed_base@PAGE
    add x9, x9, k_g_speed_base@PAGEOFF
    ldp s5, s6, [x9]                    // 1.6, 0.6
    fmadd s4, s4, s6, s5                // speed
    fmul s2, s2, s4
    fmul s3, s3, s4

    add x8, x23, #G_VX
    str s2, [x8, w24, uxtw #2]
    add x8, x23, #G_VZ
    str s3, [x8, w24, uxtw #2]

    // Palette color (i % 12)
    mov w7, #12
    udiv w9, w24, w7
    msub w9, w9, w7, w24
    adrp x10, k_guest_palette@PAGE
    add x10, x10, k_guest_palette@PAGEOFF
    ldr w11, [x10, w9, uxtw #2]
    add x8, x23, #G_COLOR
    str w11, [x8, w24, uxtw #2]

    // State: every 6th guest starts wanting to queue (GS_TO_QUEUE = 1), else GS_WALK = 0
    mov w7, #6
    udiv w9, w24, w7
    msub w9, w9, w7, w24
    cmp w9, #0
    mov w10, #GS_TO_QUEUE
    mov w11, #GS_WALK
    csel w10, w10, w11, eq
    add x8, x23, #G_STATE
    str w10, [x8, w24, uxtw #2]

    // Phase
    ubfx w7, w0, #12, #8
    scvtf s4, w7
    fmul s4, s4, s18
    fmov s5, #6.0
    fmul s4, s4, s5
    add x8, x23, #G_PHASE
    str s4, [x8, w24, uxtw #2]

    add x8, x23, #G_TIMER
    str wzr, [x8, w24, uxtw #2]
    add x8, x23, #G_SLOT
    str wzr, [x8, w24, uxtw #2]

    add w24, w24, #1
    cmp w24, #GUEST_COUNT
    b.lt .Lgi_spawn_loop

    ldp x23, x24, [sp, #48]
    ldp x21, x22, [sp, #32]
    ldp x19, x20, [sp, #16]
    ldp x29, x30, [sp], #64
    ret

// ---------------------------------------------------------------------------
// void _guests_tick(void *arena [x0])
// 1) NEON 4-wide SoA integration across all 1,024 guests
// 2) Distributed-tick pathfinding (128 guests/tick)
// 3) Boarding/disembark/riding sync + terrain height update
// ---------------------------------------------------------------------------
.global _guests_tick
_guests_tick:
    stp x29, x30, [sp, #-80]!
    mov x29, sp
    stp x19, x20, [sp, #16]
    stp x21, x22, [sp, #32]
    stp x23, x24, [sp, #48]
    stp x25, x26, [sp, #64]

    mov x19, x0
    add x20, x19, #OFF_ENGINE
    ADD_PAGE x21, x19, OFF_GUESTS

    // -----------------------------------------------------------------
    // Pass 1: NEON 4-wide position & phase integration (all 1,024)
    // -----------------------------------------------------------------
    ldr s0, [x19, #IN_DT]
    dup v4.4s, v0.s[0]                  // dt
    adrp x1, k_g_one@PAGE
    add x1, x1, k_g_one@PAGEOFF
    ldr s1, [x1, #0]                    // 1.0
    ldr s2, [x1, #4]                    // 47.0
    ldr s3, [x1, #8]                    // 8.0
    fmul s3, s3, s0                     // 8.0 * dt
    dup v5.4s, v1.s[0]                  // min 1.0
    dup v6.4s, v2.s[0]                  // max 47.0
    dup v7.4s, v3.s[0]                  // phase_step

    add x2, x21, #G_X
    add x3, x21, #G_Z
    add x4, x21, #G_VX
    add x5, x21, #G_VZ
    add x6, x21, #G_PHASE

    mov w7, #GUEST_NEON_ITERS
.Lgt_neon_loop:
    ldr q0, [x2]
    ldr q1, [x4], #16
    fmla v0.4s, v1.4s, v4.4s
    fmax v0.4s, v0.4s, v5.4s
    fmin v0.4s, v0.4s, v6.4s
    str q0, [x2], #16

    ldr q0, [x3]
    ldr q1, [x5], #16
    fmla v0.4s, v1.4s, v4.4s
    fmax v0.4s, v0.4s, v5.4s
    fmin v0.4s, v0.4s, v6.4s
    str q0, [x3], #16

    ldr q0, [x6]
    fadd v0.4s, v0.4s, v7.4s
    str q0, [x6], #16

    subs w7, w7, #1
    b.ne .Lgt_neon_loop

    // -----------------------------------------------------------------
    // Pass 2: Distributed-tick path AI (32 guests/tick)
    // -----------------------------------------------------------------
    ldr w1, [x20, #ENG_TICKS]
    and w1, w1, #7
    lsl w22, w1, #5                     // start_idx = (ticks & 7) * 32
    add w23, w22, #GUEST_SLICE          // end_idx
    ADD_PAGE x24, x19, OFF_TERRAIN_T

    mov w25, w22
.Lgt_ai_loop:
    add x1, x21, #G_STATE
    ldr w2, [x1, w25, uxtw #2]          // state
    cmp w2, #GS_WALK
    b.eq .Lgt_ai_move
    cmp w2, #GS_TO_QUEUE
    b.ne .Lgt_ai_next

.Lgt_ai_move:
    add x3, x21, #G_X
    ldr s16, [x3, w25, uxtw #2]         // gx
    add x4, x21, #G_Z
    ldr s17, [x4, w25, uxtw #2]         // gz
    fcvtzs w3, s16                      // ix
    fcvtzs w4, s17                      // iz
    lsl w5, w4, #6
    add w5, w5, w3
    ldrb w6, [x24, w5, uxtw]            // current tile

    // Enter queue if standing on TILE_QUEUE (3)
    cmp w6, #TILE_QUEUE
    b.ne .Lgt_chk_off_path
    mov w7, #GS_IN_QUEUE
    str w7, [x1, w25, uxtw #2]
    add x7, x21, #G_VX
    str wzr, [x7, w25, uxtw #2]
    add x7, x21, #G_VZ
    str wzr, [x7, w25, uxtw #2]
    b .Lgt_ai_next

.Lgt_chk_off_path:
    // If not on TILE_PATH, steer back toward central park (24.5, 24.5)
    cmp w6, #TILE_PATH
    b.eq .Lgt_on_path
    adrp x7, k_g_q_x@PAGE
    add x7, x7, k_g_q_x@PAGEOFF
    ldr s18, [x7]                       // 24.5
    fsub s19, s18, s16
    fsub s20, s18, s17
    fmul s21, s19, s19
    fmadd s21, s20, s20, s21
    LOAD_F32 s22, w7, 0x3A83126F
    fadd s21, s21, s22
    fsqrt s21, s21
    fmov s22, #2.0
    fdiv s22, s22, s21
    fmul s19, s19, s22
    fmul s20, s20, s22
    add x7, x21, #G_VX
    str s19, [x7, w25, uxtw #2]
    add x7, x21, #G_VZ
    str s20, [x7, w25, uxtw #2]
    b .Lgt_ai_next

.Lgt_on_path:
    // Look ahead 0.55 units along current velocity
    add x7, x21, #G_VX
    ldr s18, [x7, w25, uxtw #2]
    add x8, x21, #G_VZ
    ldr s19, [x8, w25, uxtw #2]
    adrp x9, k_g_lookahead@PAGE
    add x9, x9, k_g_lookahead@PAGEOFF
    ldr s20, [x9]                       // 0.55
    fmadd s21, s18, s20, s16            // ax
    fmadd s22, s19, s20, s17            // az
    fcvtzs w7, s21
    fcvtzs w8, s22
    cmp w7, #1
    b.lt .Lgt_pick_dir
    cmp w7, #47
    b.gt .Lgt_pick_dir
    cmp w8, #1
    b.lt .Lgt_pick_dir
    cmp w8, #47
    b.gt .Lgt_pick_dir

    lsl w9, w8, #6
    add w9, w9, w7
    ldrb w10, [x24, w9, uxtw]           // ahead tile
    cmp w10, #TILE_PATH
    b.eq .Lgt_maybe_turn
    cmp w10, #TILE_QUEUE
    b.eq .Lgt_maybe_turn
    b .Lgt_pick_dir

.Lgt_maybe_turn:
    // Occasionally re-roll direction at path tiles, and let some walkers seek queue
    mov x0, x19
    bl _math_xorshift32
    and w11, w0, #15
    cbnz w11, .Lgt_ai_next
    // 1/16 chance to switch WALK -> TO_QUEUE if rng bit 8 set
    tbnz w0, #8, .Lgt_pick_dir
    cmp w2, #GS_WALK
    b.ne .Lgt_pick_dir
    mov w11, #GS_TO_QUEUE
    str w11, [x1, w25, uxtw #2]

.Lgt_pick_dir:
    // Test 4 cardinal neighbors of (ix, iz) and pick valid one
    mov x0, x19
    bl _math_xorshift32
    mov w12, w0                         // random seed
    and w13, w12, #3                    // start dir
    mov w14, #0                         // best_dir = current or valid
    mov w15, #0                         // attempt 0..3

.Lgt_dir_try:
    add w0, w13, w15
    and w0, w0, #3                      // candidate dir 0..3
    // Compute neighbor (nx, nz)
    mov w7, w3
    mov w8, w4
    cmp w0, #0
    b.ne 1f
    add w7, w7, #1
    b 4f
1:
    cmp w0, #1
    b.ne 2f
    sub w7, w7, #1
    b 4f
2:
    cmp w0, #2
    b.ne 3f
    add w8, w8, #1
    b 4f
3:
    sub w8, w8, #1
4:
    lsl w9, w8, #6
    add w9, w9, w7
    ldrb w10, [x24, w9, uxtw]
    cmp w10, #TILE_QUEUE
    b.eq .Lgt_use_dir
    cmp w10, #TILE_PATH
    b.ne .Lgt_next_try
    // If GS_TO_QUEUE and this direction reduces |nx-24|+|nz-21|, take immediately
    cmp w2, #GS_TO_QUEUE
    b.ne .Lgt_use_dir
    sub w9, w7, #24
    cmp w9, #0
    cneg w9, w9, lt
    sub w10, w8, #21
    cmp w10, #0
    cneg w10, w10, lt
    add w9, w9, w10                     // cand dist
    sub w10, w3, #24
    cmp w10, #0
    cneg w10, w10, lt
    sub w11, w4, #21
    cmp w11, #0
    cneg w11, w11, lt
    add w10, w10, w11                   // cur dist
    cmp w9, w10
    b.le .Lgt_use_dir
    mov w14, w0                         // fallback valid path dir
.Lgt_next_try:
    add w15, w15, #1
    cmp w15, #4
    b.lt .Lgt_dir_try
    mov w0, w14

.Lgt_use_dir:
    add x7, x21, #G_DIR
    str w0, [x7, w25, uxtw #2]
    adrp x7, k_dir_dx@PAGE
    add x7, x7, k_dir_dx@PAGEOFF
    ldr s18, [x7, w0, uxtw #2]
    add x7, x7, #16
    ldr s19, [x7, w0, uxtw #2]
    adrp x9, k_g_speed_base@PAGE
    add x9, x9, k_g_speed_base@PAGEOFF
    ldp s20, s21, [x9]
    ubfx w10, w12, #4, #8
    scvtf s22, w10
    adrp x9, k_g_inv255@PAGE
    add x9, x9, k_g_inv255@PAGEOFF
    ldr s23, [x9]
    fmul s22, s22, s23
    fmadd s20, s22, s21, s20
    fmul s18, s18, s20
    fmul s19, s19, s20
    add x7, x21, #G_VX
    str s18, [x7, w25, uxtw #2]
    add x7, x21, #G_VZ
    str s19, [x7, w25, uxtw #2]

.Lgt_ai_next:
    add w25, w25, #1
    cmp w25, w23
    b.lt .Lgt_ai_loop

    // -----------------------------------------------------------------
    // Pass 3: Station Boarding/Disembark + Seat/Queue/Height Sync
    // -----------------------------------------------------------------
    ADD_PAGE x22, x19, OFF_TRAIN
    ldr w1, [x22, #TR_STATE]
    ldr w2, [x22, #TR_BOARD_TMR]
    mov w23, #0                         // do_board_now = 0
    cmp w1, #1
    b.ne .Lgt_sync_loop_prep
    cmp w2, #89
    b.ne .Lgt_sync_loop_prep
    mov w23, #1                         // train just arrived at station!

.Lgt_sync_loop_prep:
    mov w24, #0                         // queued_cnt
    mov w25, #0                         // riding_cnt
    mov w26, #0                         // boarded_now
    mov w15, #0                         // guest i = 0..1023

    add x10, x21, #G_STATE
    add x11, x21, #G_SLOT
    add x12, x21, #G_X
    add x13, x21, #G_Z
    add x14, x21, #G_Y

.Lgt_sync_loop:
    ldr w3, [x10, w15, uxtw #2]         // state

    // Handle disembark/board if train arrived at station
    cbz w23, .Lgt_no_station_ev
    cmp w3, #GS_RIDING
    b.ne 1f
    // Disembark to park path exit
    mov w3, #GS_WALK
    str w3, [x10, w15, uxtw #2]
    ldr w4, [x11, w15, uxtw #2]         // old seat slot
    and w4, w4, #3
    scvtf s0, w4
    adrp x5, k_g_exit_x@PAGE
    add x5, x5, k_g_exit_x@PAGEOFF
    ldp s1, s2, [x5]                    // 23.2, 22.8
    adrp x5, k_g_q_step@PAGE
    add x5, x5, k_g_q_step@PAGEOFF
    ldr s3, [x5]                        // 0.22
    fmadd s1, s0, s3, s1
    str s1, [x12, w15, uxtw #2]
    str s2, [x13, w15, uxtw #2]
    add x5, x21, #G_VX
    str wzr, [x5, w15, uxtw #2]
    add x5, x21, #G_VZ
    adrp x6, k_g_speed_base@PAGE
    add x6, x6, k_g_speed_base@PAGEOFF
    ldr s4, [x6]
    str s4, [x5, w15, uxtw #2]
    ldr w6, [x20, #ENG_RIDES]
    add w6, w6, #1
    str w6, [x20, #ENG_RIDES]
    b .Lgt_sync_walk_y
1:
    cmp w3, #GS_IN_QUEUE
    b.ne .Lgt_no_station_ev
    cmp w26, #20
    b.ge .Lgt_no_station_ev
    // Board into coaster train!
    mov w3, #GS_RIDING
    str w3, [x10, w15, uxtw #2]
    str w26, [x11, w15, uxtw #2]
    add w26, w26, #1
    add x5, x21, #G_VX
    str wzr, [x5, w15, uxtw #2]
    add x5, x21, #G_VZ
    str wzr, [x5, w15, uxtw #2]

.Lgt_no_station_ev:
    cmp w3, #GS_RIDING
    b.eq .Lgt_sync_riding
    cmp w3, #GS_IN_QUEUE
    b.eq .Lgt_sync_queue

.Lgt_sync_walk_y:
    ldr s0, [x12, w15, uxtw #2]
    ldr s1, [x13, w15, uxtw #2]
    // Keep x0..x15? _math_terrain_height uses x1..x6! Save x10..x15!
    stp x10, x11, [sp, #-48]!
    stp x12, x13, [sp, #16]
    stp x14, x15, [sp, #32]
    mov x0, x19
    bl _math_terrain_height
    ldp x14, x15, [sp, #32]
    ldp x12, x13, [sp, #16]
    ldp x10, x11, [sp], #48
    str s0, [x14, w15, uxtw #2]
    b .Lgt_sync_next

.Lgt_sync_queue:
    // Cap queue at 20 guests (fits 1 full coaster train cleanly)
    cmp w24, #20
    b.lt 2f
    mov w3, #GS_WALK
    str w3, [x10, w15, uxtw #2]
    b .Lgt_sync_walk_y
2:
    // Align neatly in 2 columns along queue path x = 24.5 +/- 0.18, z = 20.15 + row*0.22
    lsr w4, w24, #1                     // row 0..23
    and w5, w24, #1                     // col 0..1
    adrp x6, k_g_q_x@PAGE
    add x6, x6, k_g_q_x@PAGEOFF
    ldr s0, [x6]                        // 24.5
    adrp x6, k_g_q_z0@PAGE
    add x6, x6, k_g_q_z0@PAGEOFF
    ldp s1, s2, [x6]                    // 20.15, 0.22
    ldr s3, [x6, #8]                    // 0.18
    cmp w5, #0
    b.eq 3f
    fadd s0, s0, s3
    b 4f
3:
    fsub s0, s0, s3
4:
    scvtf s4, w4
    fmadd s1, s4, s2, s1
    str s0, [x12, w15, uxtw #2]
    str s1, [x13, w15, uxtw #2]
    add w24, w24, #1
    b .Lgt_sync_walk_y

.Lgt_sync_riding:
    ldr w4, [x11, w15, uxtw #2]         // slot 0..19
    lsr w5, w4, #2                      // car = slot / 4 (0..4)
    lsl w5, w5, #6
    add x6, x22, #TR_CARS
    add x6, x6, w5, uxtw                // &cars[car]

    adrp x7, k_g_seat_side@PAGE
    add x7, x7, k_g_seat_side@PAGEOFF
    ldr s16, [x7, #0]                   // 0.17 side
    ldr s17, [x7, #4]                   // 0.36 up
    ldr s18, [x7, #8]                   // 0.22 fore
    tst w4, #1
    b.ne 5f
    fneg s16, s16
5:
    tst w4, #2
    b.ne 6f
    fneg s18, s18
6:
    ldr s0, [x6, #0x00]
    ldr s1, [x6, #0x04]
    ldr s2, [x6, #0x08]                 // car.pos
    ldr s3, [x6, #0x0C]
    ldr s4, [x6, #0x10]
    ldr s5, [x6, #0x14]                 // car.tan
    ldr s6, [x6, #0x18]
    ldr s7, [x6, #0x1C]
    ldr s19, [x6, #0x20]                // car.right
    ldr s20, [x6, #0x24]
    ldr s21, [x6, #0x28]
    ldr s22, [x6, #0x2C]                // car.up

    fmadd s0, s6, s16, s0
    fmadd s0, s20, s17, s0
    fmadd s0, s3, s18, s0
    fmadd s1, s7, s16, s1
    fmadd s1, s21, s17, s1
    fmadd s1, s4, s18, s1
    fmadd s2, s19, s16, s2
    fmadd s2, s22, s17, s2
    fmadd s2, s5, s18, s2

    str s0, [x12, w15, uxtw #2]
    str s1, [x14, w15, uxtw #2]
    str s2, [x13, w15, uxtw #2]
    add w25, w25, #1

.Lgt_sync_next:
    add w15, w15, #1
    cmp w15, #GUEST_COUNT
    b.lt .Lgt_sync_loop

    str w24, [x20, #ENG_G_QUEUED]
    str w25, [x20, #ENG_G_RIDING]

    ldp x25, x26, [sp, #64]
    ldp x23, x24, [sp, #48]
    ldp x21, x22, [sp, #32]
    ldp x19, x20, [sp, #16]
    ldp x29, x30, [sp], #80
    ret
