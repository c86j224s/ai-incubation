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
k_clearance:    .float 1.2
k_eps_len:      .float 0.000001
.p2align 4
k_cr_consts:    .float 0.5, 2.0, 2.5, 1.5
k_one_f:        .float 1.0
k_dt_16:        .float 0.0625
k_dt_8:         .float 0.125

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
// Evaluates closed Catmull-Rom spline into OFF_TRACK_SEGS (NEON + Horner)
// ---------------------------------------------------------------------------
.global _physics_rebuild_track
_physics_rebuild_track:
    stp x29, x30, [sp, #-112]!
    mov x29, sp
    stp x19, x20, [sp, #16]
    stp x21, x22, [sp, #32]
    stp x23, x24, [sp, #48]
    stp x25, x26, [sp, #64]
    stp d8, d9, [sp, #80]
    stp d10, d11, [sp, #96]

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

    // Hoist NEON Catmull-Rom constants (v24..v27) & step dt (s29) outside all loops
    adrp x1, k_cr_consts@PAGE
    add x1, x1, k_cr_consts@PAGEOFF
    ldr q0, [x1]
    dup v24.4s, v0.s[0]                 // 0.5
    dup v25.4s, v0.s[1]                 // 2.0
    dup v26.4s, v0.s[2]                 // 2.5
    dup v27.4s, v0.s[3]                 // 1.5
    ldr s1, [x1, #20]                   // k_dt_16 = 0.0625
    ldr s2, [x1, #24]                   // k_dt_8  = 0.125
    cmp w22, #16
    fcsel s29, s1, s2, eq               // dt = 1.0 / subdiv

    ADD_PAGE x24, x19, OFF_TRACK_CTRL
    ADD_PAGE x25, x19, OFF_TRACK_SEGS

    // Pass 1a: Evaluate Catmull-Rom spline in 4-wide NEON (x, y, z, bank) using Horner's rule
    mov w11, #0                         // node idx i = 0..nctrl-1
.Lreb_node_loop:
    // Branchless modulo wrapping for i0, i2, i3
    sub w12, w11, #1
    sub w1, w21, #1
    cmp w11, #0
    csel w12, w1, w12, eq               // i0

    add w14, w11, #1
    cmp w14, w21
    csel w14, wzr, w14, ge              // i2

    add w15, w14, #1
    cmp w15, w21
    csel w15, wzr, w15, ge              // i3

    lsl w12, w12, #6
    add x12, x24, w12, uxtw             // &P0
    lsl w13, w11, #6
    add x13, x24, w13, uxtw             // &P1
    lsl w14, w14, #6
    add x14, x24, w14, uxtw             // &P2
    lsl w15, w15, #6
    add x15, x24, w15, uxtw             // &P3

    ldr w9, [x13, #16]                  // flags from P1
    ldr q0, [x12]                       // P0 (x, y, z, bank)
    ldr q1, [x13]                       // P1
    ldr q2, [x14]                       // P2
    ldr q3, [x15]                       // P3

    // Hoist pre-halved polynomial coefficients per span: A + t*(B + t*(C + t*D))
    mov v4.16b, v1.16b                  // A = P1
    fsub v5.4s, v2.4s, v0.4s
    fmul v5.4s, v5.4s, v24.4s           // B = 0.5 * (P2 - P0)

    mov v6.16b, v0.16b
    fmls v6.4s, v1.4s, v26.4s
    fmla v6.4s, v2.4s, v25.4s
    fmls v6.4s, v3.4s, v24.4s           // C = P0 - 2.5*P1 + 2.0*P2 - 0.5*P3

    fsub v7.4s, v3.4s, v0.4s
    fmul v7.4s, v7.4s, v24.4s
    fsub v16.4s, v1.4s, v2.4s
    fmla v7.4s, v16.4s, v27.4s          // D = 0.5*(P3 - P0) + 1.5*(P1 - P2)

    fmov s0, wzr                        // t = 0.0 (kept in v0.s[0])
    mov w8, w22                         // sub countdown = subdiv
.Lreb_sub_loop:
    mov v16.16b, v6.16b
    fmla v16.4s, v7.4s, v0.s[0]         // C + t*D
    mov v17.16b, v5.16b
    fmla v17.4s, v16.4s, v0.s[0]        // B + t*(C + t*D)
    mov v16.16b, v4.16b
    fmla v16.4s, v17.4s, v0.s[0]        // A + t*(B + t*(C + t*D))

    str q16, [x25]                      // px, py, pz (+ scratch bank at +0x0C)
    umov w1, v16.s[3]
    str w1, [x25, #0x34]                // stash bank at +0x34 until Pass 2
    str w9, [x25, #0x3C]                // flags
    add x25, x25, #64
    fadd s0, s0, s29                    // t += 1/subdiv
    subs w8, w8, #1
    b.ne .Lreb_sub_loop

    add w11, w11, #1
    cmp w11, w21
    b.lt .Lreb_node_loop

    // Pass 1b: Clamp py >= terrain_height(px, pz) + 1.2 without inner spills
    ADD_PAGE x25, x19, OFF_TRACK_SEGS
    adrp x1, k_clearance@PAGE
    add x1, x1, k_clearance@PAGEOFF
    ldr s8, [x1]
    mov w22, w23
.Lreb_clamp_loop:
    ldr s0, [x25, #0]
    ldr s1, [x25, #8]
    mov x0, x19
    bl _math_terrain_height
    fadd s0, s0, s8
    ldr s2, [x25, #4]
    fmax s2, s2, s0
    str s2, [x25, #4]
    add x25, x25, #64
    subs w22, w22, #1
    b.ne .Lreb_clamp_loop

    // Pass 2: compute tangents, banked frames, seg_len_fp, cum_len_fp, slope_sin_fp
    ADD_PAGE x24, x19, OFF_TRACK_SEGS
    mov x25, x24                        // &seg[k]
    adrp x1, k_eps_len@PAGE
    add x1, x1, k_eps_len@PAGEOFF
    ldr s10, [x1]                       // 1e-6
    adrp x1, k_one_f@PAGE
    add x1, x1, k_one_f@PAGEOFF
    ldr s11, [x1]                       // 1.0
    mov w21, #0                         // cum_len_fp = 0
    mov w22, #0                         // seg idx k = 0..nsegs-1
.Lreb_pass2:
    add w1, w22, #1
    cmp w1, w23
    add x13, x25, #64
    csel x13, x24, x13, ge              // &seg[(k + 1) % nsegs]

    ldr s0, [x25, #0]
    ldr s1, [x25, #4]
    ldr s2, [x25, #8]
    ldr s3, [x13, #0]
    ldr s4, [x13, #4]
    ldr s5, [x13, #8]

    fsub s16, s3, s0                    // dx
    fsub s17, s4, s1                    // dy
    fsub s18, s5, s2                    // dz

    fmul s19, s16, s16
    fmadd s19, s17, s17, s19
    fmadd s19, s18, s18, s19
    fadd s19, s19, s10
    fsqrt s19, s19                      // len

    fdiv s20, s11, s19                  // inv_len = 1.0 / len
    fmul s16, s16, s20                  // tx
    fmul s17, s17, s20                  // ty
    fmul s18, s18, s20                  // tz
    str s16, [x25, #0x0C]
    str s17, [x25, #0x10]
    str s18, [x25, #0x14]

    // Unbanked right0 = normalize(tz, 0, -tx), r0y == 0
    fmul s20, s18, s18
    fmadd s20, s16, s16, s20
    fadd s20, s20, s10
    fsqrt s20, s20
    fdiv s20, s11, s20                  // inv_xz = 1.0 / len_xz
    fmul s21, s18, s20                  // r0x = tz * inv_xz
    fneg s23, s16
    fmul s23, s23, s20                  // r0z = -tx * inv_xz

    // up0 = tan x right0
    fmul s24, s17, s23                  // u0x = ty * r0z
    fmul s25, s18, s21
    fmsub s25, s16, s23, s25            // u0y = tz*r0x - tx*r0z
    fmul s26, s17, s21
    fneg s26, s26                       // u0z = -ty * r0x

    // Load saved bank from +0x34 -> s8
    ldr s8, [x25, #0x34]
    fmov s0, s8
    mov x0, x19
    bl _math_sin_f
    fmov s9, s0                         // sb
    fmov s0, s8
    mov x0, x19
    bl _math_cos_f                      // s0 = cb

    // right = r0 * cb + u0 * sb (with r0y = 0)
    fmul s1, s21, s0
    fmadd s1, s24, s9, s1
    fmul s2, s25, s9
    fmul s3, s23, s0
    fmadd s3, s26, s9, s3
    str s1, [x25, #0x18]
    str s2, [x25, #0x1C]
    str s3, [x25, #0x20]

    // up = u0 * cb - r0 * sb (with r0y = 0)
    fmul s1, s24, s0
    fmsub s1, s21, s9, s1
    fmul s2, s25, s0
    fmul s3, s26, s0
    fmsub s3, s23, s9, s3
    str s1, [x25, #0x24]
    str s2, [x25, #0x28]
    str s3, [x25, #0x2C]

    // seg_len_fp, cum_len_fp, slope_sin_fp
    fcvtzs w4, s19, #16                 // seg_len_fp
    cmp w4, #1
    mov w5, #1
    csel w4, w5, w4, lt
    str w4, [x25, #0x30]
    str w21, [x25, #0x34]
    add w21, w21, w4
    fcvtzs w5, s17, #16                 // slope_sin_fp = ty * 65536
    str w5, [x25, #0x38]

    add x25, x25, #64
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
    ldp d10, d11, [sp, #96]
    ldp d8, d9, [sp, #80]
    ldp x25, x26, [sp, #64]
    ldp x23, x24, [sp, #48]
    ldp x21, x22, [sp, #32]
    ldp x19, x20, [sp, #16]
    ldp x29, x30, [sp], #112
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

    // Linearly interpolate 12 floats (pos, tan, right, up) via 3x 4-wide NEON SIMD
    ldp q1, q2, [x9, #0]
    ldr q3, [x9, #32]
    ldp q4, q5, [x10, #0]
    ldr q6, [x10, #32]
    fsub v4.4s, v4.4s, v1.4s
    fsub v5.4s, v5.4s, v2.4s
    fsub v6.4s, v6.4s, v3.4s
    fmla v1.4s, v4.4s, v0.s[0]
    fmla v2.4s, v5.4s, v0.s[0]
    fmla v3.4s, v6.4s, v0.s[0]
    stp q1, q2, [x2, #0]
    str q3, [x2, #32]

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

.Lupd_car_loop:
    LOAD_U32 w12, CAR_SPACE_FP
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
