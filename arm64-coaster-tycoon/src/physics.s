.include "arena.inc"

// Track / Train layout constants
.equ CTRL_STRIDE,      64
.equ SEG_STRIDE,       64
.equ MAX_CTRL_NODES,   64
.equ MAX_TRACK_SEGS,   512
.equ TRAIN_NUM_CARS,   5

// Train header offsets (relative to OFF_TRAIN)
.equ TR_S_FP,          0x00
.equ TR_V_FP,          0x04
.equ TR_STATE,         0x08
.equ TR_BOARD_TMR,     0x0C
.equ TR_NUM_CARS,      0x10
.equ TR_LAST_FLAGS,    0x14
.equ TR_MIN_V_FP,      0x18
.equ TR_MAX_V_FP,      0x1C
.equ TR_CARS,          0x20

// Seg flags
.equ SEG_FREE,         0
.equ SEG_LIFT,         1
.equ SEG_BRAKE,        2
.equ SEG_STATION,      3

// Fixed-point 16.16 physics constants
.equ G_FP,             0x000E0000       // 14.0 u/s^2
.equ DRAG_FP,          0x00000700       // ~0.027
.equ V_LIFT_FP,        0x00058000       // 5.5 u/s
.equ V_BRAKE_FP,       0x00048000       // 4.5 u/s
.equ V_DISPATCH_FP,    0x00060000       // 6.0 u/s
.equ V_MIN_FP,         0x00018000       // 1.5 u/s
.equ V_MAX_FP,         0x001E0000       // 30.0 u/s
.equ A_LIFT_FP,        0x000C0000       // 12.0 u/s^2
.equ A_BRAKE_FP,       0x00100000       // 16.0 u/s^2
.equ CAR_SPACE_FP,     0x00015999       // 1.35 units

.section __TEXT,__const
.p2align 2
// 16 default closed-loop control nodes: x, y, z, bank, flags_u32
k_default_nodes:
    .float 24.5,  2.2, 19.5,  0.0
    .long  3
    .float 29.5,  2.2, 18.0,  0.0
    .long  1
    .float 34.0,  7.5, 16.0,  0.0
    .long  1
    .float 38.0, 13.8, 14.0,  0.0
    .long  1
    .float 41.0, 10.5, 20.5,  0.15
    .long  0
    .float 40.5,  3.0, 29.0,  0.45
    .long  0
    .float 35.5,  4.2, 37.5,  0.65
    .long  0
    .float 28.0,  6.8, 40.5,  0.55
    .long  0
    .float 21.0,  9.5, 36.5,  0.0
    .long  0
    .float 15.5,  4.0, 34.0, -0.25
    .long  0
    .float 10.5,  4.8, 28.0,  0.55
    .long  0
    .float  8.5,  6.8, 20.0,  0.60
    .long  0
    .float 10.0,  3.4, 13.0,  0.45
    .long  0
    .float 15.0,  5.2, 14.5,  0.20
    .long  0
    .float 18.5,  2.6, 17.5,  0.0
    .long  2
    .float 21.5,  2.2, 19.2,  0.0
    .long  3

.p2align 2
k_car_colors:
    .long 0xFFE63030, 0xFFF08020, 0xFFE8C828, 0xFF28A888, 0xFF3878E0

k_fp_scale:     .float 65536.0
k_inv_fp:       .float 0.0000152587890625
k_half_cr:      .float 0.5
k_clearance:    .float 1.2
k_eps_len:      .float 0.000001
k_two:          .float 2.0
k_three:        .float 3.0
k_four_cr:      .float 4.0
k_five:         .float 5.0

.text
.p2align 2

// ---------------------------------------------------------------------------
// void _physics_init(void *arena [x0])
// Loads 16 closed-loop control nodes, rebuilds track spline, initializes train
// ---------------------------------------------------------------------------
.global _physics_init
_physics_init:
    stp x29, x30, [sp, #-32]!
    mov x29, sp
    stp x19, x20, [sp, #16]

    mov x19, x0
    add x20, x19, #OFF_ENGINE
    mov w1, #16
    str w1, [x20, #ENG_NCTRL]

    ADD_PAGE x2, x19, OFF_TRACK_CTRL
    adrp x3, k_default_nodes@PAGE
    add x3, x3, k_default_nodes@PAGEOFF

    mov w4, #0
.Linit_nodes:
    lsl w5, w4, #6
    add x6, x2, w5, uxtw                // dst node (64B)
    ldr s0, [x3, #0]
    ldr s1, [x3, #4]
    ldr s2, [x3, #8]
    ldr s3, [x3, #12]
    ldr w7, [x3, #16]
    str s0, [x6, #0]
    str s1, [x6, #4]
    str s2, [x6, #8]
    str s3, [x6, #12]
    str w7, [x6, #16]
    add x3, x3, #20
    add w4, w4, #1
    cmp w4, #16
    b.lt .Linit_nodes

    // Store station center in ENG_STATION
    ldr s0, [x2, #0]
    ldr s1, [x2, #4]
    ldr s2, [x2, #8]
    str s0, [x20, #ENG_STATION]
    str s1, [x20, #ENG_STATION + 4]
    str s2, [x20, #ENG_STATION + 8]
    str wzr, [x20, #ENG_STATION_SEG]

    mov x0, x19
    bl _physics_rebuild_track

    // Initialize train at OFF_TRAIN
    ADD_PAGE x2, x19, OFF_TRAIN
    str wzr, [x2, #TR_S_FP]
    LOAD_U32 w3, V_DISPATCH_FP
    str w3, [x2, #TR_V_FP]
    str wzr, [x2, #TR_STATE]
    str wzr, [x2, #TR_BOARD_TMR]
    mov w4, #TRAIN_NUM_CARS
    str w4, [x2, #TR_NUM_CARS]
    mov w4, #SEG_STATION
    str w4, [x2, #TR_LAST_FLAGS]
    str w3, [x2, #TR_MIN_V_FP]
    str w3, [x2, #TR_MAX_V_FP]

    // Set car colors and initial poses
    adrp x3, k_car_colors@PAGE
    add x3, x3, k_car_colors@PAGEOFF
    add x4, x2, #TR_CARS
    mov w5, #0
.Linit_cars:
    ldr w6, [x3, w5, uxtw #2]
    lsl w7, w5, #6
    add x8, x4, w7, uxtw
    str w6, [x8, #0x38]
    add w5, w5, #1
    cmp w5, #TRAIN_NUM_CARS
    b.lt .Linit_cars

    mov x0, x19
    bl _physics_update_car_poses

    ldp x19, x20, [sp, #16]
    ldp x29, x30, [sp], #32
    ret

// ---------------------------------------------------------------------------
// void _physics_rebuild_track(void *arena [x0])
// Evaluates closed Catmull-Rom spline into OFF_TRACK_SEGS
// ---------------------------------------------------------------------------
.global _physics_rebuild_track
_physics_rebuild_track:
    stp x29, x30, [sp, #-80]!
    mov x29, sp
    stp x19, x20, [sp, #16]
    stp x21, x22, [sp, #32]
    stp x23, x24, [sp, #48]
    stp d8, d9, [sp, #64]

    mov x19, x0
    add x20, x19, #OFF_ENGINE
    ldr w21, [x20, #ENG_NCTRL]          // nctrl
    cmp w21, #4
    b.lt .Lreb_done

    // Choose subdiv so nctrl * subdiv <= 512 (16 if nctrl <= 32, else 8)
    mov w22, #16
    cmp w21, #32
    mov w1, #8
    csel w22, w1, w22, gt               // w22 = subdiv
    mul w23, w21, w22                   // w23 = nsegs
    str w23, [x20, #ENG_NSEGS]

    ADD_PAGE x24, x19, OFF_TRACK_CTRL
    ADD_PAGE x10, x19, OFF_TRACK_SEGS

    // Pass 1: sample positions, bank, flags for all nsegs
    mov w11, #0                         // node idx i = 0..nctrl-1
.Lreb_node_loop:
    // i0 = (i + nctrl - 1) % nctrl, i1 = i, i2 = (i + 1) % nctrl, i3 = (i + 2) % nctrl
    add w12, w11, w21
    sub w12, w12, #1
    udiv w13, w12, w21
    msub w12, w13, w21, w12             // i0

    add w14, w11, #1
    udiv w13, w14, w21
    msub w14, w13, w21, w14             // i2

    add w15, w11, #2
    udiv w13, w15, w21
    msub w15, w13, w21, w15             // i3

    lsl w12, w12, #6
    add x12, x24, w12, uxtw             // P0
    lsl w13, w11, #6
    add x13, x24, w13, uxtw             // P1
    lsl w14, w14, #6
    add x14, x24, w14, uxtw             // P2
    lsl w15, w15, #6
    add x15, x24, w15, uxtw             // P3

    ldr w9, [x13, #16]                  // flags from P1
    mov w8, #0                          // sub j = 0..subdiv-1
.Lreb_sub_loop:
    scvtf s0, w8
    scvtf s1, w22
    fdiv s8, s0, s1                     // t = j / subdiv
    fmul s9, s8, s8                     // t2
    fmul s16, s9, s8                    // t3

    adrp x1, k_half_cr@PAGE
    add x1, x1, k_half_cr@PAGEOFF
    ldr s17, [x1]                       // 0.5
    ldr s22, [x1, #12]                  // 2.0
    ldr s23, [x1, #16]                  // 3.0
    ldr s24, [x1, #20]                  // 4.0
    ldr s25, [x1, #24]                  // 5.0

    // Evaluate Catmull-Rom for X, Y, Z, Bank (offsets 0, 4, 8, 12)
    mul w2, w11, w22
    add w2, w2, w8                      // seg_idx = i*subdiv + j
    lsl w2, w2, #6
    add x2, x10, w2, uxtw               // &SEGS[seg_idx]

    mov w3, #0                          // component 0..3 (x, y, z, bank)
.Lcr_comp:
    ldr s0, [x12, w3, uxtw #2]          // p0
    ldr s1, [x13, w3, uxtw #2]          // p1
    ldr s2, [x14, w3, uxtw #2]          // p2
    ldr s3, [x15, w3, uxtw #2]          // p3

    // a = 2*p1
    fmul s4, s22, s1
    // b = -p0 + p2
    fsub s5, s2, s0
    // c = 2*p0 - 5*p1 + 4*p2 - p3
    fmul s6, s22, s0
    fmsub s6, s25, s1, s6
    fmadd s6, s24, s2, s6
    fsub s6, s6, s3
    // d = -p0 + 3*p1 - 3*p2 + p3
    fsub s7, s3, s0
    fmadd s7, s23, s1, s7
    fmsub s7, s23, s2, s7

    // val = 0.5 * (a + b*t + c*t2 + d*t3)
    fmadd s4, s5, s8, s4
    fmadd s4, s6, s9, s4
    fmadd s4, s7, s16, s4
    fmul s4, s4, s17
    str s4, [x2, w3, uxtw #2]           // temporary bank stored at +0x0C, overwritten in pass 2 after saving!
    add w3, w3, #1
    cmp w3, #4
    b.lt .Lcr_comp

    // Temporarily save bank at +0x34 and flags at +0x3C
    ldr s4, [x2, #12]
    str s4, [x2, #0x34]
    str w9, [x2, #0x3C]

    // Clamp py >= terrain_height(px, pz) + 1.2
    stp x2, x8, [sp, #-32]!
    stp x9, x10, [sp, #16]
    stp x12, x13, [sp, #-32]!
    stp x14, x15, [sp, #16]
    ldr s0, [x2, #0]
    ldr s1, [x2, #8]
    mov x0, x19
    bl _math_terrain_height
    adrp x1, k_clearance@PAGE
    add x1, x1, k_clearance@PAGEOFF
    ldr s1, [x1]
    fadd s0, s0, s1
    ldp x14, x15, [sp, #16]
    ldp x12, x13, [sp], #32
    ldp x9, x10, [sp, #16]
    ldp x2, x8, [sp], #32
    ldr s2, [x2, #4]
    fmax s2, s2, s0
    str s2, [x2, #4]

    add w8, w8, #1
    cmp w8, w22
    b.lt .Lreb_sub_loop

    add w11, w11, #1
    cmp w11, w21
    b.lt .Lreb_node_loop

    // Pass 2: compute tangents, banked frames, seg_len_fp, cum_len_fp, slope_sin_fp
    ADD_PAGE x24, x19, OFF_TRACK_SEGS
    mov w21, #0                         // cum_len_fp = 0
    mov w22, #0                         // seg idx k = 0..nsegs-1
.Lreb_pass2:
    add w1, w22, #1
    cmp w1, w23
    csel w1, wzr, w1, ge                // next = (k + 1) % nsegs

    lsl w2, w22, #6
    add x12, x24, w2, uxtw              // seg[k]
    lsl w3, w1, #6
    add x13, x24, w3, uxtw              // seg[next]

    ldr s0, [x12, #0]
    ldr s1, [x12, #4]
    ldr s2, [x12, #8]
    ldr s3, [x13, #0]
    ldr s4, [x13, #4]
    ldr s5, [x13, #8]

    fsub s16, s3, s0                    // dx
    fsub s17, s4, s1                    // dy
    fsub s18, s5, s2                    // dz

    fmul s19, s16, s16
    fmadd s19, s17, s17, s19
    fmadd s19, s18, s18, s19
    adrp x1, k_eps_len@PAGE
    add x1, x1, k_eps_len@PAGEOFF
    ldr s20, [x1]
    fadd s19, s19, s20
    fsqrt s19, s19                      // len

    fdiv s16, s16, s19                  // tx
    fdiv s17, s17, s19                  // ty
    fdiv s18, s18, s19                  // tz
    str s16, [x12, #0x0C]
    str s17, [x12, #0x10]
    str s18, [x12, #0x14]

    // Unbanked right0 = normalize(tz, 0, -tx)
    fmul s20, s18, s18
    fmadd s20, s16, s16, s20
    ldr s21, [x1]
    fadd s20, s20, s21
    fsqrt s20, s20
    fdiv s21, s18, s20                  // r0x = tz / len_xz
    fmov s22, wzr                       // r0y = 0
    fneg s23, s16
    fdiv s23, s23, s20                  // r0z = -tx / len_xz

    // up0 = tan x right0
    // u0x = ty*r0z - tz*r0y = ty*r0z
    // u0y = tz*r0x - tx*r0z
    // u0z = tx*r0y - ty*r0x = -ty*r0x
    fmul s24, s17, s23
    fmul s25, s18, s21
    fmsub s25, s16, s23, s25
    fmul s26, s17, s21
    fneg s26, s26

    // Load saved bank from +0x34 -> s8
    ldr s8, [x12, #0x34]
    fmov s0, s8
    mov x0, x19
    bl _math_sin_f
    fmov s9, s0                         // sb
    fmov s0, s8
    mov x0, x19
    bl _math_cos_f                      // s0 = cb

    // Recompute pointers x12 since _math_sin/cos_f only clobbers x0..x4, s0..s4 (safe, x12 preserved!)
    // right = r0 * cb + u0 * sb
    fmul s1, s21, s0
    fmadd s1, s24, s9, s1
    fmul s2, s22, s0
    fmadd s2, s25, s9, s2
    fmul s3, s23, s0
    fmadd s3, s26, s9, s3
    str s1, [x12, #0x18]
    str s2, [x12, #0x1C]
    str s3, [x12, #0x20]

    // up = u0 * cb - r0 * sb
    fmul s1, s24, s0
    fmsub s1, s21, s9, s1
    fmul s2, s25, s0
    fmsub s2, s22, s9, s2
    fmul s3, s26, s0
    fmsub s3, s23, s9, s3
    str s1, [x12, #0x24]
    str s2, [x12, #0x28]
    str s3, [x12, #0x2C]

    // seg_len_fp, cum_len_fp, slope_sin_fp
    fcvtzs w4, s19, #16                 // seg_len_fp
    cmp w4, #1
    mov w5, #1
    csel w4, w5, w4, lt
    str w4, [x12, #0x30]
    str w21, [x12, #0x34]
    add w21, w21, w4
    fcvtzs w5, s17, #16                 // slope_sin_fp = ty * 65536
    str w5, [x12, #0x38]

    add w22, w22, #1
    cmp w22, w23
    b.lt .Lreb_pass2

    str w21, [x20, #ENG_TRACK_LEN]
    scvtf s0, w21
    adrp x1, k_inv_fp@PAGE
    add x1, x1, k_inv_fp@PAGEOFF
    ldr s1, [x1]
    fmul s0, s0, s1
    str s0, [x20, #ENG_TRACK_LEN_F]

.Lreb_done:
    ldp d8, d9, [sp, #64]
    ldp x23, x24, [sp, #48]
    ldp x21, x22, [sp, #32]
    ldp x19, x20, [sp, #16]
    ldp x29, x30, [sp], #80
    ret

// ---------------------------------------------------------------------------
// void _physics_sample_s(void *arena [x0], int32_t s_fp [w1], void *out_pose [x2])
// Writes interpolated pos(12B), tan(12B), right(12B), up(12B), flags(4B), slope_sin_fp(4B)
// ---------------------------------------------------------------------------
.global _physics_sample_s
_physics_sample_s:
    add x3, x0, #OFF_ENGINE
    ldr w4, [x3, #ENG_TRACK_LEN]
    ldr w5, [x3, #ENG_NSEGS]
    cbz w4, .Lsamp_ret
    cbz w5, .Lsamp_ret

    // Wrap s_fp into [0, track_len)
.Lsamp_wrap_neg:
    cmp w1, #0
    b.ge .Lsamp_wrap_pos
    add w1, w1, w4
    b .Lsamp_wrap_neg
.Lsamp_wrap_pos:
    cmp w1, w4
    b.lt .Lsamp_search
    sub w1, w1, w4
    b .Lsamp_wrap_pos

.Lsamp_search:
    ADD_PAGE x6, x0, OFF_TRACK_SEGS
    // Binary search for largest k where cum_len_fp <= s_fp
    mov w7, #0                          // lo
    sub w8, w5, #1                      // hi
.Lsamp_bsearch:
    cmp w7, w8
    b.ge .Lsamp_found
    add w9, w7, w8
    add w9, w9, #1
    lsr w9, w9, #1                      // mid = (lo + hi + 1) / 2
    lsl w10, w9, #6
    add x10, x6, w10, uxtw
    ldr w11, [x10, #0x34]               // cum_len_fp[mid]
    cmp w11, w1
    b.gt 1f
    mov w7, w9
    b .Lsamp_bsearch
1:
    sub w8, w9, #1
    b .Lsamp_bsearch

.Lsamp_found:
    add w8, w7, #1
    cmp w8, w5
    csel w8, wzr, w8, ge                // next = (k + 1) % nsegs

    lsl w9, w7, #6
    add x9, x6, w9, uxtw                // seg[k]
    lsl w10, w8, #6
    add x10, x6, w10, uxtw              // seg[next]

    ldr w11, [x9, #0x34]                // cum_len_fp
    ldr w12, [x9, #0x30]                // seg_len_fp
    sub w11, w1, w11                    // local_fp
    scvtf s0, w11
    scvtf s1, w12
    fdiv s0, s0, s1                     // alpha in [0, 1)

    // Linearly interpolate 12 floats (pos, tan, right, up)
    mov w11, #0
.Lsamp_lerp:
    ldr s1, [x9, w11, uxtw #2]
    ldr s2, [x10, w11, uxtw #2]
    fsub s2, s2, s1
    fmadd s1, s2, s0, s1
    str s1, [x2, w11, uxtw #2]
    add w11, w11, #1
    cmp w11, #12
    b.lt .Lsamp_lerp

    ldr w11, [x9, #0x3C]                // flags
    str w11, [x2, #0x30]
    ldr w11, [x9, #0x38]                // slope_sin_fp
    str w11, [x2, #0x34]
.Lsamp_ret:
    ret

// ---------------------------------------------------------------------------
// void _physics_update_car_poses(void *arena [x0])
// ---------------------------------------------------------------------------
_physics_update_car_poses:
    stp x29, x30, [sp, #-48]!
    mov x29, sp
    stp x19, x20, [sp, #16]
    stp x21, x22, [sp, #32]

    mov x19, x0
    ADD_PAGE x20, x19, OFF_TRAIN
    ldr w21, [x20, #TR_S_FP]
    mov w22, #0
    LOAD_U32 w12, CAR_SPACE_FP

.Lupd_car_loop:
    mul w13, w22, w12
    sub w1, w21, w13                    // s_car = s_fp - i * CAR_SPACE_FP
    lsl w14, w22, #6
    add x2, x20, #TR_CARS
    add x2, x2, w14, uxtw
    mov x0, x19
    bl _physics_sample_s

    add w22, w22, #1
    cmp w22, #TRAIN_NUM_CARS
    b.lt .Lupd_car_loop

    ldp x21, x22, [sp, #32]
    ldp x19, x20, [sp, #16]
    ldp x29, x30, [sp], #48
    ret

// ---------------------------------------------------------------------------
// void _physics_tick(void *arena [x0])
// Strictly 16.16 Fixed-Point physics integration for coaster train
// ---------------------------------------------------------------------------
.global _physics_tick
_physics_tick:
    stp x29, x30, [sp, #-32]!
    mov x29, sp
    stp x19, x20, [sp, #16]

    mov x19, x0
    add x20, x19, #OFF_ENGINE
    ldr w1, [x20, #ENG_NSEGS]
    cbz w1, .Lptick_done

    ADD_PAGE x8, x19, OFF_TRAIN
    ldr w2, [x8, #TR_STATE]
    cbz w2, .Lptick_running

    // State 1: BOARDING_AT_STATION
    ldr w3, [x8, #TR_BOARD_TMR]
    subs w3, w3, #1
    str w3, [x8, #TR_BOARD_TMR]
    b.gt .Lptick_poses
    str wzr, [x8, #TR_STATE]
    LOAD_U32 w4, V_DISPATCH_FP
    str w4, [x8, #TR_V_FP]
    b .Lptick_poses

.Lptick_running:
    ldr w9, [x8, #TR_S_FP]              // s_fp
    ldr w10, [x8, #TR_V_FP]             // v_fp
    ldr w11, [x19, #IN_DT_FP]           // dt_fp16

    // Lead car flags & slope_sin_fp are already stored in cars[0]
    add x12, x8, #TR_CARS
    ldr w13, [x12, #0x30]               // seg_flags
    ldr w14, [x12, #0x34]               // slope_sin_fp (16.16)

    // a_grav_fp = -(G_FP * slope_sin_fp) >> 16
    LOAD_U32 w15, G_FP
    smull x0, w15, w14
    asr x0, x0, #16
    neg w15, w0                         // a_grav_fp

    // a_drag_fp = -(v_fp * DRAG_FP) >> 16
    LOAD_U32 w16, DRAG_FP
    smull x0, w10, w16
    asr x0, x0, #16
    sub w15, w15, w0                    // a_total_fp = a_grav + a_drag

    // dv_fp = (a_total_fp * dt_fp) >> 16
    smull x0, w15, w11
    asr x0, x0, #16
    add w10, w10, w0                    // v_fp += dv_fp

    // Segment behavior
    cmp w13, #SEG_LIFT
    b.ne .Lchk_brake
    LOAD_U32 w16, V_LIFT_FP
    cmp w10, w16
    b.ge .Lclamp_speed
    LOAD_U32 w17, A_LIFT_FP
    smull x0, w17, w11
    asr x0, x0, #16
    add w10, w10, w0
    cmp w10, w16
    csel w10, w16, w10, gt
    b .Lclamp_speed

.Lchk_brake:
    cmp w13, #SEG_BRAKE
    b.ne .Lchk_station
    LOAD_U32 w16, V_BRAKE_FP
    cmp w10, w16
    b.le .Lclamp_speed
    LOAD_U32 w17, A_BRAKE_FP
    smull x0, w17, w11
    asr x0, x0, #16
    sub w10, w10, w0
    cmp w10, w16
    csel w10, w16, w10, lt
    b .Lclamp_speed

.Lchk_station:
    cmp w13, #SEG_STATION
    b.ne .Lclamp_speed
    ldr w16, [x8, #TR_LAST_FLAGS]
    cmp w16, #SEG_STATION
    b.eq .Lclamp_speed
    // Entered station: pause for boarding!
    str w13, [x8, #TR_LAST_FLAGS]
    mov w16, #1
    str w16, [x8, #TR_STATE]
    mov w16, #90
    str w16, [x8, #TR_BOARD_TMR]
    str wzr, [x8, #TR_V_FP]
    b .Lptick_poses

.Lclamp_speed:
    str w13, [x8, #TR_LAST_FLAGS]
    LOAD_U32 w16, V_MIN_FP
    cmp w10, w16
    csel w10, w16, w10, lt
    LOAD_U32 w16, V_MAX_FP
    cmp w10, w16
    csel w10, w16, w10, gt

    // Record min/max v_fp
    ldr w16, [x8, #TR_MIN_V_FP]
    cmp w10, w16
    csel w16, w10, w16, lt
    str w16, [x8, #TR_MIN_V_FP]
    ldr w16, [x8, #TR_MAX_V_FP]
    cmp w10, w16
    csel w16, w10, w16, gt
    str w16, [x8, #TR_MAX_V_FP]

    // ds_fp = (v_fp * dt_fp) >> 16
    smull x0, w10, w11
    asr x0, x0, #16
    add w9, w9, w0

    ldr w16, [x20, #ENG_TRACK_LEN]
    cmp w9, w16
    b.lt 1f
    sub w9, w9, w16
1:
    str w9, [x8, #TR_S_FP]
    str w10, [x8, #TR_V_FP]

.Lptick_poses:
    mov x0, x19
    bl _physics_update_car_poses

.Lptick_done:
    ldp x19, x20, [sp, #16]
    ldp x29, x30, [sp], #32
    ret
