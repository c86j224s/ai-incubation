.include "arena.inc"

.section __TEXT,__const
.p2align 2
k_half_pi_256:  .float 0.00613592315154 // (pi / 2) / 256.0
k_tay_c3:       .float -0.166666666667  // -1/3!
k_tay_c5:       .float 0.0083333333333  // 1/5!
k_tay_c7:       .float -0.000198412698  // -1/7!
k_tay_c9:       .float 0.000002755732   // 1/9!
k_rad_to_idx:   .float 162.974661726    // 1024.0 / (2*pi)
k_near_z:       .float 0.5
k_half_w:       .float 512.0
k_half_h:       .float 384.0
k_max_coord:    .float 48.0
k_eps:          .float 0.00001
k_ray_step:     .float 0.35
k_ray_max:      .float 120.0
k_ray_half:     .float 0.5

.text
.p2align 2

// ---------------------------------------------------------------------------
// void _math_init_luts(void *arena [x0])
// Generates 1024-entry sin/cos float and 16.16 fixed-point LUTs at OFF_TRIG_LUT
// ---------------------------------------------------------------------------
.global _math_init_luts
_math_init_luts:
    ADD_PAGE x1, x0, OFF_TRIG_LUT       // x1 = sin_f base
    add x2, x1, #LUT_COS_F              // x2 = cos_f base
    add x3, x1, #LUT_SIN_FP             // x3 = sin_fp base
    add x4, x1, #LUT_COS_FP             // x4 = cos_fp base

    adrp x5, k_half_pi_256@PAGE
    add x5, x5, k_half_pi_256@PAGEOFF
    ldr s16, [x5]                       // k_half_pi_256
    ldr s17, [x5, #4]                   // -1/6
    ldr s18, [x5, #8]                   // 1/120
    ldr s19, [x5, #12]                  // -1/5040
    ldr s20, [x5, #16]                  // 1/362880
    fmov s21, #1.0

    // Compute i = 0..256 (quarter wave)
    mov w6, #0
.Llut_q1:
    scvtf s0, w6
    fmul s0, s0, s16                    // x = i * (pi/2)/256
    fmul s1, s0, s0                     // x2 = x*x
    fmadd s2, s1, s20, s19              // c7 + x2*c9
    fmadd s2, s1, s2, s18               // c5 + x2*(...)
    fmadd s2, s1, s2, s17               // c3 + x2*(...)
    fmadd s2, s1, s2, s21               // 1 + x2*(...)
    fmul s2, s0, s2                     // sin(x)
    str s2, [x1, w6, uxtw #2]
    add w6, w6, #1
    cmp w6, #256
    b.le .Llut_q1

    str s21, [x1, #256*4]               // sin[256] = 1.0f

    // Mirror [257..511] from [255..1]
    mov w6, #1
.Llut_q2:
    mov w7, #512
    sub w7, w7, w6
    ldr s0, [x1, w6, uxtw #2]
    str s0, [x1, w7, uxtw #2]
    add w6, w6, #1
    cmp w6, #256
    b.lt .Llut_q2

    // Negate [512..1023] from [0..511]
    mov w6, #0
.Llut_q34:
    ldr s0, [x1, w6, uxtw #2]
    fneg s0, s0
    add w7, w6, #512
    str s0, [x1, w7, uxtw #2]
    add w6, w6, #1
    cmp w6, #512
    b.lt .Llut_q34

    // Fill cos_f[i] = sin_f[(i + 256) & 1023], and fixed-point tables
    mov w6, #0
.Llut_cos_fp:
    ldr s0, [x1, w6, uxtw #2]
    fcvtzs w7, s0, #16
    str w7, [x3, w6, uxtw #2]

    add w8, w6, #256
    and w8, w8, #1023
    ldr s1, [x1, w8, uxtw #2]
    str s1, [x2, w6, uxtw #2]
    fcvtzs w9, s1, #16
    str w9, [x4, w6, uxtw #2]

    add w6, w6, #1
    cmp w6, #1024
    b.lt .Llut_cos_fp
    ret

// ---------------------------------------------------------------------------
// float _math_sin_f(void *arena [x0], float rad [s0]) -> s0
// float _math_cos_f(void *arena [x0], float rad [s0]) -> s0
// Preserves x0. Clobbers x1, x2, s1..s4.
// ---------------------------------------------------------------------------
.global _math_sin_f
_math_sin_f:
    ADD_PAGE x1, x0, OFF_TRIG_LUT
    b .Ltrig_interp

.global _math_cos_f
_math_cos_f:
    ADD_PAGE x1, x0, OFF_TRIG_LUT
    add x1, x1, #LUT_COS_F

.Ltrig_interp:
    adrp x2, k_rad_to_idx@PAGE
    add x2, x2, k_rad_to_idx@PAGEOFF
    ldr s1, [x2]
    fmul s1, s0, s1                     // t = rad * (1024 / 2pi)
    fcvtms w2, s1                       // i0 = floor(t)
    scvtf s2, w2
    fsub s2, s1, s2                     // frac = t - floor(t)
    and w3, w2, #1023
    add w4, w2, #1
    and w4, w4, #1023
    ldr s3, [x1, w3, uxtw #2]
    ldr s4, [x1, w4, uxtw #2]
    fsub s4, s4, s3
    fmadd s0, s4, s2, s3                // s3 + (s4 - s3) * frac
    ret

// ---------------------------------------------------------------------------
// int32_t _math_sin_fp(void *arena [x0], int32_t idx [w1]) -> w0
// int32_t _math_cos_fp(void *arena [x0], int32_t idx [w1]) -> w0
// ---------------------------------------------------------------------------
.global _math_sin_fp
_math_sin_fp:
    ADD_PAGE x2, x0, OFF_TRIG_LUT
    add x2, x2, #LUT_SIN_FP
    and w1, w1, #1023
    ldr w0, [x2, w1, uxtw #2]
    ret

.global _math_cos_fp
_math_cos_fp:
    ADD_PAGE x2, x0, OFF_TRIG_LUT
    add x2, x2, #LUT_COS_FP
    and w1, w1, #1023
    ldr w0, [x2, w1, uxtw #2]
    ret

// ---------------------------------------------------------------------------
// uint32_t _math_xorshift32(void *arena [x0]) -> w0
// ---------------------------------------------------------------------------
.global _math_xorshift32
_math_xorshift32:
    add x1, x0, #OFF_ENGINE
    ldr w2, [x1, #ENG_RNG]
    cbnz w2, 1f
    LOAD_U32 w2, 0x12345678
1:
    eor w2, w2, w2, lsl #13
    eor w2, w2, w2, lsr #17
    eor w2, w2, w2, lsl #5
    str w2, [x1, #ENG_RNG]
    mov w0, w2
    ret

// ---------------------------------------------------------------------------
// void _math_build_camera(void *arena [x0])
// Computes right, up, forward, cam_pos, and 4x4 view_mat in OFF_ENGINE
// ---------------------------------------------------------------------------
.global _math_build_camera
_math_build_camera:
    stp x29, x30, [sp, #-48]!
    mov x29, sp
    stp x19, x20, [sp, #16]
    stp d8, d9, [sp, #32]

    mov x19, x0
    add x20, x19, #OFF_ENGINE

    ldr s8, [x20, #ENG_CAM_YAW]         // s8 = yaw
    ldr s9, [x20, #ENG_CAM_PITCH]       // s9 = pitch

    // sin/cos yaw -> s16=sy, s17=cy
    fmov s0, s8
    mov x0, x19
    bl _math_sin_f
    fmov s16, s0
    fmov s0, s8
    mov x0, x19
    bl _math_cos_f
    fmov s17, s0

    // sin/cos pitch -> s18=sp, s19=cp
    fmov s0, s9
    mov x0, x19
    bl _math_sin_f
    fmov s18, s0
    fmov s0, s9
    mov x0, x19
    bl _math_cos_f
    fmov s19, s0

    // forward = (cp * cy, -sp, cp * sy) -> (s20, s21, s22)
    fmul s20, s19, s17
    fneg s21, s18
    fmul s22, s19, s16

    // right = normalize(world_up x forward) = normalize(fz, 0, -fx) -> (s23, 0, s24)
    fmul s0, s22, s22
    fmadd s0, s20, s20, s0
    adrp x1, k_eps@PAGE
    add x1, x1, k_eps@PAGEOFF
    ldr s1, [x1]
    fadd s0, s0, s1
    fsqrt s0, s0
    fdiv s23, s22, s0                   // rx = fz / len
    fmov s24, wzr                       // ry = 0.0
    fneg s1, s20
    fdiv s25, s1, s0                    // rz = -fx / len

    // up = forward x right -> (s26, s27, s28)
    // ux = fy*rz - fz*ry = s21*s25
    // uy = fz*rx - fx*rz = s22*s23 - s20*s25
    // uz = fx*ry - fy*rx = -s21*s23
    fmul s26, s21, s25
    fmul s27, s22, s23
    fmsub s27, s20, s25, s27
    fmul s28, s21, s23
    fneg s28, s28

    // Store basis vectors ENG_CAM_R, ENG_CAM_U, ENG_CAM_F
    str s23, [x20, #ENG_CAM_R]
    str s24, [x20, #ENG_CAM_R + 4]
    str s25, [x20, #ENG_CAM_R + 8]
    str s26, [x20, #ENG_CAM_U]
    str s27, [x20, #ENG_CAM_U + 4]
    str s28, [x20, #ENG_CAM_U + 8]
    str s20, [x20, #ENG_CAM_F]
    str s21, [x20, #ENG_CAM_F + 4]
    str s22, [x20, #ENG_CAM_F + 8]

    // cam_pos = target - dist * forward -> (s29, s30, s31)
    ldr s0, [x20, #ENG_CAM_TX]
    ldr s1, [x20, #ENG_CAM_TY]
    ldr s2, [x20, #ENG_CAM_TZ]
    ldr s3, [x20, #ENG_CAM_DIST]
    fmsub s29, s20, s3, s0             // s0 - s20*s3
    fmsub s30, s21, s3, s1
    fmsub s31, s22, s3, s2
    str s29, [x20, #ENG_CAM_PX]
    str s30, [x20, #ENG_CAM_PY]
    str s31, [x20, #ENG_CAM_PZ]

    // Fill 4x4 view_mat at ENG_VIEW_MAT
    add x1, x20, #ENG_VIEW_MAT
    // Row 0: rx, ry, rz, -dot(r, pos)
    fmul s0, s23, s29
    fmadd s0, s24, s30, s0
    fmadd s0, s25, s31, s0
    fneg s0, s0
    stp s23, s24, [x1, #0]
    stp s25, s0,  [x1, #8]

    // Row 1: ux, uy, uz, -dot(u, pos)
    fmul s0, s26, s29
    fmadd s0, s27, s30, s0
    fmadd s0, s28, s31, s0
    fneg s0, s0
    stp s26, s27, [x1, #16]
    stp s28, s0,  [x1, #24]

    // Row 2: fx, fy, fz, -dot(f, pos)
    fmul s0, s20, s29
    fmadd s0, s21, s30, s0
    fmadd s0, s22, s31, s0
    fneg s0, s0
    stp s20, s21, [x1, #32]
    stp s22, s0,  [x1, #40]

    // Row 3: 0, 0, 0, 1
    fmov s0, wzr
    fmov s1, #1.0
    stp s0, s0, [x1, #48]
    stp s0, s1, [x1, #56]

    ldp d8, d9, [sp, #32]
    ldp x19, x20, [sp, #16]
    ldp x29, x30, [sp], #48
    ret

// ---------------------------------------------------------------------------
// int _math_project_point(void *arena [x0], float wx [s0], float wy [s1], float wz [s2])
// Returns: w0 = visible (1 or 0), s0 = sx, s1 = sy, s2 = inv_z
// Leaf function, preserves x0.
// ---------------------------------------------------------------------------
.global _math_project_point
_math_project_point:
    add x1, x0, #OFF_ENGINE
    add x2, x1, #ENG_VIEW_MAT

    // Row 2 (vz) first for early near-plane reject
    ldp s16, s17, [x2, #32]
    ldp s18, s19, [x2, #40]
    fmul s5, s16, s0
    fmadd s5, s17, s1, s5
    fmadd s5, s18, s2, s5
    fadd s5, s5, s19                    // vz

    adrp x3, k_near_z@PAGE
    add x3, x3, k_near_z@PAGEOFF
    ldr s6, [x3]                        // 0.5
    fcmp s5, s6
    b.le .Lproj_culled

    // Row 0 (vx)
    ldp s16, s17, [x2, #0]
    ldp s18, s19, [x2, #8]
    fmul s3, s16, s0
    fmadd s3, s17, s1, s3
    fmadd s3, s18, s2, s3
    fadd s3, s3, s19                    // vx

    // Row 1 (vy)
    ldp s16, s17, [x2, #16]
    ldp s18, s19, [x2, #24]
    fmul s4, s16, s0
    fmadd s4, s17, s1, s4
    fmadd s4, s18, s2, s4
    fadd s4, s4, s19                    // vy

    fmov s7, #1.0
    fdiv s2, s7, s5                     // inv_z = 1.0 / vz
    ldr s16, [x1, #ENG_FOCAL]           // focal
    fmul s17, s16, s2                   // focal * inv_z

    ldr s18, [x3, #4]                   // 512.0
    ldr s19, [x3, #8]                   // 384.0
    fmadd s0, s3, s17, s18              // sx = 512 + vx * focal * inv_z
    fmsub s1, s4, s17, s19             // sy = 384 - vy * focal * inv_z
    mov w0, #1
    ret

.Lproj_culled:
    mov w0, #0
    ret

// ---------------------------------------------------------------------------
// float _math_terrain_height(void *arena [x0], float wx [s0], float wz [s1]) -> s0
// Bilinear interpolation on 49x49 grid (stride 64) at OFF_TERRAIN_H
// ---------------------------------------------------------------------------
.global _math_terrain_height
_math_terrain_height:
    fmov s2, wzr
    adrp x1, k_max_coord@PAGE
    add x1, x1, k_max_coord@PAGEOFF
    ldr s3, [x1]                        // 48.0

    fmax s0, s0, s2
    fmin s0, s0, s3
    fmax s1, s1, s2
    fmin s1, s1, s3

    fcvtzs w2, s0                       // ix
    fcvtzs w3, s1                       // iz
    cmp w2, #47
    mov w4, #47
    csel w2, w4, w2, gt
    cmp w3, #47
    csel w3, w4, w3, gt

    scvtf s4, w2
    scvtf s5, w3
    fsub s4, s0, s4                     // fx
    fsub s5, s1, s5                     // fz

    ADD_PAGE x5, x0, OFF_TERRAIN_H
    lsl w6, w3, #6                      // iz * 64
    add w6, w6, w2                      // idx00
    add x6, x5, w6, uxtw #2             // &H[iz][ix]

    ldp s16, s17, [x6]                  // h00, h10
    add x6, x6, #256
    ldp s18, s19, [x6]                  // h01, h11 (64*4 = 256 bytes next row)

    fsub s17, s17, s16
    fmadd s16, s17, s4, s16             // h0 = h00 + (h10 - h00)*fx
    fsub s19, s19, s18
    fmadd s18, s19, s4, s18             // h1 = h01 + (h11 - h01)*fx
    fsub s18, s18, s16
    fmadd s0, s18, s5, s16              // h = h0 + (h1 - h0)*fz
    ret

// ---------------------------------------------------------------------------
// int _math_raycast_terrain(void *arena [x0], int sx [w1], int sy [w2])
// Returns w0 = hit (1/0), s0=hx, s1=hy, s2=hz, and updates ENG_RAY_*
// ---------------------------------------------------------------------------
.global _math_raycast_terrain
_math_raycast_terrain:
    stp x29, x30, [sp, #-96]!
    mov x29, sp
    stp x19, x20, [sp, #16]
    stp x21, x22, [sp, #32]
    stp d8, d9, [sp, #48]
    stp d10, d11, [sp, #64]
    stp d12, d13, [sp, #80]
    stp d14, d15, [sp, #-16]!

    mov x19, x0
    add x20, x19, #OFF_ENGINE

    adrp x3, k_half_w@PAGE
    add x3, x3, k_half_w@PAGEOFF
    ldr s0, [x3, #0]                    // 512.0
    ldr s1, [x3, #4]                    // 384.0
    ldr s2, [x20, #ENG_FOCAL]

    scvtf s3, w1
    fsub s3, s3, s0
    fdiv s3, s3, s2                     // dx_ndc

    scvtf s4, w2
    fsub s4, s1, s4
    fdiv s4, s4, s2                     // dy_ndc

    // ray_dir = fwd + dx_ndc*right + dy_ndc*up
    ldr s5, [x20, #ENG_CAM_F]
    ldr s6, [x20, #ENG_CAM_F + 4]
    ldr s7, [x20, #ENG_CAM_F + 8]
    ldr s16, [x20, #ENG_CAM_R]
    ldr s17, [x20, #ENG_CAM_R + 4]
    ldr s18, [x20, #ENG_CAM_R + 8]
    fmadd s5, s16, s3, s5
    fmadd s6, s17, s3, s6
    fmadd s7, s18, s3, s7
    ldr s16, [x20, #ENG_CAM_U]
    ldr s17, [x20, #ENG_CAM_U + 4]
    ldr s18, [x20, #ENG_CAM_U + 8]
    fmadd s5, s16, s4, s5
    fmadd s6, s17, s4, s6
    fmadd s7, s18, s4, s7

    fmul s0, s5, s5
    fmadd s0, s6, s6, s0
    fmadd s0, s7, s7, s0
    fsqrt s0, s0
    fdiv s11, s5, s0                    // rdx
    fdiv s12, s6, s0                    // rdy
    fdiv s13, s7, s0                    // rdz

    ldr s8, [x20, #ENG_CAM_PX]
    ldr s9, [x20, #ENG_CAM_PY]
    ldr s10, [x20, #ENG_CAM_PZ]

    mov w21, #0
.Lray_march:
    scvtf s0, w21
    adrp x3, k_ray_step@PAGE
    add x3, x3, k_ray_step@PAGEOFF
    ldr s1, [x3, #0]                    // 0.35
    fmov s2, #1.0
    fmadd s15, s0, s1, s2               // s15 = t = 1.0 + i * 0.35

    fmadd s0, s11, s15, s8              // px
    fmadd s14, s12, s15, s9             // s14 = py
    fmadd s1, s13, s15, s10             // pz

    fmov s3, wzr
    adrp x4, k_max_coord@PAGE
    add x4, x4, k_max_coord@PAGEOFF
    ldr s4, [x4]                        // 48.0
    fcmp s0, s3
    b.lt .Lray_next
    fcmp s0, s4
    b.gt .Lray_next
    fcmp s1, s3
    b.lt .Lray_next
    fcmp s1, s4
    b.gt .Lray_next

    mov x0, x19
    bl _math_terrain_height             // s0 = h (preserves s8..s15, w21)
    fcmp s14, s0
    b.le .Lray_hit

.Lray_next:
    add w21, w21, #1
    cmp w21, #340
    b.lt .Lray_march

    str wzr, [x20, #ENG_RAY_VALID]
    mov w0, #0
    b .Lray_ret

.Lray_hit:
    // Binary search refine in [t - 0.35, t] for 6 iterations
    adrp x3, k_ray_step@PAGE
    add x3, x3, k_ray_step@PAGEOFF
    ldr s1, [x3, #0]                    // 0.35
    fsub s14, s15, s1                   // s14 = lo = t - 0.35 (s15 = hi = t)
    mov w21, #6
.Lray_bsearch:
    fadd s20, s14, s15
    fmov s1, #0.5
    fmul s20, s20, s1                   // mid
    fmadd s0, s11, s20, s8              // px
    fmadd s21, s12, s20, s9             // py
    fmadd s1, s13, s20, s10             // pz
    sub sp, sp, #16
    stp s20, s21, [sp, #0]
    mov x0, x19
    bl _math_terrain_height
    ldp s20, s21, [sp, #0]
    add sp, sp, #16
    fcmp s21, s0
    b.le 1f
    fmov s14, s20                       // lo = mid
    b 2f
1:
    fmov s15, s20                       // hi = mid
2:
    subs w21, w21, #1
    b.ne .Lray_bsearch

    // Final hit at t = hi (s15)
    fmadd s0, s11, s15, s8              // hx
    fmadd s2, s13, s15, s10             // hz
    fmov s1, s2
    sub sp, sp, #16
    stp s0, s2, [sp, #0]
    mov x0, x19
    bl _math_terrain_height
    fmov s1, s0                         // hy = terrain_height(hx, hz)
    ldp s0, s2, [sp, #0]
    add sp, sp, #16

    mov w0, #1
    str w0, [x20, #ENG_RAY_VALID]
    str s0, [x20, #ENG_RAY_X]
    str s1, [x20, #ENG_RAY_Y]
    str s2, [x20, #ENG_RAY_Z]

.Lray_ret:
    ldp d14, d15, [sp], #16
    ldp d12, d13, [sp, #80]
    ldp d10, d11, [sp, #64]
    ldp d8, d9, [sp, #48]
    ldp x21, x22, [sp, #32]
    ldp x19, x20, [sp, #16]
    ldp x29, x30, [sp], #96
    ret

// ===========================================================================
// First-Person Ride-On Camera Builder
// ===========================================================================
.section __TEXT,__const
.p2align 4
k_rc_coast:
    // 0: 0.92(up_off), 4: 0.35(tan_off)
    .float 0.92, 0.35, 0.0, 0.0
k_rc_ferris:
    // 0: 14.2, 4: 24.8, 8: 4.55, 12: 0.018, 16: 3.55, 20: 0.825336, 24: 0.564642, 28: 0.30
    .float 14.2, 24.8, 4.55, 0.018, 3.55, 0.825336, 0.564642, 0.30
k_rc_car:
    // 0: 35.2, 4: 23.8, 8: 0.028, 12: 0.08, 16: 0.14, 20: 2.05, 24: 1.45, 28: 0.0
    .float 35.2, 23.8, 0.028, 0.08, 0.14, 2.05, 1.45, 0.0
k_rc_vik:
    // 0: 23.5, 4: 11.8, 8: 4.20, 12: 0.035, 16: 0.92, 20: -1.65(lx), 24: -2.25(ly), 28: 0.0
    .float 23.5, 11.8, 4.20, 0.035, 0.92, -1.65, -2.25, 0.0
k_rc_drop:
    // 0: 32.8, 4: 32.0, 8: 0.045, 12: 0.6, 16: 8.4, 20: 9.0, 24: 140.0, 28: 26.0
    // 32: 1.55(r), 36: 0.55(eye_y)
    .float 32.8, 32.0, 0.045, 0.6, 8.4, 9.0, 140.0, 26.0
    .float 1.55, 0.55, 0.0, 0.0

.text
.p2align 2

// ---------------------------------------------------------------------------
// void _math_build_ride_camera(void *arena [x0])
// Computes eye, R, U, F and ENG_VIEW_MAT from active ride mode (1..5) + head-look
// ---------------------------------------------------------------------------
.global _math_build_ride_camera
_math_build_ride_camera:
    stp x29, x30, [sp, #-112]!
    mov x29, sp
    stp x19, x20, [sp, #16]
    stp x21, x22, [sp, #32]
    stp d8, d9, [sp, #48]
    stp d10, d11, [sp, #64]
    stp d12, d13, [sp, #80]
    stp d14, d15, [sp, #96]
    sub sp, sp, #64
    // [sp, #0..#47] = eye(12B), R0(12B), U0(12B), F0(12B)

    mov x19, x0
    add x20, x19, #OFF_ENGINE
    ldr w21, [x20, #ENG_RIDE_MODE]
    ldr w22, [x20, #ENG_TICKS]

    cmp w21, #2
    b.eq .Lrc_ferris
    cmp w21, #3
    b.eq .Lrc_carousel
    cmp w21, #4
    b.eq .Lrc_viking
    cmp w21, #5
    b.eq .Lrc_drop

    // Mode 1: Roller Coaster lead car 0 (OFF_TRAIN + 0x20)
    ADD_PAGE x1, x19, OFF_TRAIN
    add x1, x1, #0x20
    adrp x2, k_rc_coast@PAGE
    add x2, x2, k_rc_coast@PAGEOFF
    ldp s8, s9, [x2]                    // up_off=0.92, tan_off=0.35

    ldr s0, [x1, #0x00]                 // pos.x
    ldr s1, [x1, #0x04]                 // pos.y
    ldr s2, [x1, #0x08]                 // pos.z
    ldr s3, [x1, #0x0C]                 // tan.x = F0.x
    ldr s4, [x1, #0x10]                 // tan.y = F0.y
    ldr s5, [x1, #0x14]                 // tan.z = F0.z
    ldr s6, [x1, #0x18]                 // right.x = R0.x
    ldr s7, [x1, #0x1C]                 // right.y = R0.y
    ldr s16, [x1, #0x20]                // right.z = R0.z
    ldr s17, [x1, #0x24]                // up.x = U0.x
    ldr s18, [x1, #0x28]                // up.y = U0.y
    ldr s19, [x1, #0x2C]                // up.z = U0.z

    fmadd s0, s17, s8, s0
    fmadd s0, s3,  s9, s0               // eye.x
    fmadd s1, s18, s8, s1
    fmadd s1, s4,  s9, s1               // eye.y
    fmadd s2, s19, s8, s2
    fmadd s2, s5,  s9, s2               // eye.z

    str s0, [sp, #0]
    str s1, [sp, #4]
    str s2, [sp, #8]
    str s6, [sp, #12]
    str s7, [sp, #16]
    str s16, [sp, #20]
    str s17, [sp, #24]
    str s18, [sp, #28]
    str s19, [sp, #32]
    str s3, [sp, #36]
    str s4, [sp, #40]
    str s5, [sp, #44]
    b .Lrc_headlook

.Lrc_ferris:
    adrp x21, k_rc_ferris@PAGE
    add x21, x21, k_rc_ferris@PAGEOFF
    ldr s0, [x21, #0]
    ldr s1, [x21, #4]
    mov x0, x19
    bl _math_terrain_height
    fmov s8, s0                         // hy

    scvtf s0, w22
    ldr s1, [x21, #12]                  // 0.018
    fmul s9, s0, s1                     // ang
    fmov s0, s9
    mov x0, x19
    bl _math_sin_f
    fmov s10, s0                        // sw
    fmov s0, s9
    mov x0, x19
    bl _math_cos_f
    fmov s11, s0                        // cw

    ldr s0, [x21, #0]                   // cx=14.2
    ldr s1, [x21, #4]                   // cz=24.8
    ldr s2, [x21, #8]                   // hub=4.55
    ldr s3, [x21, #16]                  // r=3.55
    ldr s4, [x21, #20]                  // c=0.825336
    ldr s5, [x21, #24]                  // s=0.564642
    ldr s6, [x21, #28]                  // 0.30

    fmul s7, s3, s11                    // r*cw
    fmadd s0, s7, s4, s0                // eye.x = 14.2 + r*cw*c
    fadd s8, s8, s2                     // hy + 4.55
    fmadd s8, s3, s10, s8               // + r*sw
    fadd s8, s8, s6                     // eye.y
    fmsub s1, s7, s5, s1                // eye.z = 24.8 - r*cw*s

    str s0, [sp, #0]
    str s8, [sp, #4]
    str s1, [sp, #8]
    // R0=(c, 0, -s), U0=(0, 1, 0), F0=(s, 0, c)
    fneg s6, s5
    fmov s7, #1.0
    str s4,  [sp, #12]
    str wzr, [sp, #16]
    str s6,  [sp, #20]
    str wzr, [sp, #24]
    str s7,  [sp, #28]
    str wzr, [sp, #32]
    str s5,  [sp, #36]
    str wzr, [sp, #40]
    str s4,  [sp, #44]
    b .Lrc_headlook

.Lrc_carousel:
    adrp x21, k_rc_car@PAGE
    add x21, x21, k_rc_car@PAGEOFF
    ldr s0, [x21, #0]
    ldr s1, [x21, #4]
    mov x0, x19
    bl _math_terrain_height
    fmov s8, s0                         // hy

    scvtf s12, w22                      // ticks
    ldr s0, [x21, #12]                  // 0.08
    fmul s0, s12, s0
    mov x0, x19
    bl _math_sin_f
    ldr s1, [x21, #16]                  // 0.14
    fmul s9, s0, s1                     // bob

    ldr s0, [x21, #8]                   // 0.028
    fmul s10, s12, s0                   // spin
    fmov s0, s10
    mov x0, x19
    bl _math_sin_f
    fmov s11, s0                        // sh
    fmov s0, s10
    mov x0, x19
    bl _math_cos_f
    fmov s12, s0                        // ch

    ldr s0, [x21, #0]                   // 35.2
    ldr s1, [x21, #4]                   // 23.8
    ldr s2, [x21, #20]                  // r=2.05
    ldr s3, [x21, #24]                  // 1.45

    fmadd s0, s2, s12, s0               // eye.x = 35.2 + 2.05*ch
    fadd s4, s8, s3
    fadd s4, s4, s9                     // eye.y = hy + 1.45 + bob
    fmadd s1, s2, s11, s1               // eye.z = 23.8 + 2.05*sh

    str s0, [sp, #0]
    str s4, [sp, #4]
    str s1, [sp, #8]
    // R0=(ch, 0, sh), U0=(0, 1, 0), F0=(-sh, 0, ch)
    fneg s5, s11
    fmov s6, #1.0
    str s12, [sp, #12]
    str wzr, [sp, #16]
    str s11, [sp, #20]
    str wzr, [sp, #24]
    str s6,  [sp, #28]
    str wzr, [sp, #32]
    str s5,  [sp, #36]
    str wzr, [sp, #40]
    str s12, [sp, #44]
    b .Lrc_headlook

.Lrc_viking:
    adrp x21, k_rc_vik@PAGE
    add x21, x21, k_rc_vik@PAGEOFF
    ldr s0, [x21, #0]
    ldr s1, [x21, #4]
    mov x0, x19
    bl _math_terrain_height
    ldr s1, [x21, #8]                   // piv_y=4.20
    fadd s8, s0, s1                     // hy + 4.20

    scvtf s0, w22
    ldr s1, [x21, #12]                  // 0.035
    fmul s0, s0, s1
    mov x0, x19
    bl _math_sin_f
    ldr s1, [x21, #16]                  // 0.92
    fmul s9, s0, s1                     // swing

    fmov s0, s9
    mov x0, x19
    bl _math_sin_f
    fmov s10, s0                        // ss
    fmov s0, s9
    mov x0, x19
    bl _math_cos_f
    fmov s11, s0                        // cs

    ldr s0, [x21, #0]                   // 23.5
    ldr s1, [x21, #4]                   // 11.8
    ldr s2, [x21, #20]                  // lx=-1.65
    ldr s3, [x21, #24]                  // ly=-2.25

    // eye = (23.5 + lx*cs - ly*ss, piv_y + lx*ss + ly*cs, 11.8)
    fmadd s0, s2, s11, s0
    fmsub s0, s3, s10, s0
    fmadd s8, s2, s10, s8
    fmadd s8, s3, s11, s8

    str s0, [sp, #0]
    str s8, [sp, #4]
    str s1, [sp, #8]
    // R0=(0, 0, -1), U0=(-ss, cs, 0), F0=(cs, ss, 0)
    fmov s4, #-1.0
    fneg s5, s10
    str wzr, [sp, #12]
    str wzr, [sp, #16]
    str s4,  [sp, #20]
    str s5,  [sp, #24]
    str s11, [sp, #28]
    str wzr, [sp, #32]
    str s11, [sp, #36]
    str s10, [sp, #40]
    str wzr, [sp, #44]
    b .Lrc_headlook

.Lrc_drop:
    adrp x21, k_rc_drop@PAGE
    add x21, x21, k_rc_drop@PAGEOFF
    ldr s0, [x21, #0]
    ldr s1, [x21, #4]
    mov x0, x19
    bl _math_terrain_height
    fmov s8, s0                         // hy

    mov w3, #240
    udiv w4, w22, w3
    msub w4, w4, w3, w22                // p = ticks % 240
    ldr s16, [x21, #12]                 // 0.6
    ldr s17, [x21, #16]                 // 8.4
    ldr s18, [x21, #20]                 // 9.0
    cmp w4, #140
    b.ge 1f
    scvtf s0, w4
    ldr s1, [x21, #24]                  // 140.0
    fdiv s0, s0, s1
    fmadd s9, s0, s17, s16              // lift
    b 4f
1:
    cmp w4, #170
    b.ge 2f
    fmov s9, s18
    b 4f
2:
    cmp w4, #196
    b.ge 3f
    sub w5, w4, #170
    scvtf s0, w5
    ldr s1, [x21, #28]                  // 26.0
    fdiv s0, s0, s1
    fmul s0, s0, s0
    fmsub s9, s0, s17, s18
    b 4f
3:
    fmov s9, s16
4:
    fadd s8, s8, s9                     // hy + lift
    ldr s0, [x21, #36]                  // 0.55
    fadd s8, s8, s0                     // eye.y

    scvtf s0, w22
    ldr s1, [x21, #8]                   // 0.045
    fmul s10, s0, s1                    // spin
    fmov s0, s10
    mov x0, x19
    bl _math_sin_f
    fmov s11, s0                        // sr
    fmov s0, s10
    mov x0, x19
    bl _math_cos_f
    fmov s12, s0                        // cr

    ldr s0, [x21, #0]                   // 32.8
    ldr s1, [x21, #4]                   // 32.0
    ldr s2, [x21, #32]                  // r=1.55
    fmadd s0, s2, s12, s0               // eye.x = 32.8 + 1.55*cr
    fmadd s1, s2, s11, s1               // eye.z = 32.0 + 1.55*sr

    str s0, [sp, #0]
    str s8, [sp, #4]
    str s1, [sp, #8]
    // R0=(sr, 0, -cr), U0=(0, 1, 0), F0=(cr, 0, sr)
    fneg s3, s12
    fmov s4, #1.0
    str s11, [sp, #12]
    str wzr, [sp, #16]
    str s3,  [sp, #20]
    str wzr, [sp, #24]
    str s4,  [sp, #28]
    str wzr, [sp, #32]
    str s12, [sp, #36]
    str wzr, [sp, #40]
    str s11, [sp, #44]

.Lrc_headlook:
    // Apply rider head-look (lyaw, lpitch) to R0, U0, F0
    ldr s8,  [x20, #ENG_RIDE_LYAW]
    ldr s9,  [x20, #ENG_RIDE_LPITCH]

    fmov s0, s8
    mov x0, x19
    bl _math_sin_f
    fmov s10, s0                        // sy
    fmov s0, s8
    mov x0, x19
    bl _math_cos_f
    fmov s11, s0                        // cy

    fmov s0, s9
    mov x0, x19
    bl _math_sin_f
    fmov s12, s0                        // sp
    fmov s0, s9
    mov x0, x19
    bl _math_cos_f
    fmov s13, s0                        // cp

    // Load R0(s0..s2), U0(s3..s5), F0(s6..s7, s16)
    ldr s0,  [sp, #12]
    ldr s1,  [sp, #16]
    ldr s2,  [sp, #20]
    ldr s3,  [sp, #24]
    ldr s4,  [sp, #28]
    ldr s5,  [sp, #32]
    ldr s6,  [sp, #36]
    ldr s7,  [sp, #40]
    ldr s16, [sp, #44]

    // F1 = cy*F0 + sy*R0 -> (s17, s18, s19)
    fmul s17, s6,  s11
    fmadd s17, s0, s10, s17
    fmul s18, s7,  s11
    fmadd s18, s1, s10, s18
    fmul s19, s16, s11
    fmadd s19, s2, s10, s19

    // R = R1 = cy*R0 - sy*F0 -> (s23, s24, s25)
    fmul s23, s0, s11
    fmsub s23, s6,  s10, s23
    fmul s24, s1, s11
    fmsub s24, s7,  s10, s24
    fmul s25, s2, s11
    fmsub s25, s16, s10, s25

    // F = cp*F1 - sp*U0 -> (s20, s21, s22)
    fmul s20, s17, s13
    fmsub s20, s3, s12, s20
    fmul s21, s18, s13
    fmsub s21, s4, s12, s21
    fmul s22, s19, s13
    fmsub s22, s5, s12, s22

    // U = sp*F1 + cp*U0 -> (s26, s27, s28)
    fmul s26, s3, s13
    fmadd s26, s17, s12, s26
    fmul s27, s4, s13
    fmadd s27, s18, s12, s27
    fmul s28, s5, s13
    fmadd s28, s19, s12, s28

    // Store R, U, F and cam_pos
    str s23, [x20, #ENG_CAM_R]
    str s24, [x20, #ENG_CAM_R + 4]
    str s25, [x20, #ENG_CAM_R + 8]
    str s26, [x20, #ENG_CAM_U]
    str s27, [x20, #ENG_CAM_U + 4]
    str s28, [x20, #ENG_CAM_U + 8]
    str s20, [x20, #ENG_CAM_F]
    str s21, [x20, #ENG_CAM_F + 4]
    str s22, [x20, #ENG_CAM_F + 8]

    ldr s29, [sp, #0]
    ldr s30, [sp, #4]
    ldr s31, [sp, #8]
    str s29, [x20, #ENG_CAM_PX]
    str s30, [x20, #ENG_CAM_PY]
    str s31, [x20, #ENG_CAM_PZ]

    // Fill 4x4 ENG_VIEW_MAT
    add x1, x20, #ENG_VIEW_MAT
    fmul s0, s23, s29
    fmadd s0, s24, s30, s0
    fmadd s0, s25, s31, s0
    fneg s0, s0
    stp s23, s24, [x1, #0]
    stp s25, s0,  [x1, #8]

    fmul s0, s26, s29
    fmadd s0, s27, s30, s0
    fmadd s0, s28, s31, s0
    fneg s0, s0
    stp s26, s27, [x1, #16]
    stp s28, s0,  [x1, #24]

    fmul s0, s20, s29
    fmadd s0, s21, s30, s0
    fmadd s0, s22, s31, s0
    fneg s0, s0
    stp s20, s21, [x1, #32]
    stp s22, s0,  [x1, #40]

    fmov s0, wzr
    fmov s1, #1.0
    stp s0, s0, [x1, #48]
    stp s0, s1, [x1, #56]

    add sp, sp, #64
    ldp d14, d15, [sp, #96]
    ldp d12, d13, [sp, #80]
    ldp d10, d11, [sp, #64]
    ldp d8, d9, [sp, #48]
    ldp x21, x22, [sp, #32]
    ldp x19, x20, [sp, #16]
    ldp x29, x30, [sp], #112
    ret
