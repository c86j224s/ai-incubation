.include "arena.inc"

.section __TEXT,__const
.p2align 2
k_ambient:      .float 0.35
k_diffuse:      .float 0.65
k_one:          .float 1.0
k_half:         .float 0.5
k_min_area:     .float 0.001
k_max_clip:     .float 8192.0
k_min_clip:     .float -8192.0
k_x_min_clamp:  .float -1.0
k_x_max_clamp:  .float 1025.0
k_y_min_clamp:  .float -1.0
k_y_max_clamp:  .float 769.0
k_four:         .float 4.0
k_max_steps:    .float 1024.0
k_line_bias:    .float 0.0004
k_rock_h:       .float 5.2
k_snow_h:       .float 7.4
k_quarter:      .float 0.25
k_eps_n:        .float 0.00001
k_tex_ambient:  .float 0.40
k_tex_diffuse:  .float 0.60
k_tex_scale256: .float 256.0
k_uv_macro:     .float 32.0
k_uv_tile:      .float 64.0
k_wave_spd:     .float 0.25
k_wave_half:    .float 0.5
k_ferris_spd:   .float 0.018
k_ferris_hub_y: .float 4.55
k_ferris_c:     .float 0.825336
k_ferris_s:     .float 0.564642
k_ferris_x:     .float 14.2
k_ferris_z:     .float 24.8
k_car_x:        .float 35.2
k_car_z:        .float 23.8
k_car_spd:      .float 0.028
k_car_bob_spd:  .float 0.08
k_car_bob_amp:  .float 0.14
k_vik_x:        .float 23.5
k_vik_z:        .float 11.8
k_vik_piv_y:    .float 4.20
k_vik_spd:      .float 0.035
k_vik_amp:      .float 0.92
k_drp_x:        .float 32.8
k_drp_z:        .float 32.0
k_drp_spd:      .float 0.045
k_drp_min_y:    .float 0.6
k_drp_span_y:   .float 8.4
k_drp_max_y:    .float 9.0
k_drp_t1:       .float 140.0
k_drp_t2:       .float 26.0
k_rail_off:     .float 0.38
k_rail_w:       .float 0.06
k_rail_h:       .float 0.07
k_seg_lap:      .float 0.52
k_spine_off:    .float 0.14
k_spine_w:      .float 0.10
k_tie_off:      .float 0.06
k_tie_w:        .float 0.44
k_tie_h:        .float 0.04
k_pillar_w:     .float 0.11
k_pillar_min:   .float 0.40
k_car_up:       .float 0.25
k_car_rx:       .float 0.36
k_car_ux:       .float 0.20
k_car_fx:       .float 0.52
k_chs_up:       .float 0.07
k_chs_rx:       .float 0.38
k_chs_ux:       .float 0.06
k_chs_fx:       .float 0.54
k_nose_fwd:     .float 0.55
k_nose_up:      .float 0.22
k_nose_rx:      .float 0.28
k_nose_ux:      .float 0.14
k_nose_fx:      .float 0.12

.p2align 4
k_lane_offsets: .float 0.0, 1.0, 2.0, 3.0

k_box_tris:
    .byte 4,5,7, 4,7,6    // +F
    .byte 1,0,2, 1,2,3    // -F
    .byte 5,1,3, 5,3,7    // +R
    .byte 0,4,6, 0,6,2    // -R
    .byte 6,7,3, 6,3,2    // +U
    .byte 0,1,5, 0,5,4    // -U

.p2align 2
k_station_boxes:
    // Platform deck: cx,cy,cz, rx,0,0, 0,uy,0, 0,0,fz, color
    .float 24.5, 1.45, 18.6,  2.2, 0.0, 0.0,  0.0, 0.45, 0.0,  0.0, 0.0, 0.8, 0.0
    .long 0xFF887868
    // Canopy roof
    .float 24.5, 3.40, 19.2,  2.3, 0.0, 0.0,  0.0, 0.12, 0.0,  0.0, 0.0, 1.3, 0.0
    .long 0xFFB83838
    // Post 1
    .float 22.6, 2.50, 18.2,  0.12, 0.0, 0.0, 0.0, 0.90, 0.0,  0.0, 0.0, 0.12, 0.0
    .long 0xFF58606C
    // Post 2
    .float 26.4, 2.50, 18.2,  0.12, 0.0, 0.0, 0.0, 0.90, 0.0,  0.0, 0.0, 0.12, 0.0
    .long 0xFF58606C

k_g_mid_y:      .float 0.36
k_g_bob_h:      .float 0.025
k_g_hscale:     .float 0.72
k_g_min_px:     .float 2.0
k_g_wfrac:      .float 0.15
k_g_tfrac:      .float 0.32
k_g_hfrac:      .float 0.26
k_g_sx_min:     .float -32.0
k_g_sx_max:     .float 1056.0
k_g_sy_min:     .float -48.0
k_g_sy_max:     .float 816.0
k_cur_lift:     .float 0.18
k_cur_r_big:    .float 1.4
k_cur_r_trk:    .float 0.75
k_g_lod_iz:     .float 0.020
k_g_min_spd:    .float 0.05

// 3x5 bitmap digits 0..6 packed as 15 bits (row-major bit 14..0)
k_digit_bits:
    .long 0x7B6F    // 0: 111 101 101 101 111
    .long 0x2497    // 1: 010 110 010 010 111
    .long 0x73E7    // 2: 111 001 111 100 111
    .long 0x739F    // 3: 111 001 111 001 111
    .long 0x5BC9    // 4: 101 101 111 001 001
    .long 0x79CF    // 5: 111 100 111 001 111
    .long 0x79EF    // 6: 111 100 111 101 111
k_tool_colors:
    .long 0xFF28A0D8, 0xFF28B878, 0xFFD87028, 0xFFD8B020
    .long 0xFF2ECC71, 0xFF0EA5E9, 0xFFF59E0B
k_cur_colors:
    .long 0xFFFFFFFF, 0xFF00F0FF, 0xFFFF8800, 0xFFFFEA00
    .long 0xFF4ADE80, 0xFF38BDF8, 0xFFFBBF24, 0xFFFF3B30

.p2align 2
// Station xform: O=(24.5, 1.0, 19.0), R=(1,0,0), U=(0,1,0), F=(0,0,1)
k_station_xform:
    .float 24.5, 1.0, 19.0
    .float  1.0, 0.0,  0.0
    .float  0.0, 1.0,  0.0
    .float  0.0, 0.0,  1.0

// Park arch xform: O=(24.5, 1.0, 30.8), R=(1,0,0), U=(0,1,0), F=(0,0,1)
k_arch_xform:
    .float 24.5, 1.0, 30.8
    .float  1.0, 0.0,  0.0
    .float  0.0, 1.0,  0.0
    .float  0.0, 0.0,  1.0

// 3 Kiosks: (x, z, rx, rz, fx, fz) -> 24 bytes each
k_kiosks:
    .float 20.2, 21.5,  0.0, -1.0,  1.0,  0.0
    .float 28.8, 21.5,  0.0,  1.0, -1.0,  0.0
    .float 20.2, 27.5,  0.0, -1.0,  1.0,  0.0

// 32 Trees (x, z, scale, type: 0=pine, 1=oak) -> 16 bytes each
.equ TREE_COUNT, 32
k_trees:
    .float  5.5,  6.5, 1.05, 0
    .float  6.5, 16.5, 0.95, 1
    .float 16.0,  6.0, 1.10, 0
    .float 22.0,  7.5, 0.90, 1
    .float 27.5,  8.5, 1.15, 0
    .float 33.0,  6.5, 1.00, 0
    .float 42.5,  7.0, 1.20, 0
    .float 44.0, 14.5, 0.95, 0
    .float 43.5, 22.5, 1.05, 1
    .float 44.0, 31.5, 1.10, 0
    .float 42.0, 39.5, 1.00, 0
    .float 35.5, 42.5, 1.15, 1
    .float 27.5, 43.5, 0.95, 1
    .float 19.5, 42.0, 1.10, 0
    .float 12.5, 43.0, 1.05, 0
    .float  6.0, 39.5, 1.20, 0
    .float  5.5, 31.5, 0.95, 1
    .float  6.0, 23.5, 1.05, 0
    .float 16.2, 19.5, 0.85, 1
    .float 16.2, 26.0, 0.90, 1
    .float 39.5, 19.0, 0.95, 1
    .float 37.5, 28.0, 0.85, 0
    .float 27.0, 32.8, 0.90, 1
    .float 21.5, 32.8, 0.95, 1
    .float 16.8, 11.2, 0.85, 1
    .float 29.0, 13.5, 1.00, 0
    .float 32.5, 11.0, 1.10, 0
    .float 41.0, 26.5, 0.90, 1
    .float 38.5, 34.5, 1.05, 0
    .float 25.5, 36.5, 0.95, 1
    .float 13.0, 31.5, 0.95, 1
    .float  8.5, 33.5, 1.00, 0

.text
.p2align 2

// ---------------------------------------------------------------------------
// void _render_clear_buffers(void *arena [x0])
// NEON 128-bit clear of Z-Buffer (0.0f) and Sky Gradient Framebuffer
// ---------------------------------------------------------------------------
.global _render_clear_buffers
_render_clear_buffers:
    stp x29, x30, [sp, #-112]!
    mov x29, sp
    stp x19, x20, [sp, #16]
    stp x21, x22, [sp, #32]
    stp x23, x24, [sp, #48]
    stp x25, x26, [sp, #64]
    stp x27, x28, [sp, #80]
    stp d8, d9, [sp, #96]
    sub sp, sp, #48
    stp d10, d11, [sp, #0]
    stp d12, d13, [sp, #16]
    stp d14, d15, [sp, #32]

    mov x19, x0

    // 1) Clear Z-buffer (0x300000 bytes = 49152 x 64B)
    ADD_PAGE x1, x19, OFF_ZBUF
    movi v0.16b, #0
    movi v1.16b, #0
    mov w2, #49152
.Lzclear_loop:
    stp q0, q1, [x1], #32
    stp q0, q1, [x1], #32
    subs w2, w2, #1
    b.ne .Lzclear_loop

    // 2) 3-stop atmospheric sky gradient: Zenith(32,84,178) -> Mid(92,164,226) -> Horizon(244,206,168)
    ADD_PAGE x1, x19, OFF_FB
    mov w2, #0
    LOAD_U32 w10, 0xFF000000
    mov w11, #256
.Lsky_row:
    cmp w2, #256
    b.ge .Lsky_lower_half

    // Upper sky y in [0..255]: blend Zenith -> Mid
    mov w3, #60
    mul w3, w3, w2
    lsr w3, w3, #8
    add w3, w3, #32

    mov w5, #80
    mul w5, w5, w2
    lsr w5, w5, #8
    add w5, w5, #84

    mov w6, #48
    mul w6, w6, w2
    lsr w6, w6, #8
    add w6, w6, #178
    b .Lsky_pack

.Lsky_lower_half:
    // Lower sky y in [256..767]: t = min(y - 256, 256)
    sub w4, w2, #256
    cmp w4, w11
    csel w4, w4, w11, lt

    mov w3, #152
    mul w3, w3, w4
    lsr w3, w3, #8
    add w3, w3, #92

    mov w5, #42
    mul w5, w5, w4
    lsr w5, w5, #8
    add w5, w5, #164

    mov w6, #58
    mul w6, w6, w4
    lsr w6, w6, #8
    mov w7, #226
    sub w6, w7, w6

.Lsky_pack:
    orr w7, w10, w3, lsl #16
    orr w7, w7, w5, lsl #8
    orr w7, w7, w6
    dup v0.4s, w7
    mov v1.16b, v0.16b

    mov w8, #64
.Lsky_col:
    stp q0, q1, [x1], #32
    stp q0, q1, [x1], #32
    subs w8, w8, #1
    b.ne .Lsky_col

    add w2, w2, #1
    cmp w2, #SCREEN_H
    b.lt .Lsky_row

    // 3) Subtle animated upper-sky cloud wisps
    add x20, x19, #OFF_ENGINE
    ldr w0, [x20, #ENG_TICKS]
    scvtf s8, w0
    ldr s9, [x20, #ENG_CAM_YAW]
    adrp x21, k_cloud_consts@PAGE
    add x21, x21, k_cloud_consts@PAGEOFF
    ldr s0, [x21, #0]                    // 0.25
    ldr s1, [x21, #4]                    // 220.0
    fmul s10, s8, s0
    fmsub s10, s9, s1, s10               // drift = ticks*0.25 - yaw*220

    adrp x22, k_clouds@PAGE
    add x22, x22, k_clouds@PAGEOFF
    ADD_PAGE x27, x19, OFF_FB
    mov w23, #0
.Lcloud_loop:
    cmp w23, #7
    b.ge .Lsky_sun
    lsl w0, w23, #4
    add x1, x22, w0, uxtw
    ldr s0, [x1, #0]                    // base_x
    ldr w25, [x1, #4]                   // cy
    ldr w26, [x1, #8]                   // rx
    ldr w28, [x1, #12]                  // ry

    fadd s0, s0, s10
    ldr s1, [x21, #16]                   // 100.0
    fadd s0, s0, s1
    ldr s2, [x21, #12]                   // 1/1240.0
    fmul s3, s0, s2
    fcvtms w0, s3
    scvtf s3, w0
    ldr s4, [x21, #8]                    // 1240.0
    fmsub s0, s3, s4, s0
    fsub s0, s0, s1                      // cx_f in [-100..1140)
    fcvtns w24, s0                       // cx

    fmov s0, #1.0
    scvtf s1, w26
    fmul s1, s1, s1
    fdiv s11, s0, s1                     // inv_rx2
    scvtf s2, w28
    fmul s2, s2, s2
    fdiv s12, s0, s2                     // inv_ry2

    sub w2, w25, w28
    cmp w2, #0
    csel w2, wzr, w2, lt                 // y0
    add w3, w25, w28
    mov w0, #299
    cmp w3, w0
    csel w3, w0, w3, gt                  // y1
    cmp w2, w3
    b.gt .Lcloud_next

    sub w4, w24, w26
    cmp w4, #0
    csel w4, wzr, w4, lt                 // x0
    add w5, w24, w26
    mov w0, #1023
    cmp w5, w0
    csel w5, w0, w5, gt                  // x1
    cmp w4, w5
    b.gt .Lcloud_next

    mov w6, w2                           // y
.Lcloud_y:
    sub w7, w6, w25                      // dy
    scvtf s0, w7
    fmul s0, s0, s0
    fmul s13, s0, s12                    // dy2

    cmp w7, #0
    b.lt .Lcloud_top_col
    mov w11, #222
    mov w12, #224
    mov w13, #236
    b .Lcloud_row_ptr
.Lcloud_top_col:
    mov w11, #255
    mov w12, #248
    mov w13, #238

.Lcloud_row_ptr:
    lsl w8, w6, #10
    add w8, w8, w4
    add x8, x27, w8, uxtw #2
    mov w9, w4                           // x
.Lcloud_x:
    sub w10, w9, w24                     // dx
    scvtf s0, w10
    fmul s0, s0, s0
    fmadd s0, s0, s11, s13               // d2
    fmov s1, #1.0
    fcmp s0, s1
    b.ge .Lcloud_skip_px

    fsub s0, s1, s0
    fmul s0, s0, s0
    ldr s2, [x21, #20]                   // 0.55
    ldr s3, [x21, #24]                   // 256.0
    fmul s0, s0, s2
    fmul s0, s0, s3
    fcvtns w14, s0                       // a256

    ldr w15, [x8]
    ubfx w16, w15, #16, #8
    ubfx w17, w15, #8, #8
    and w0, w15, #0xFF

    sub w1, w11, w16
    mul w1, w1, w14
    asr w1, w1, #8
    add w16, w16, w1

    sub w1, w12, w17
    mul w1, w1, w14
    asr w1, w1, #8
    add w17, w17, w1

    sub w1, w13, w0
    mul w1, w1, w14
    asr w1, w1, #8
    add w0, w0, w1

    movz w1, #0xFF00, lsl #16
    orr w1, w1, w16, lsl #16
    orr w1, w1, w17, lsl #8
    orr w1, w1, w0
    str w1, [x8]

.Lcloud_skip_px:
    add x8, x8, #4
    add w9, w9, #1
    cmp w9, w5
    b.le .Lcloud_x

    add w6, w6, #1
    cmp w6, w3
    b.le .Lcloud_y

.Lcloud_next:
    add w23, w23, #1
    b .Lcloud_loop

    // 4) Projected Solar Disc + Radial Mie Golden Halo
.Lsky_sun:
    ldr s0, [x20, #ENG_SUN_X]
    ldr s1, [x20, #ENG_SUN_Y]
    ldr s2, [x20, #ENG_SUN_Z]

    ldr s3, [x20, #ENG_CAM_F]
    ldr s4, [x20, #ENG_CAM_F + 4]
    ldr s5, [x20, #ENG_CAM_F + 8]
    fmul s6, s0, s3
    fmadd s6, s1, s4, s6
    fmadd s6, s2, s5, s6                 // vz = dot(sun, cam_f)

    adrp x21, k_sun_consts@PAGE
    add x21, x21, k_sun_consts@PAGEOFF
    ldr s7, [x21, #0]                    // 0.10
    fcmp s6, s7
    b.le .Lsky_done

    ldr s3, [x20, #ENG_CAM_R]
    ldr s4, [x20, #ENG_CAM_R + 4]
    ldr s5, [x20, #ENG_CAM_R + 8]
    fmul s7, s0, s3
    fmadd s7, s1, s4, s7
    fmadd s7, s2, s5, s7                 // vx

    ldr s3, [x20, #ENG_CAM_U]
    ldr s4, [x20, #ENG_CAM_U + 4]
    ldr s5, [x20, #ENG_CAM_U + 8]
    fmul s10, s0, s3
    fmadd s10, s1, s4, s10
    fmadd s10, s2, s5, s10               // vy

    ldr s11, [x20, #ENG_FOCAL]
    fdiv s11, s11, s6                    // focal / vz
    ldr s12, [x21, #4]                   // 512.0
    ldr s13, [x21, #8]                   // 384.0
    fmadd s8, s7, s11, s12               // sun_sx
    fmsub s9, s10, s11, s13              // sun_sy

    ldr s14, [x21, #12]                  // 150.0
    fsub s0, s8, s14
    fcvtms w2, s0
    cmp w2, #0
    csel w2, wzr, w2, lt
    fadd s0, s8, s14
    fcvtps w3, s0
    mov w0, #1023
    cmp w3, w0
    csel w3, w0, w3, gt
    cmp w2, w3
    b.gt .Lsky_done

    fsub s0, s9, s14
    fcvtms w4, s0
    cmp w4, #0
    csel w4, wzr, w4, lt
    fadd s0, s9, s14
    fcvtps w5, s0
    mov w0, #767
    cmp w5, w0
    csel w5, w0, w5, gt
    cmp w4, w5
    b.gt .Lsky_done

    ldr s10, [x21, #40]                  // 0.5
    ldr s12, [x21, #16]                  // 22500.0
    ldr s13, [x21, #20]                  // 16.0
    ldr s14, [x21, #24]                  // 1/150.0
    LOAD_U32 w15, 0xFFFFFFF2             // sun disc core
    mov w16, #255

    mov w6, w4                           // y
.Lsun_y:
    scvtf s0, w6
    fadd s0, s0, s10
    fsub s0, s0, s9
    fmul s11, s0, s0                     // dy2

    lsl w8, w6, #10
    add w8, w8, w2
    add x8, x27, w8, uxtw #2
    mov w7, w2                           // x
.Lsun_x:
    scvtf s0, w7
    fadd s0, s0, s10
    fsub s0, s0, s8
    fmadd s0, s0, s0, s11                // r2
    fcmp s0, s12
    b.ge .Lsun_skip

    fsqrt s0, s0                         // r
    fcmp s0, s13
    b.ge .Lsun_halo
    str w15, [x8]
    b .Lsun_skip

.Lsun_halo:
    fmov s1, #1.0
    fmsub s1, s0, s14, s1                // 1 - r/150
    fmul s1, s1, s1                      // h = (1 - r/150)^2

    ldr w9, [x8]
    ubfx w10, w9, #16, #8
    ubfx w11, w9, #8, #8
    and w12, w9, #0xFF

    ldr s2, [x21, #28]                   // add_r
    fmul s2, s2, s1
    fcvtns w0, s2
    add w10, w10, w0
    cmp w10, w16
    csel w10, w16, w10, gt

    ldr s2, [x21, #32]                   // add_g
    fmul s2, s2, s1
    fcvtns w0, s2
    add w11, w11, w0
    cmp w11, w16
    csel w11, w16, w11, gt

    ldr s2, [x21, #36]                   // add_b
    fmul s2, s2, s1
    fcvtns w0, s2
    add w12, w12, w0
    cmp w12, w16
    csel w12, w16, w12, gt

    movz w0, #0xFF00, lsl #16
    orr w0, w0, w10, lsl #16
    orr w0, w0, w11, lsl #8
    orr w0, w0, w12
    str w0, [x8]

.Lsun_skip:
    add x8, x8, #4
    add w7, w7, #1
    cmp w7, w3
    b.le .Lsun_x

    add w6, w6, #1
    cmp w6, w5
    b.le .Lsun_y

.Lsky_done:
    // Reset triangle counter
    add x1, x19, #OFF_ENGINE
    str wzr, [x1, #ENG_TRIS]

    ldp d14, d15, [sp, #32]
    ldp d12, d13, [sp, #16]
    ldp d10, d11, [sp, #0]
    add sp, sp, #48
    ldp d8, d9, [sp, #96]
    ldp x27, x28, [sp, #80]
    ldp x25, x26, [sp, #64]
    ldp x23, x24, [sp, #48]
    ldp x21, x22, [sp, #32]
    ldp x19, x20, [sp, #16]
    ldp x29, x30, [sp], #112
    ret

// ---------------------------------------------------------------------------
// uint32_t _render_shade_color(uint32_t argb [w0], float ndotl [s0]) -> w0
// Leaf function, preserves x0 if needed? No, w0 is return value!
// ---------------------------------------------------------------------------
.global _render_shade_color
_render_shade_color:
    // Warm golden sunlight + cool sky-tinted shadow ambient
    fmov s1, #1.0
    fmov s2, wzr
    fmax s0, s0, s2
    fmin s0, s0, s1                     // diff = clamp(ndotl, 0, 1)

    adrp x1, k_hemi_shade@PAGE
    add x1, x1, k_hemi_shade@PAGEOFF
    and w2, w0, #0xFF                   // B
    ubfx w3, w0, #8, #8                 // G
    ubfx w4, w0, #16, #8                // R
    mov w5, #255

    // B * (0.45 + 0.62*diff)
    ldp s1, s2, [x1, #0]
    fmadd s3, s0, s2, s1
    scvtf s4, w2
    fmul s4, s4, s3
    fcvtns w2, s4
    cmp w2, #0
    csel w2, wzr, w2, lt
    cmp w2, w5
    csel w2, w5, w2, gt

    // G * (0.38 + 0.72*diff)
    ldp s1, s2, [x1, #8]
    fmadd s3, s0, s2, s1
    scvtf s4, w3
    fmul s4, s4, s3
    fcvtns w3, s4
    cmp w3, #0
    csel w3, wzr, w3, lt
    cmp w3, w5
    csel w3, w5, w3, gt

    // R * (0.34 + 0.76*diff)
    ldp s1, s2, [x1, #16]
    fmadd s3, s0, s2, s1
    scvtf s4, w4
    fmul s4, s4, s3
    fcvtns w4, s4
    cmp w4, #0
    csel w4, wzr, w4, lt
    cmp w4, w5
    csel w4, w5, w4, gt

    movz w6, #0xFF00, lsl #16
    orr w0, w6, w4, lsl #16
    orr w0, w0, w3, lsl #8
    orr w0, w0, w2
    ret

// ---------------------------------------------------------------------------
// void _render_draw_tri_screen(void *arena [x0], TriScreen *tri [x1])
// TriScreen (40B): x0,y0,iz0, x1,y1,iz1, x2,y2,iz2, color_u32
// NEON 4-pixel Z-buffered flat triangle rasterizer with top-left fill rule
// ---------------------------------------------------------------------------
.global _render_draw_tri_screen
_render_draw_tri_screen:
    stp x29, x30, [sp, #-112]!
    mov x29, sp
    stp x19, x20, [sp, #16]
    stp x21, x22, [sp, #32]
    stp d8, d9, [sp, #48]
    stp d10, d11, [sp, #64]
    stp d12, d13, [sp, #80]
    stp d14, d15, [sp, #96]

    // Load TriScreen fields into scalar registers s12..s26 (never clobbered by v0..v7)
    ldr s13, [x1, #0]                   // x0
    ldr s14, [x1, #4]                   // y0
    ldr s12, [x1, #8]                   // iz0
    ldr s15, [x1, #12]                  // x1
    ldr s24, [x1, #16]                  // y1
    ldr s16, [x1, #20]                  // iz1
    ldr s25, [x1, #24]                  // x2
    ldr s26, [x1, #28]                  // y2
    ldr s17, [x1, #32]                  // iz2
    ldr w19, [x1, #36]                  // color_u32

    // Back-face cull: area2 = (x1 - x0)*(y2 - y0) - (y1 - y0)*(x2 - x0)
    fsub s18, s15, s13                  // dx10
    fsub s19, s24, s14                  // dy10
    fsub s20, s25, s13                  // dx20
    fsub s21, s26, s14                  // dy20
    fmul s22, s18, s21
    fmsub s22, s19, s20, s22            // area2

    adrp x2, k_min_area@PAGE
    add x2, x2, k_min_area@PAGEOFF
    ldr s23, [x2]                       // 0.001
    fcmp s22, s23
    b.le .Ltri_done

    // Bounding-box screen & extreme-coordinate guard
    fmin s27, s13, s15
    fmin s27, s27, s25                  // min_x
    fmax s28, s13, s15
    fmax s28, s28, s25                  // max_x
    fmin s29, s14, s24
    fmin s29, s29, s26                  // min_y
    fmax s30, s14, s24
    fmax s30, s30, s26                  // max_y

    fmov s31, wzr
    fcmp s28, s31
    b.le .Ltri_done
    fcmp s30, s31
    b.le .Ltri_done
    LOAD_F32 s31, w2, 0x44800000        // 1024.0
    fcmp s27, s31
    b.ge .Ltri_done
    LOAD_F32 s31, w2, 0x44400000        // 768.0
    fcmp s29, s31
    b.ge .Ltri_done

    adrp x2, k_max_clip@PAGE
    add x2, x2, k_max_clip@PAGEOFF
    ldp s31, s0, [x2]                   // 8192.0, -8192.0
    fcmp s27, s0
    b.lt .Ltri_done
    fcmp s29, s0
    b.lt .Ltri_done
    fcmp s28, s31
    b.gt .Ltri_done
    fcmp s30, s31
    b.gt .Ltri_done

    // Increment rendered triangle count
    add x2, x0, #OFF_ENGINE
    ldr w3, [x2, #ENG_TRIS]
    add w3, w3, #1
    str w3, [x2, #ENG_TRIS]

    // Exact screen-space depth gradients using (x0, y0, iz0) as plane anchor
    fmov s23, #1.0
    fdiv s22, s23, s22                  // inv_area
    fsub s27, s16, s12                  // diz10
    fsub s28, s17, s12                  // diz20
    fmul s29, s27, s21
    fmsub s29, s28, s19, s29
    fmul s8, s29, s22                   // s8 = diz_dx
    fmul s29, s18, s28
    fmsub s29, s20, s27, s29
    fmul s9, s29, s22                   // s9 = diz_dy

    // Anchor: ref_x=s10, ref_y=s11, ref_iz=s12
    fmov s10, s13
    fmov s11, s14

    // Sort 3 (x, y) pairs by y: v0=(s13,s14), v1=(s15,s24), v2=(s25,s26)
    fcmp s14, s24
    b.le 1f
    fmov s16, s13
    fmov s13, s15
    fmov s15, s16
    fmov s16, s14
    fmov s14, s24
    fmov s24, s16
1:
    fcmp s24, s26
    b.le 2f
    fmov s16, s15
    fmov s15, s25
    fmov s25, s16
    fmov s16, s24
    fmov s24, s26
    fmov s26, s16
2:
    fcmp s14, s24
    b.le 3f
    fmov s16, s13
    fmov s13, s15
    fmov s15, s16
    fmov s16, s14
    fmov s14, s24
    fmov s24, s16
3:
    // Now s14 <= s24 <= s26; v0=(s13,s14), v1=(s15,s24), v2=(s25,s26)
    // NEON constants in v5, v6, v7 ONLY (never touch s0..s7 in scanline loops!)
    dup v5.4s, w19
    adrp x2, k_lane_offsets@PAGE
    add x2, x2, k_lane_offsets@PAGEOFF
    ldr q6, [x2]
    dup v7.4s, v8.s[0]
    fmul v6.4s, v6.4s, v7.4s            // v6 = [0, 1, 2, 3] * diz_dx
    LOAD_F32 s16, w2, 0x40800000        // 4.0f
    fmul s16, s16, s8
    dup v7.4s, v16.s[0]                 // v7 = 4.0f * diz_dx

    ADD_PAGE x20, x0, OFF_FB
    ADD_PAGE x21, x0, OFF_ZBUF

    // Total vertical span slope: dx_02 / dy_02 -> s28
    fsub s16, s26, s14                  // dy02
    adrp x2, k_min_area@PAGE
    add x2, x2, k_min_area@PAGEOFF
    ldr s17, [x2]                       // 0.001
    fcmp s16, s17
    b.le .Ltri_done
    fsub s28, s25, s13
    fdiv s28, s28, s16                  // s28 = slope02

    adrp x2, k_half@PAGE
    add x2, x2, k_half@PAGEOFF
    ldr s27, [x2]                       // s27 = 0.5f

    // --- Upper half: v0..v1 ---
    fsub s16, s24, s14                  // dy01
    fcmp s16, s17
    b.le .Ltri_lower_prep

    fsub s29, s15, s13
    fdiv s29, s29, s16                  // s29 = slope01

    fsub s16, s14, s27
    adrp x2, k_y_min_clamp@PAGE
    add x2, x2, k_y_min_clamp@PAGEOFF
    ldp s18, s19, [x2]                  // -1.0, 769.0
    fmax s16, s16, s18
    fmin s16, s16, s19
    fcvtps w2, s16
    cmp w2, #0
    csel w2, wzr, w2, lt                // w2 = y_start

    fsub s16, s24, s27
    fmax s16, s16, s18
    fmin s16, s16, s19
    fcvtps w3, s16
    sub w3, w3, #1
    mov w4, #SCREEN_H - 1
    cmp w3, w4
    csel w3, w4, w3, gt                 // w3 = y_end
    cmp w2, w3
    b.gt .Ltri_lower_prep

.Lupper_y_loop:
    scvtf s16, w2
    fadd s16, s16, s27                  // py = y + 0.5
    fsub s18, s16, s14                  // py - y0
    fmadd s19, s18, s28, s13            // xa
    fmadd s20, s18, s29, s13            // xb
    fmin s21, s19, s20                  // x_min
    fmax s22, s19, s20                  // x_max

    adrp x4, k_x_min_clamp@PAGE
    add x4, x4, k_x_min_clamp@PAGEOFF
    ldp s18, s19, [x4]                  // -1.0, 1025.0
    fsub s21, s21, s27
    fmax s21, s21, s18
    fmin s21, s21, s19
    fcvtps w4, s21
    cmp w4, #0
    csel w4, wzr, w4, lt                // x_start

    fsub s22, s22, s27
    fmax s22, s22, s18
    fmin s22, s22, s19
    fcvtps w5, s22
    sub w5, w5, #1
    mov w6, #SCREEN_W - 1
    cmp w5, w6
    csel w5, w6, w5, gt                 // x_end

    subs w6, w5, w4
    b.lt .Lupper_next_y
    add w6, w6, #1                      // pixel count

    fsub s18, s16, s11                  // py - ref_y
    fmadd s18, s18, s9, s12             // ref_iz + (py - ref_y)*diz_dy
    scvtf s19, w4
    fadd s19, s19, s27                  // px = x_start + 0.5
    fsub s19, s19, s10                  // px - ref_x
    fmadd s18, s19, s8, s18             // iz_start

    lsl w7, w2, #10
    add w7, w7, w4
    add x8, x20, w7, uxtw #2            // fb_ptr
    add x9, x21, w7, uxtw #2            // z_ptr

    dup v0.4s, v18.s[0]
    fadd v0.4s, v0.4s, v6.4s

.Lupper_neon4:
    cmp w6, #4
    b.lt .Lupper_tail
    ldr q1, [x9]
    fcmgt v2.4s, v0.4s, v1.4s
    mov v4.16b, v2.16b
    bsl v2.16b, v0.16b, v1.16b
    str q2, [x9], #16
    ldr q3, [x8]
    bsl v4.16b, v5.16b, v3.16b
    str q4, [x8], #16
    fadd v0.4s, v0.4s, v7.4s
    sub w6, w6, #4
    b .Lupper_neon4

.Lupper_tail:
    cbz w6, .Lupper_next_y
    fmov s18, s0
.Lupper_tail_loop:
    ldr s19, [x9]
    fcmp s18, s19
    b.le 4f
    str s18, [x9]
    str w19, [x8]
4:
    add x9, x9, #4
    add x8, x8, #4
    fadd s18, s18, s8
    subs w6, w6, #1
    b.ne .Lupper_tail_loop

.Lupper_next_y:
    add w2, w2, #1
    cmp w2, w3
    b.le .Lupper_y_loop

    // --- Lower half: v1..v2 ---
.Ltri_lower_prep:
    fsub s16, s26, s24                  // dy12
    adrp x2, k_min_area@PAGE
    add x2, x2, k_min_area@PAGEOFF
    ldr s17, [x2]
    fcmp s16, s17
    b.le .Ltri_done

    fsub s29, s25, s15
    fdiv s29, s29, s16                  // s29 = slope12

    fsub s16, s24, s27
    adrp x2, k_y_min_clamp@PAGE
    add x2, x2, k_y_min_clamp@PAGEOFF
    ldp s18, s19, [x2]
    fmax s16, s16, s18
    fmin s16, s16, s19
    fcvtps w2, s16
    cmp w2, #0
    csel w2, wzr, w2, lt

    fsub s16, s26, s27
    fmax s16, s16, s18
    fmin s16, s16, s19
    fcvtps w3, s16
    sub w3, w3, #1
    mov w4, #SCREEN_H - 1
    cmp w3, w4
    csel w3, w4, w3, gt
    cmp w2, w3
    b.gt .Ltri_done

.Llower_y_loop:
    scvtf s16, w2
    fadd s16, s16, s27                  // py = y + 0.5
    fsub s18, s16, s14                  // py - y0
    fmadd s19, s18, s28, s13            // xa
    fsub s18, s16, s24                  // py - y1
    fmadd s20, s18, s29, s15            // xb
    fmin s21, s19, s20
    fmax s22, s19, s20

    adrp x4, k_x_min_clamp@PAGE
    add x4, x4, k_x_min_clamp@PAGEOFF
    ldp s18, s19, [x4]
    fsub s21, s21, s27
    fmax s21, s21, s18
    fmin s21, s21, s19
    fcvtps w4, s21
    cmp w4, #0
    csel w4, wzr, w4, lt

    fsub s22, s22, s27
    fmax s22, s22, s18
    fmin s22, s22, s19
    fcvtps w5, s22
    sub w5, w5, #1
    mov w6, #SCREEN_W - 1
    cmp w5, w6
    csel w5, w6, w5, gt

    subs w6, w5, w4
    b.lt .Llower_next_y
    add w6, w6, #1

    fsub s18, s16, s11
    fmadd s18, s18, s9, s12
    scvtf s19, w4
    fadd s19, s19, s27
    fsub s19, s19, s10
    fmadd s18, s19, s8, s18

    lsl w7, w2, #10
    add w7, w7, w4
    add x8, x20, w7, uxtw #2
    add x9, x21, w7, uxtw #2

    dup v0.4s, v18.s[0]
    fadd v0.4s, v0.4s, v6.4s

.Llower_neon4:
    cmp w6, #4
    b.lt .Llower_tail
    ldr q1, [x9]
    fcmgt v2.4s, v0.4s, v1.4s
    mov v4.16b, v2.16b
    bsl v2.16b, v0.16b, v1.16b
    str q2, [x9], #16
    ldr q3, [x8]
    bsl v4.16b, v5.16b, v3.16b
    str q4, [x8], #16
    fadd v0.4s, v0.4s, v7.4s
    sub w6, w6, #4
    b .Llower_neon4

.Llower_tail:
    cbz w6, .Llower_next_y
    fmov s18, s0
.Llower_tail_loop:
    ldr s19, [x9]
    fcmp s18, s19
    b.le 5f
    str s18, [x9]
    str w19, [x8]
5:
    add x9, x9, #4
    add x8, x8, #4
    fadd s18, s18, s8
    subs w6, w6, #1
    b.ne .Llower_tail_loop

.Llower_next_y:
    add w2, w2, #1
    cmp w2, w3
    b.le .Llower_y_loop

.Ltri_done:
    ldp d14, d15, [sp, #96]
    ldp d12, d13, [sp, #80]
    ldp d10, d11, [sp, #64]
    ldp d8, d9, [sp, #48]
    ldp x21, x22, [sp, #32]
    ldp x19, x20, [sp, #16]
    ldp x29, x30, [sp], #112
    ret

// ---------------------------------------------------------------------------
// void _render_draw_tri_tex(void *arena [x0], TriTex *tri [x1])
// TriTex (72B):
//   0x00: x0,y0,iz0,u0,v0   0x14: x1,y1,iz1,u1,v1   0x28: x2,y2,iz2,u2,v2
//   0x3C: shade_256 (u32)   0x40: tex_ptr (u64)
// Z-buffered 64x64 UV-textured triangle rasterizer with SWAR RGB lighting
// ---------------------------------------------------------------------------
.global _render_draw_tri_tex
_render_draw_tri_tex:
    sub sp, sp, #192
    stp x29, x30, [sp, #0]
    mov x29, sp
    stp x19, x20, [sp, #16]
    stp x21, x22, [sp, #32]
    stp x23, x24, [sp, #48]
    stp x25, x26, [sp, #64]
    stp x27, x28, [sp, #80]
    stp d8, d9, [sp, #96]
    stp d10, d11, [sp, #112]
    stp d12, d13, [sp, #128]
    stp d14, d15, [sp, #144]
    // [sp, #160..#183] = ref_u, ref_v, du_dx, du_dy, dv_dx, dv_dy

    // Load screen coords & iz
    ldr s13, [x1, #0x00]                // x0
    ldr s14, [x1, #0x04]                // y0
    ldr s12, [x1, #0x08]                // iz0
    ldr s15, [x1, #0x14]                // x1
    ldr s24, [x1, #0x18]                // y1
    ldr s16, [x1, #0x1C]                // iz1
    ldr s25, [x1, #0x28]                // x2
    ldr s26, [x1, #0x2C]                // y2
    ldr s17, [x1, #0x30]                // iz2

    // Backface cull
    fsub s18, s15, s13                  // dx10
    fsub s19, s24, s14                  // dy10
    fsub s20, s25, s13                  // dx20
    fsub s21, s26, s14                  // dy20
    fmul s22, s18, s21
    fmsub s22, s19, s20, s22            // area2

    adrp x2, k_min_area@PAGE
    add x2, x2, k_min_area@PAGEOFF
    ldr s23, [x2]
    fcmp s22, s23
    b.le .Ltt_done

    // Screen-bounds & extreme-coordinate guard
    fmin s27, s13, s15
    fmin s27, s27, s25
    fmax s28, s13, s15
    fmax s28, s28, s25
    fmin s29, s14, s24
    fmin s29, s29, s26
    fmax s30, s14, s24
    fmax s30, s30, s26

    fmov s31, wzr
    fcmp s28, s31
    b.le .Ltt_done
    fcmp s30, s31
    b.le .Ltt_done
    LOAD_F32 s31, w2, 0x44800000        // 1024.0
    fcmp s27, s31
    b.ge .Ltt_done
    LOAD_F32 s31, w2, 0x44400000        // 768.0
    fcmp s29, s31
    b.ge .Ltt_done

    adrp x2, k_max_clip@PAGE
    add x2, x2, k_max_clip@PAGEOFF
    ldp s31, s0, [x2]
    fcmp s27, s0
    b.lt .Ltt_done
    fcmp s29, s0
    b.lt .Ltt_done
    fcmp s28, s31
    b.gt .Ltt_done
    fcmp s30, s31
    b.gt .Ltt_done

    // Increment triangle count
    add x2, x0, #OFF_ENGINE
    ldr w3, [x2, #ENG_TRIS]
    add w3, w3, #1
    str w3, [x2, #ENG_TRIS]

    // Load shade_256 and tex_ptr
    ldr w22, [x1, #0x3C]
    ldr x23, [x1, #0x40]

    // Exact screen-space gradients for iz, u, v
    fmov s23, #1.0
    fdiv s22, s23, s22                  // inv_area
    fsub s27, s16, s12                  // diz10
    fsub s28, s17, s12                  // diz20
    fmul s29, s27, s21
    fmsub s29, s28, s19, s29
    fmul s8, s29, s22                   // s8 = diz_dx
    fmul s29, s18, s28
    fmsub s29, s20, s27, s29
    fmul s9, s29, s22                   // s9 = diz_dy

    // u gradients
    ldr s0, [x1, #0x0C]                 // u0
    ldr s1, [x1, #0x20]                 // u1
    ldr s2, [x1, #0x34]                 // u2
    str s0, [sp, #160]                  // ref_u
    fsub s3, s1, s0                     // du10
    fsub s4, s2, s0                     // du20
    fmul s5, s3, s21
    fmsub s5, s4, s19, s5
    fmul s5, s5, s22                    // du_dx
    str s5, [sp, #168]
    fcvtzs w21, s5, #16                 // w21 = du_dx_fp
    fmul s6, s18, s4
    fmsub s6, s20, s3, s6
    fmul s6, s6, s22                    // du_dy
    str s6, [sp, #172]

    // v gradients
    ldr s0, [x1, #0x10]                 // v0
    ldr s1, [x1, #0x24]                 // v1
    ldr s2, [x1, #0x38]                 // v2
    str s0, [sp, #164]                  // ref_v
    fsub s3, s1, s0                     // dv10
    fsub s4, s2, s0                     // dv20
    fmul s5, s3, s21
    fmsub s5, s4, s19, s5
    fmul s5, s5, s22                    // dv_dx
    str s5, [sp, #176]
    fcvtzs w27, s5, #16                 // w27 = dv_dx_fp
    fmul s6, s18, s4
    fmsub s6, s20, s3, s6
    fmul s6, s6, s22                    // dv_dy
    str s6, [sp, #180]

    // Anchor ref_x=s10, ref_y=s11, ref_iz=s12
    fmov s10, s13
    fmov s11, s14

    // Sort 3 (x, y) pairs by y: v0=(s13,s14), v1=(s15,s24), v2=(s25,s26)
    fcmp s14, s24
    b.le 1f
    fmov s16, s13
    fmov s13, s15
    fmov s15, s16
    fmov s16, s14
    fmov s14, s24
    fmov s24, s16
1:
    fcmp s24, s26
    b.le 2f
    fmov s16, s15
    fmov s15, s25
    fmov s25, s16
    fmov s16, s24
    fmov s24, s26
    fmov s26, s16
2:
    fcmp s14, s24
    b.le 3f
    fmov s16, s13
    fmov s13, s15
    fmov s15, s16
    fmov s16, s14
    fmov s14, s24
    fmov s24, s16
3:
    ADD_PAGE x19, x0, OFF_FB
    ADD_PAGE x20, x0, OFF_ZBUF
    LOAD_U32 w24, 0x00FF00FF
    LOAD_U32 w25, 0x0000FF00
    LOAD_U32 w26, 0xFF000000

    fsub s16, s26, s14                  // dy02
    adrp x2, k_min_area@PAGE
    add x2, x2, k_min_area@PAGEOFF
    ldr s17, [x2]
    fcmp s16, s17
    b.le .Ltt_done
    fsub s28, s25, s13
    fdiv s28, s28, s16                  // slope02

    adrp x2, k_half@PAGE
    add x2, x2, k_half@PAGEOFF
    ldr s27, [x2]                       // 0.5

    // --- Upper half: v0..v1 ---
    fsub s16, s24, s14
    fcmp s16, s17
    b.le .Ltt_lower_prep

    fsub s29, s15, s13
    fdiv s29, s29, s16                  // slope01

    fsub s16, s14, s27
    adrp x2, k_y_min_clamp@PAGE
    add x2, x2, k_y_min_clamp@PAGEOFF
    ldp s18, s19, [x2]
    fmax s16, s16, s18
    fmin s16, s16, s19
    fcvtps w2, s16
    cmp w2, #0
    csel w2, wzr, w2, lt

    fsub s16, s24, s27
    fmax s16, s16, s18
    fmin s16, s16, s19
    fcvtps w3, s16
    sub w3, w3, #1
    mov w4, #SCREEN_H - 1
    cmp w3, w4
    csel w3, w4, w3, gt
    cmp w2, w3
    b.gt .Ltt_lower_prep

.Ltt_upper_y:
    scvtf s16, w2
    fadd s16, s16, s27                  // py = y + 0.5
    fsub s18, s16, s14
    fmadd s19, s18, s28, s13
    fmadd s20, s18, s29, s13
    fmin s21, s19, s20
    fmax s22, s19, s20

    adrp x4, k_x_min_clamp@PAGE
    add x4, x4, k_x_min_clamp@PAGEOFF
    ldp s18, s19, [x4]
    fsub s21, s21, s27
    fmax s21, s21, s18
    fmin s21, s21, s19
    fcvtps w4, s21
    cmp w4, #0
    csel w4, wzr, w4, lt

    fsub s22, s22, s27
    fmax s22, s22, s18
    fmin s22, s22, s19
    fcvtps w5, s22
    sub w5, w5, #1
    mov w6, #SCREEN_W - 1
    cmp w5, w6
    csel w5, w6, w5, gt

    subs w6, w5, w4
    b.lt .Ltt_upper_next
    add w6, w6, #1

    fsub s16, s16, s11                  // py_dy = py - ref_y
    scvtf s19, w4
    fadd s19, s19, s27
    fsub s19, s19, s10                  // px_dx = (x_start + 0.5) - ref_x

    fmadd s18, s16, s9, s12
    fmadd s18, s19, s8, s18             // iz_start

    ldr s20, [sp, #160]                 // ref_u
    ldr s21, [sp, #172]                 // du_dy
    ldr s22, [sp, #168]                 // du_dx
    fmadd s20, s16, s21, s20
    fmadd s20, s19, s22, s20
    fcvtzs w11, s20, #16                // u_fp

    ldr s20, [sp, #164]                 // ref_v
    ldr s21, [sp, #180]                 // dv_dy
    ldr s22, [sp, #176]                 // dv_dx
    fmadd s20, s16, s21, s20
    fmadd s20, s19, s22, s20
    fcvtzs w12, s20, #16                // v_fp

    lsl w7, w2, #10
    add w7, w7, w4
    add x8, x19, w7, uxtw #2            // fb_ptr
    add x9, x20, w7, uxtw #2            // z_ptr

.Ltt_upper_px:
    ldr s19, [x9]
    fcmp s18, s19
    b.le 4f
    str s18, [x9]
    ubfx w14, w11, #16, #6
    ubfx w15, w12, #16, #6
    orr w14, w14, w15, lsl #6
    ldr w14, [x23, w14, uxtw #2]
    and w15, w14, w24
    mul w15, w15, w22
    lsr w15, w15, #8
    and w15, w15, w24
    and w14, w14, w25
    mul w14, w14, w22
    lsr w14, w14, #8
    and w14, w14, w25
    orr w14, w14, w15
    orr w14, w14, w26
    str w14, [x8]
4:
    add x9, x9, #4
    add x8, x8, #4
    fadd s18, s18, s8
    add w11, w11, w21
    add w12, w12, w27
    subs w6, w6, #1
    b.ne .Ltt_upper_px

.Ltt_upper_next:
    add w2, w2, #1
    cmp w2, w3
    b.le .Ltt_upper_y

    // --- Lower half: v1..v2 ---
.Ltt_lower_prep:
    fsub s16, s26, s24
    adrp x2, k_min_area@PAGE
    add x2, x2, k_min_area@PAGEOFF
    ldr s17, [x2]
    fcmp s16, s17
    b.le .Ltt_done

    fsub s29, s25, s15
    fdiv s29, s29, s16                  // slope12

    fsub s16, s24, s27
    adrp x2, k_y_min_clamp@PAGE
    add x2, x2, k_y_min_clamp@PAGEOFF
    ldp s18, s19, [x2]
    fmax s16, s16, s18
    fmin s16, s16, s19
    fcvtps w2, s16
    cmp w2, #0
    csel w2, wzr, w2, lt

    fsub s16, s26, s27
    fmax s16, s16, s18
    fmin s16, s16, s19
    fcvtps w3, s16
    sub w3, w3, #1
    mov w4, #SCREEN_H - 1
    cmp w3, w4
    csel w3, w4, w3, gt
    cmp w2, w3
    b.gt .Ltt_done

.Ltt_lower_y:
    scvtf s16, w2
    fadd s16, s16, s27
    fsub s18, s16, s14
    fmadd s19, s18, s28, s13
    fsub s18, s16, s24
    fmadd s20, s18, s29, s15
    fmin s21, s19, s20
    fmax s22, s19, s20

    adrp x4, k_x_min_clamp@PAGE
    add x4, x4, k_x_min_clamp@PAGEOFF
    ldp s18, s19, [x4]
    fsub s21, s21, s27
    fmax s21, s21, s18
    fmin s21, s21, s19
    fcvtps w4, s21
    cmp w4, #0
    csel w4, wzr, w4, lt

    fsub s22, s22, s27
    fmax s22, s22, s18
    fmin s22, s22, s19
    fcvtps w5, s22
    sub w5, w5, #1
    mov w6, #SCREEN_W - 1
    cmp w5, w6
    csel w5, w6, w5, gt

    subs w6, w5, w4
    b.lt .Ltt_lower_next
    add w6, w6, #1

    fsub s16, s16, s11
    scvtf s19, w4
    fadd s19, s19, s27
    fsub s19, s19, s10

    fmadd s18, s16, s9, s12
    fmadd s18, s19, s8, s18

    ldr s20, [sp, #160]
    ldr s21, [sp, #172]
    ldr s22, [sp, #168]
    fmadd s20, s16, s21, s20
    fmadd s20, s19, s22, s20
    fcvtzs w11, s20, #16

    ldr s20, [sp, #164]
    ldr s21, [sp, #180]
    ldr s22, [sp, #176]
    fmadd s20, s16, s21, s20
    fmadd s20, s19, s22, s20
    fcvtzs w12, s20, #16

    lsl w7, w2, #10
    add w7, w7, w4
    add x8, x19, w7, uxtw #2
    add x9, x20, w7, uxtw #2

.Ltt_lower_px:
    ldr s19, [x9]
    fcmp s18, s19
    b.le 5f
    str s18, [x9]
    ubfx w14, w11, #16, #6
    ubfx w15, w12, #16, #6
    orr w14, w14, w15, lsl #6
    ldr w14, [x23, w14, uxtw #2]
    and w15, w14, w24
    mul w15, w15, w22
    lsr w15, w15, #8
    and w15, w15, w24
    and w14, w14, w25
    mul w14, w14, w22
    lsr w14, w14, #8
    and w14, w14, w25
    orr w14, w14, w15
    orr w14, w14, w26
    str w14, [x8]
5:
    add x9, x9, #4
    add x8, x8, #4
    fadd s18, s18, s8
    add w11, w11, w21
    add w12, w12, w27
    subs w6, w6, #1
    b.ne .Ltt_lower_px

.Ltt_lower_next:
    add w2, w2, #1
    cmp w2, w3
    b.le .Ltt_lower_y

.Ltt_done:
    ldp d14, d15, [sp, #144]
    ldp d12, d13, [sp, #128]
    ldp d10, d11, [sp, #112]
    ldp d8, d9, [sp, #96]
    ldp x27, x28, [sp, #80]
    ldp x25, x26, [sp, #64]
    ldp x23, x24, [sp, #48]
    ldp x21, x22, [sp, #32]
    ldp x19, x20, [sp, #16]
    ldp x29, x30, [sp, #0]
    add sp, sp, #192
    ret

// ---------------------------------------------------------------------------
// void _render_draw_mesh(void *arena [x0], MeshHeader *mesh [x1], float *xform48 [x2], uint32_t override_col [w3])
// Transforms & projects all vertices once into OFF_SCRATCH, draws UV-textured & flat triangles
// ---------------------------------------------------------------------------
.global _render_draw_mesh
_render_draw_mesh:
    sub sp, sp, #192
    stp x29, x30, [sp, #0]
    mov x29, sp
    stp x19, x20, [sp, #16]
    stp x21, x22, [sp, #32]
    stp x23, x24, [sp, #48]
    stp x25, x26, [sp, #64]
    stp x27, x28, [sp, #80]
    stp d8, d9, [sp, #96]
    // [sp, #112..#183] = TriTex (72B) / TriScreen (40B)

    mov x19, x0
    mov x20, x1
    mov x21, x2
    mov w22, w3
    ADD_PAGE x23, x19, OFF_SCRATCH

    // 1) Transform & project vertices once
    ldr w24, [x20, #0]                   // num_verts
    cmp w24, #1536
    mov w4, #1536
    csel w24, w4, w24, gt
    ldr x25, [x20, #8]                   // verts_ptr
    mov w26, #0

.Ldm_vert_loop:
    cmp w26, w24
    b.ge .Ldm_tri_prep

    lsl w4, w26, #4
    add x5, x25, w4, uxtw                // &verts[v]
    ldr s0, [x5, #0]                     // lx
    ldr s1, [x5, #4]                     // ly
    ldr s2, [x5, #8]                     // lz

    ldp s3, s4, [x21, #0]                // Ox, Oy
    ldr s5, [x21, #8]                    // Oz
    ldp s6, s7, [x21, #12]               // Rx, Ry
    ldr s16, [x21, #20]                  // Rz
    ldp s17, s18, [x21, #24]             // Ux, Uy
    ldr s19, [x21, #32]                  // Uz
    ldp s20, s21, [x21, #36]             // Fx, Fy
    ldr s22, [x21, #44]                  // Fz

    fmadd s23, s0, s6, s3
    fmadd s23, s1, s17, s23
    fmadd s23, s2, s20, s23              // wx

    fmadd s24, s0, s7, s4
    fmadd s24, s1, s18, s24
    fmadd s24, s2, s21, s24              // wy

    fmadd s25, s0, s16, s5
    fmadd s25, s1, s19, s25
    fmadd s25, s2, s22, s25              // wz

    lsl w4, w26, #5
    add x6, x23, w4, uxtw                // &SCRATCH[v] (32B)
    str s23, [x6, #0]
    str s24, [x6, #4]
    str s25, [x6, #8]

    fmov s0, s23
    fmov s1, s24
    fmov s2, s25
    mov x0, x19
    bl _math_project_point

    lsl w4, w26, #5
    add x6, x23, w4, uxtw
    str s0, [x6, #16]                    // sx
    str s1, [x6, #20]                    // sy
    str s2, [x6, #24]                    // iz
    str w0, [x6, #28]                    // valid

    add w26, w26, #1
    b .Ldm_vert_loop

    // 2) Render triangles
.Ldm_tri_prep:
    ldr w24, [x20, #4]                   // num_tris
    ldr x25, [x20, #16]                  // tris_ptr
    mov w26, #0

.Ldm_tri_loop:
    cmp w26, w24
    b.ge .Ldm_done

    mov w4, #40
    mul w4, w26, w4
    add x27, x25, w4, uxtw               // &tris[t]

    ldrh w4, [x27, #0]                   // i0
    ldrh w5, [x27, #2]                   // i1
    ldrh w6, [x27, #4]                   // i2
    ldrh w28, [x27, #6]                  // tex_id

    lsl w4, w4, #5
    add x4, x23, w4, uxtw                // v0_buf
    ldr w7, [x4, #28]
    cbz w7, .Ldm_next_tri
    lsl w5, w5, #5
    add x5, x23, w5, uxtw                // v1_buf
    ldr w7, [x5, #28]
    cbz w7, .Ldm_next_tri
    lsl w6, w6, #5
    add x6, x23, w6, uxtw                // v2_buf
    ldr w7, [x6, #28]
    cbz w7, .Ldm_next_tri

    // Compute world normal N = normalize((W1-W0) x (W2-W0))
    ldr s0, [x4, #0]
    ldr s1, [x4, #4]
    ldr s2, [x4, #8]
    ldr s3, [x5, #0]
    ldr s4, [x5, #4]
    ldr s5, [x5, #8]
    ldr s6, [x6, #0]
    ldr s7, [x6, #4]
    ldr s16, [x6, #8]

    fsub s17, s3, s0
    fsub s18, s4, s1
    fsub s19, s5, s2
    fsub s20, s6, s0
    fsub s21, s7, s1
    fsub s22, s16, s2

    fmul s23, s18, s22
    fmsub s23, s19, s21, s23             // Nx
    fmul s24, s19, s20
    fmsub s24, s17, s22, s24             // Ny
    fmul s25, s17, s21
    fmsub s25, s18, s20, s25             // Nz

    fmul s26, s23, s23
    fmadd s26, s24, s24, s26
    fmadd s26, s25, s25, s26
    adrp x7, k_eps_n@PAGE
    add x7, x7, k_eps_n@PAGEOFF
    ldr s27, [x7]
    fadd s26, s26, s27
    fsqrt s26, s26
    fdiv s23, s23, s26
    fdiv s24, s24, s26
    fdiv s25, s25, s26

    add x7, x19, #OFF_ENGINE
    ldr s27, [x7, #ENG_SUN_X]
    ldr s28, [x7, #ENG_SUN_Y]
    ldr s29, [x7, #ENG_SUN_Z]
    fmul s0, s23, s27
    fmadd s0, s24, s28, s0
    fmadd s0, s25, s29, s0               // s0 = ndotl

    // Blinn-Phong specular: V = normalize(cam_pos - W0), H = normalize(V + sun), spec = ndoth^16
    fmov s31, wzr
    fcmp s0, s31
    b.le .Ldm_no_spec
    ldr s16, [x7, #ENG_CAM_PX]
    ldr s17, [x7, #ENG_CAM_PY]
    ldr s18, [x7, #ENG_CAM_PZ]
    ldr s1, [x4, #0]
    ldr s2, [x4, #4]
    ldr s3, [x4, #8]
    fsub s16, s16, s1
    fsub s17, s17, s2
    fsub s18, s18, s3
    fmul s19, s16, s16
    fmadd s19, s17, s17, s19
    fmadd s19, s18, s18, s19
    adrp x8, k_eps_n@PAGE
    add x8, x8, k_eps_n@PAGEOFF
    ldr s20, [x8]
    fadd s19, s19, s20
    fsqrt s19, s19
    fdiv s16, s16, s19
    fdiv s17, s17, s19
    fdiv s18, s18, s19

    fadd s16, s16, s27
    fadd s17, s17, s28
    fadd s18, s18, s29
    fmul s19, s16, s16
    fmadd s19, s17, s17, s19
    fmadd s19, s18, s18, s19
    fadd s19, s19, s20
    fsqrt s19, s19
    fdiv s16, s16, s19
    fdiv s17, s17, s19
    fdiv s18, s18, s19

    fmul s31, s23, s16
    fmadd s31, s24, s17, s31
    fmadd s31, s25, s18, s31
    fmov s19, wzr
    fmax s31, s31, s19
    fmul s31, s31, s31
    fmul s31, s31, s31
    fmul s31, s31, s31
    fmul s31, s31, s31
.Ldm_no_spec:

    movz w7, #0xFFFF
    cmp w28, w7
    b.eq .Ldm_flat

    // Textured triangle: shade_256 = clamp((0.36 + 0.58*max(0, ndotl) + 0.22*spec) * 256, 42, 256)
    adrp x7, k_tex_pbr@PAGE
    add x7, x7, k_tex_pbr@PAGEOFF
    ldr s1, [x7, #0]
    ldr s2, [x7, #4]
    ldr s3, [x7, #8]
    ldr s6, [x7, #12]
    fmov s4, wzr
    fmax s0, s0, s4
    fmov s5, #1.0
    fmin s0, s0, s5
    fmadd s0, s0, s2, s1
    fmadd s0, s31, s6, s0
    fmul s0, s0, s3
    fcvtns w7, s0
    cmp w7, #42
    mov w8, #42
    csel w7, w8, w7, lt
    cmp w7, #256
    mov w8, #256
    csel w7, w8, w7, gt

    // Populate TriTex at [sp, #112]
    ldr s0, [x4, #16]
    ldr s1, [x4, #20]
    ldr s2, [x4, #24]
    str s0, [sp, #112 + 0x00]
    str s1, [sp, #112 + 0x04]
    str s2, [sp, #112 + 0x08]
    ldr s0, [x27, #12]
    ldr s1, [x27, #16]
    str s0, [sp, #112 + 0x0C]
    str s1, [sp, #112 + 0x10]

    ldr s0, [x5, #16]
    ldr s1, [x5, #20]
    ldr s2, [x5, #24]
    str s0, [sp, #112 + 0x14]
    str s1, [sp, #112 + 0x18]
    str s2, [sp, #112 + 0x1C]
    ldr s0, [x27, #20]
    ldr s1, [x27, #24]
    str s0, [sp, #112 + 0x20]
    str s1, [sp, #112 + 0x24]

    ldr s0, [x6, #16]
    ldr s1, [x6, #20]
    ldr s2, [x6, #24]
    str s0, [sp, #112 + 0x28]
    str s1, [sp, #112 + 0x2C]
    str s2, [sp, #112 + 0x30]
    ldr s0, [x27, #28]
    ldr s1, [x27, #32]
    str s0, [sp, #112 + 0x34]
    str s1, [sp, #112 + 0x38]

    str w7, [sp, #112 + 0x3C]
    adrp x8, _tex_table@PAGE
    add x8, x8, _tex_table@PAGEOFF
    ldr x8, [x8, w28, uxtw #3]
    str x8, [sp, #112 + 0x40]

    mov x0, x19
    add x1, sp, #112
    bl _render_draw_tri_tex
    b .Ldm_next_tri

.Ldm_flat:
    ldr w0, [x27, #8]                    // tri.color
    ldr w7, [x27, #36]                   // flags
    tst w7, #2
    b.eq 1f
    cbz w22, 1f
    mov w0, w22                          // override_col
1:
    // Save x4, x5, x6 across _render_shade_color? Leaf _render_shade_color only touches w0..w6, x1!
    // Wait: it DOES clobber x4, x5, x6 (w4, w5, w6)! Populate TriScreen BEFORE calling _render_shade_color!
    ldr s1, [x4, #16]
    ldr s2, [x4, #20]
    ldr s3, [x4, #24]
    str s1, [sp, #112 + 0]
    str s2, [sp, #112 + 4]
    str s3, [sp, #112 + 8]

    ldr s1, [x5, #16]
    ldr s2, [x5, #20]
    ldr s3, [x5, #24]
    str s1, [sp, #112 + 12]
    str s2, [sp, #112 + 16]
    str s3, [sp, #112 + 20]

    ldr s1, [x6, #16]
    ldr s2, [x6, #20]
    ldr s3, [x6, #24]
    str s1, [sp, #112 + 24]
    str s2, [sp, #112 + 28]
    str s3, [sp, #112 + 32]

    fmov s1, s24
    fmov s2, s31
    bl _render_shade_color_pbr
    str w0, [sp, #112 + 36]

    mov x0, x19
    add x1, sp, #112
    bl _render_draw_tri_screen

.Ldm_next_tri:
    add w26, w26, #1
    b .Ldm_tri_loop

.Ldm_done:
    ldp d8, d9, [sp, #96]
    ldp x27, x28, [sp, #80]
    ldp x25, x26, [sp, #64]
    ldp x23, x24, [sp, #48]
    ldp x21, x22, [sp, #32]
    ldp x19, x20, [sp, #16]
    ldp x29, x30, [sp, #0]
    add sp, sp, #192
    ret

// ---------------------------------------------------------------------------
// void _render_draw_tri_world(void *arena [x0], float *verts36 [x1], uint32_t color [w2])
// verts36: Ax,Ay,Az, Bx,By,Bz, Cx,Cy,Cz
// ---------------------------------------------------------------------------
.global _render_draw_tri_world
_render_draw_tri_world:
    sub sp, sp, #80
    stp x29, x30, [sp, #0]
    mov x29, sp
    stp x19, x20, [sp, #16]
    // [sp, #32 .. #71] holds TriScreen (40 bytes)
    mov x19, x0
    mov x20, x1
    mov w9, w2

    // Load A, B, C and compute face normal N = (B - A) x (C - A)
    ldr s0, [x20, #0]
    ldr s1, [x20, #4]
    ldr s2, [x20, #8]
    ldr s3, [x20, #12]
    ldr s4, [x20, #16]
    ldr s5, [x20, #20]
    ldr s6, [x20, #24]
    ldr s7, [x20, #28]
    ldr s16, [x20, #32]

    fsub s17, s3, s0
    fsub s18, s4, s1
    fsub s19, s5, s2   // AB
    fsub s20, s6, s0
    fsub s21, s7, s1
    fsub s22, s16, s2  // AC

    fmul s23, s18, s22
    fmsub s23, s19, s21, s23            // Nx
    fmul s24, s19, s20
    fmsub s24, s17, s22, s24            // Ny
    fmul s25, s17, s21
    fmsub s25, s18, s20, s25            // Nz

    fmul s26, s23, s23
    fmadd s26, s24, s24, s26
    fmadd s26, s25, s25, s26
    adrp x2, k_eps_n@PAGE
    add x2, x2, k_eps_n@PAGEOFF
    ldr s27, [x2]
    fadd s26, s26, s27
    fsqrt s26, s26
    fdiv s23, s23, s26
    fdiv s24, s24, s26
    fdiv s25, s25, s26

    add x2, x19, #OFF_ENGINE
    ldr s27, [x2, #ENG_SUN_X]
    ldr s28, [x2, #ENG_SUN_Y]
    ldr s29, [x2, #ENG_SUN_Z]
    fmul s0, s23, s27
    fmadd s0, s24, s28, s0
    fmadd s0, s25, s29, s0              // ndotl

    // Blinn-Phong specular for _render_draw_tri_world
    fmov s31, wzr
    fcmp s0, s31
    b.le 2f
    ldr s16, [x2, #ENG_CAM_PX]
    ldr s17, [x2, #ENG_CAM_PY]
    ldr s18, [x2, #ENG_CAM_PZ]
    ldr s1, [x20, #0]
    ldr s2, [x20, #4]
    ldr s3, [x20, #8]
    fsub s16, s16, s1
    fsub s17, s17, s2
    fsub s18, s18, s3
    fmul s19, s16, s16
    fmadd s19, s17, s17, s19
    fmadd s19, s18, s18, s19
    adrp x3, k_eps_n@PAGE
    add x3, x3, k_eps_n@PAGEOFF
    ldr s20, [x3]
    fadd s19, s19, s20
    fsqrt s19, s19
    fdiv s16, s16, s19
    fdiv s17, s17, s19
    fdiv s18, s18, s19

    fadd s16, s16, s27
    fadd s17, s17, s28
    fadd s18, s18, s29
    fmul s19, s16, s16
    fmadd s19, s17, s17, s19
    fmadd s19, s18, s18, s19
    fadd s19, s19, s20
    fsqrt s19, s19
    fdiv s16, s16, s19
    fdiv s17, s17, s19
    fdiv s18, s18, s19

    fmul s31, s23, s16
    fmadd s31, s24, s17, s31
    fmadd s31, s25, s18, s31
    fmov s19, wzr
    fmax s31, s31, s19
    fmul s31, s31, s31
    fmul s31, s31, s31
    fmul s31, s31, s31
    fmul s31, s31, s31
2:
    mov w0, w9
    fmov s1, s24
    fmov s2, s31
    bl _render_shade_color_pbr
    str w0, [sp, #32 + 36]              // TriScreen.color

    // Project A
    mov x0, x19
    ldr s0, [x20, #0]
    ldr s1, [x20, #4]
    ldr s2, [x20, #8]
    bl _math_project_point
    cbz w0, .Ltriw_done
    str s0, [sp, #32 + 0]
    str s1, [sp, #32 + 4]
    str s2, [sp, #32 + 8]

    // Project B
    mov x0, x19
    ldr s0, [x20, #12]
    ldr s1, [x20, #16]
    ldr s2, [x20, #20]
    bl _math_project_point
    cbz w0, .Ltriw_done
    str s0, [sp, #32 + 12]
    str s1, [sp, #32 + 16]
    str s2, [sp, #32 + 20]

    // Project C
    mov x0, x19
    ldr s0, [x20, #24]
    ldr s1, [x20, #28]
    ldr s2, [x20, #32]
    bl _math_project_point
    cbz w0, .Ltriw_done
    str s0, [sp, #32 + 24]
    str s1, [sp, #32 + 28]
    str s2, [sp, #32 + 32]

    mov x0, x19
    add x1, sp, #32
    bl _render_draw_tri_screen

.Ltriw_done:
    ldp x19, x20, [sp, #16]
    ldp x29, x30, [sp, #0]
    add sp, sp, #80
    ret

// ---------------------------------------------------------------------------
// void _render_draw_line_3d(void *arena [x0], float *pts24 [x1], uint32_t col [w2])
// ---------------------------------------------------------------------------
.global _render_draw_line_3d
_render_draw_line_3d:
    stp x29, x30, [sp, #-64]!
    mov x29, sp
    stp x19, x20, [sp, #16]
    stp x21, x22, [sp, #32]
    stp d8, d9, [sp, #48]

    mov x19, x0
    mov x20, x1
    mov w21, w2

    ldr s0, [x20, #0]
    ldr s1, [x20, #4]
    ldr s2, [x20, #8]
    bl _math_project_point
    cbz w0, .Lline_done
    fmov s8, s0
    fmov s9, s1
    fmov s16, s2

    mov x0, x19
    ldr s0, [x20, #12]
    ldr s1, [x20, #16]
    ldr s2, [x20, #20]
    bl _math_project_point
    cbz w0, .Lline_done
    // P0=(s8, s9, s16), P1=(s0, s1, s2)
    fsub s3, s0, s8                     // dx
    fsub s4, s1, s9                     // dy
    fsub s5, s2, s16                    // diz
    fabs s6, s3
    fabs s7, s4
    fmax s6, s6, s7                     // steps_f

    fmov s7, #1.0
    fmax s6, s6, s7
    adrp x2, k_max_steps@PAGE
    add x2, x2, k_max_steps@PAGEOFF
    ldr s17, [x2]                       // 1024.0
    fcmp s6, s17
    b.gt .Lline_done
    ldr s18, [x2, #4]                   // 0.0004 bias

    fcvtns w22, s6                      // steps
    scvtf s6, w22
    fdiv s3, s3, s6                     // step_x
    fdiv s4, s4, s6                     // step_y
    fdiv s5, s5, s6                     // step_iz

    ADD_PAGE x10, x19, OFF_FB
    ADD_PAGE x11, x19, OFF_ZBUF
    mov w0, #0
.Lline_loop:
    fcvtns w1, s8                       // px
    fcvtns w2, s9                       // py
    cmp w1, #0
    b.lt .Lline_next
    cmp w1, #SCREEN_W
    b.ge .Lline_next
    cmp w2, #0
    b.lt .Lline_next
    cmp w2, #SCREEN_H
    b.ge .Lline_next

    lsl w3, w2, #10
    add w3, w3, w1
    ldr s19, [x11, w3, uxtw #2]
    fadd s20, s16, s18                  // iz + bias
    fcmp s20, s19
    b.le .Lline_next
    str s20, [x11, w3, uxtw #2]
    str w21, [x10, w3, uxtw #2]

.Lline_next:
    fadd s8, s8, s3
    fadd s9, s9, s4
    fadd s16, s16, s5
    add w0, w0, #1
    cmp w0, w22
    b.le .Lline_loop

.Lline_done:
    ldp d8, d9, [sp, #48]
    ldp x21, x22, [sp, #32]
    ldp x19, x20, [sp, #16]
    ldp x29, x30, [sp], #64
    ret

// ---------------------------------------------------------------------------
// void _render_terrain(void *arena [x0])
// Pre-projects 49x49 grid into OFF_TERRAIN_PROJ, renders 48x48 flat-shaded quads
// ---------------------------------------------------------------------------
.global _render_terrain
_render_terrain:
    sub sp, sp, #176
    stp x29, x30, [sp, #0]
    mov x29, sp
    stp x19, x20, [sp, #16]
    stp x21, x22, [sp, #32]
    stp x23, x24, [sp, #48]
    stp d8, d9, [sp, #64]
    // [sp, #80..#151] = TriTex (72B), [sp, #152] = shade2 (u32), [sp, #160] = tex_ptr (u64)

    mov x19, x0
    ADD_PAGE x20, x19, OFF_TERRAIN_H
    ADD_PAGE x21, x19, OFF_TERRAIN_PROJ

    // 1) Pre-project all 49x49 vertices
    mov w22, #0                         // iz = 0..48
.Lproj_z_loop:
    mov w23, #0                         // ix = 0..48
.Lproj_x_loop:
    lsl w2, w22, #6
    add w2, w2, w23
    ldr s1, [x20, w2, uxtw #2]
    scvtf s0, w23
    scvtf s2, w22
    mov x0, x19
    bl _math_project_point

    lsl w2, w22, #6
    add w2, w2, w23
    add x3, x21, w2, uxtw #4
    str s0, [x3, #0]
    str s1, [x3, #4]
    str s2, [x3, #8]
    str w0, [x3, #12]

    add w23, w23, #1
    cmp w23, #TERRAIN_N
    b.lt .Lproj_x_loop
    add w22, w22, #1
    cmp w22, #TERRAIN_N
    b.lt .Lproj_z_loop

    // 2) Render 48x48 textured quads
    ADD_PAGE x24, x19, OFF_TERRAIN_T
    mov w22, #0
.Lquad_z_loop:
    mov w23, #0
.Lquad_x_loop:
    lsl w2, w22, #6
    add w2, w2, w23

    add x3, x21, w2, uxtw #4            // p00
    add x4, x3, #16                     // p10
    add x5, x3, #1024                   // p01
    add x6, x5, #16                     // p11

    ldr w7, [x3, #12]
    cbz w7, .Lquad_next
    ldr w7, [x4, #12]
    cbz w7, .Lquad_next
    ldr w7, [x5, #12]
    cbz w7, .Lquad_next
    ldr w7, [x6, #12]
    cbz w7, .Lquad_next

    add x7, x20, w2, uxtw #2
    ldp s0, s1, [x7]                    // h00, h10
    add x7, x7, #256
    ldp s2, s3, [x7]                    // h01, h11

    // Pick texture ID (w10) and UV scale (s21) + wave offset (s22, s23)
    fmov s22, wzr                       // u_off = 0
    fmov s23, wzr                       // v_off = 0
    adrp x9, k_uv_macro@PAGE
    add x9, x9, k_uv_macro@PAGEOFF
    ldr s21, [x9, #0]                   // 32.0

    ldrb w8, [x24, w2, uxtw]
    cmp w8, #TILE_PATH
    b.eq .Ltex_path
    cmp w8, #TILE_WATER
    b.eq .Ltex_water
    cmp w8, #TILE_QUEUE
    b.eq .Ltex_queue
    cmp w8, #TILE_STATION
    b.eq .Ltex_station

    // Grass / Rock / Snow based on avg_h
    fadd s4, s0, s1
    fadd s4, s4, s2
    fadd s4, s4, s3
    adrp x9, k_rock_h@PAGE
    add x9, x9, k_rock_h@PAGEOFF
    ldp s5, s6, [x9]                    // 5.2, 7.4
    ldr s7, [x9, #8]                    // 0.25
    fmul s4, s4, s7
    fcmp s4, s6
    b.gt .Ltex_snow
    fcmp s4, s5
    b.gt .Ltex_rock
    mov w10, #0                         // grass
    b .Ltex_ready
.Ltex_rock:
    mov w10, #4                         // rock
    b .Ltex_ready
.Ltex_snow:
    mov w10, #5                         // snow
    b .Ltex_ready
.Ltex_path:
    mov w10, #1
    ldr s21, [x9, #4]                   // 64.0
    b .Ltex_ready
.Ltex_water:
    mov w10, #2
    add x11, x19, #OFF_ENGINE
    ldr w12, [x11, #ENG_TICKS]
    and w12, w12, #255
    scvtf s22, w12
    ldr s23, [x9, #8]                   // 0.25 wave_spd
    fmul s22, s22, s23                  // u_off = ticks * 0.25
    ldr s23, [x9, #12]                  // 0.5
    fmul s23, s22, s23                  // v_off = u_off * 0.5
    b .Ltex_ready
.Ltex_queue:
    mov w10, #3
    ldr s21, [x9, #4]                   // 64.0
    b .Ltex_ready
.Ltex_station:
    mov w10, #7                         // wood deck
    ldr s21, [x9, #4]                   // 64.0

.Ltex_ready:
    // Lookup tex_ptr
    adrp x9, _tex_table@PAGE
    add x9, x9, _tex_table@PAGEOFF
    ldr x9, [x9, w10, uxtw #3]
    str x9, [sp, #160]

    // Sun vector -> ndotl1 (s8) & ndotl2 (s9)
    add x9, x19, #OFF_ENGINE
    ldr s16, [x9, #ENG_SUN_X]
    ldr s17, [x9, #ENG_SUN_Y]
    ldr s18, [x9, #ENG_SUN_Z]
    fmov s19, #1.0

    fsub s4, s0, s1
    fsub s5, s0, s2
    fmul s6, s4, s4
    fmadd s6, s5, s5, s6
    fadd s6, s6, s19
    fsqrt s6, s6
    fdiv s4, s4, s6
    fdiv s7, s19, s6
    fdiv s5, s5, s6
    fmul s20, s4, s16
    fmadd s20, s7, s17, s20
    fmadd s8, s5, s18, s20              // ndotl1

    fsub s4, s2, s3
    fsub s5, s1, s3
    fmul s6, s4, s4
    fmadd s6, s5, s5, s6
    fadd s6, s6, s19
    fsqrt s6, s6
    fdiv s4, s4, s6
    fdiv s7, s19, s6
    fdiv s5, s5, s6
    fmul s20, s4, s16
    fmadd s20, s7, s17, s20
    fmadd s9, s5, s18, s20              // ndotl2

    // Convert ndotl1, ndotl2 to shade_256
    adrp x9, k_tex_ambient@PAGE
    add x9, x9, k_tex_ambient@PAGEOFF
    ldr s4, [x9, #0]                    // 0.40
    ldr s5, [x9, #4]                    // 0.60
    ldr s6, [x9, #8]                    // 256.0
    fmov s7, wzr

    fmax s9, s9, s7
    fmin s9, s9, s19
    fmadd s9, s9, s5, s4
    fmul s9, s9, s6
    fcvtns w11, s9
    cmp w11, #40
    mov w12, #40
    csel w11, w12, w11, lt
    cmp w11, #256
    mov w12, #256
    csel w11, w12, w11, gt
    str w11, [sp, #152]                 // shade2

    fmax s8, s8, s7
    fmin s8, s8, s19
    fmadd s8, s8, s5, s4
    fmul s8, s8, s6
    fcvtns w11, s8
    cmp w11, #40
    csel w11, w12, w11, lt
    cmp w11, #256
    mov w12, #256
    csel w11, w12, w11, gt
    str w11, [sp, #80 + 0x3C]           // Tri1.shade_256

    // Compute UV coordinates u_l, u_r, v_t, v_b in s4..s7 (safe across no-call block; save on stack for Tri2!)
    scvtf s4, w23
    fmadd s4, s4, s21, s22              // u_l = ix*scale + u_off
    fadd s5, s4, s21                    // u_r = u_l + scale
    scvtf s6, w22
    fmadd s6, s6, s21, s23              // v_t = iz*scale + v_off
    fadd s7, s6, s21                    // v_b = v_t + scale
    str s4, [sp, #168]                  // save u_l
    fmov s8, s5                         // u_r
    fmov s9, s6                         // v_t
    str s7, [sp, #156]                  // v_b

    // Tri1: (p00, p01, p10)
    ldr q0, [x3]
    str d0, [sp, #80 + 0x00]
    ext v1.16b, v0.16b, v0.16b, #8
    str s1, [sp, #80 + 0x08]
    str s4, [sp, #80 + 0x0C]            // u_l
    str s9, [sp, #80 + 0x10]            // v_t

    ldr q0, [x5]
    str d0, [sp, #80 + 0x14]
    ext v1.16b, v0.16b, v0.16b, #8
    str s1, [sp, #80 + 0x1C]
    str s4, [sp, #80 + 0x20]            // u_l
    str s7, [sp, #80 + 0x24]            // v_b

    ldr q0, [x4]
    str d0, [sp, #80 + 0x28]
    ext v1.16b, v0.16b, v0.16b, #8
    str s1, [sp, #80 + 0x30]
    str s8, [sp, #80 + 0x34]            // u_r
    str s9, [sp, #80 + 0x38]            // v_t

    ldr x9, [sp, #160]
    str x9, [sp, #80 + 0x40]

    mov x0, x19
    add x1, sp, #80
    bl _render_draw_tri_tex

    // Tri2: (p10, p01, p11)
    lsl w2, w22, #6
    add w2, w2, w23
    add x3, x21, w2, uxtw #4
    add x4, x3, #16                     // p10
    add x5, x3, #1024                   // p01
    add x6, x5, #16                     // p11

    ldr s4, [sp, #168]                  // u_l
    ldr s7, [sp, #156]                  // v_b

    ldr q0, [x4]
    str d0, [sp, #80 + 0x00]
    ext v1.16b, v0.16b, v0.16b, #8
    str s1, [sp, #80 + 0x08]
    str s8, [sp, #80 + 0x0C]            // u_r
    str s9, [sp, #80 + 0x10]            // v_t

    ldr q0, [x5]
    str d0, [sp, #80 + 0x14]
    ext v1.16b, v0.16b, v0.16b, #8
    str s1, [sp, #80 + 0x1C]
    str s4, [sp, #80 + 0x20]            // u_l
    str s7, [sp, #80 + 0x24]            // v_b

    ldr q0, [x6]
    str d0, [sp, #80 + 0x28]
    ext v1.16b, v0.16b, v0.16b, #8
    str s1, [sp, #80 + 0x30]
    str s8, [sp, #80 + 0x34]            // u_r
    str s7, [sp, #80 + 0x38]            // v_b

    ldr w0, [sp, #152]
    str w0, [sp, #80 + 0x3C]
    ldr x9, [sp, #160]
    str x9, [sp, #80 + 0x40]

    mov x0, x19
    add x1, sp, #80
    bl _render_draw_tri_tex

.Lquad_next:
    add w23, w23, #1
    cmp w23, #TERRAIN_QUADS
    b.lt .Lquad_x_loop
    add w22, w22, #1
    cmp w22, #TERRAIN_QUADS
    b.lt .Lquad_z_loop

    ldp d8, d9, [sp, #64]
    ldp x23, x24, [sp, #48]
    ldp x21, x22, [sp, #32]
    ldp x19, x20, [sp, #16]
    ldp x29, x30, [sp, #0]
    add sp, sp, #176
    ret

// ---------------------------------------------------------------------------
// void _render_draw_box(void *arena [x0], BoxParams *box [x1], uint32_t col [w2])
// BoxParams (48B): C(12B), R(12B), U(12B), F(12B)
// Computes 8 corners and emits 12 outward-wound triangles via _render_draw_tri_world
// ---------------------------------------------------------------------------
.global _render_draw_box
_render_draw_box:
    sub sp, sp, #224
    stp x29, x30, [sp, #0]
    mov x29, sp
    stp x19, x20, [sp, #16]
    stp x21, x22, [sp, #32]
    // [sp, #48..#175] = 8 corners x 16B (128B)
    // [sp, #176..#211] = verts36 (36B)

    mov x19, x0
    mov w20, w2

    // Load C, R, U, F
    ldr s0, [x1, #0]
    ldr s1, [x1, #4]
    ldr s2, [x1, #8]
    ldr s3, [x1, #12]
    ldr s4, [x1, #16]
    ldr s5, [x1, #20]
    ldr s6, [x1, #24]
    ldr s7, [x1, #28]
    ldr s16, [x1, #32]
    ldr s17, [x1, #36]
    ldr s18, [x1, #40]
    ldr s19, [x1, #44]

    // Generate 8 corners: k = (bit0: +R/-R) | (bit1: +U/-U) | (bit2: +F/-F)
    mov w3, #0
    add x4, sp, #48
.Lbox_corners:
    fmov s20, s0
    fmov s21, s1
    fmov s22, s2

    tst w3, #1
    b.eq 1f
    fadd s20, s20, s3
    fadd s21, s21, s4
    fadd s22, s22, s5
    b 2f
1:
    fsub s20, s20, s3
    fsub s21, s21, s4
    fsub s22, s22, s5
2:
    tst w3, #2
    b.eq 3f
    fadd s20, s20, s6
    fadd s21, s21, s7
    fadd s22, s22, s16
    b 4f
3:
    fsub s20, s20, s6
    fsub s21, s21, s7
    fsub s22, s22, s16
4:
    tst w3, #4
    b.eq 5f
    fadd s20, s20, s17
    fadd s21, s21, s18
    fadd s22, s22, s19
    b 6f
5:
    fsub s20, s20, s17
    fsub s21, s21, s18
    fsub s22, s22, s19
6:
    lsl w5, w3, #4
    add x5, x4, w5, uxtw
    str s20, [x5, #0]
    str s21, [x5, #4]
    str s22, [x5, #8]
    add w3, w3, #1
    cmp w3, #8
    b.lt .Lbox_corners

    adrp x21, k_box_tris@PAGE
    add x21, x21, k_box_tris@PAGEOFF
    mov w22, #0                         // tri = 0..11
.Lbox_tri_loop:
    add x4, sp, #48
    mov w5, #3
    mul w5, w22, w5
    ldrb w6, [x21, w5, uxtw]            // idx A
    add w7, w5, #1
    ldrb w7, [x21, w7, uxtw]            // idx B
    add w8, w5, #2
    ldrb w8, [x21, w8, uxtw]            // idx C

    lsl w6, w6, #4
    add x6, x4, w6, uxtw
    ldr s0, [x6, #0]
    ldr s1, [x6, #4]
    ldr s2, [x6, #8]
    str s0, [sp, #176 + 0]
    str s1, [sp, #176 + 4]
    str s2, [sp, #176 + 8]

    lsl w7, w7, #4
    add x7, x4, w7, uxtw
    ldr s0, [x7, #0]
    ldr s1, [x7, #4]
    ldr s2, [x7, #8]
    str s0, [sp, #176 + 12]
    str s1, [sp, #176 + 16]
    str s2, [sp, #176 + 20]

    lsl w8, w8, #4
    add x8, x4, w8, uxtw
    ldr s0, [x8, #0]
    ldr s1, [x8, #4]
    ldr s2, [x8, #8]
    str s0, [sp, #176 + 24]
    str s1, [sp, #176 + 28]
    str s2, [sp, #176 + 32]

    mov x0, x19
    add x1, sp, #176
    mov w2, w20
    bl _render_draw_tri_world

    add w22, w22, #1
    cmp w22, #12
    b.lt .Lbox_tri_loop

    ldp x21, x22, [sp, #32]
    ldp x19, x20, [sp, #16]
    ldp x29, x30, [sp, #0]
    add sp, sp, #224
    ret

// ---------------------------------------------------------------------------
// void _render_track(void *arena [x0])
// Renders 3D coaster rails, central spine, cross-ties, support pillars, station
// ---------------------------------------------------------------------------
.global _render_track
_render_track:
    sub sp, sp, #128
    stp x29, x30, [sp, #0]
    mov x29, sp
    stp x19, x20, [sp, #16]
    stp x21, x22, [sp, #32]
    stp x23, x24, [sp, #48]
    // [sp, #64..#111] = BoxParams (48B)

    mov x19, x0
    add x1, x19, #OFF_ENGINE
    ldr w20, [x1, #ENG_NSEGS]
    cbz w20, .Ltrk_done

    ADD_PAGE x21, x19, OFF_TRACK_SEGS
    mov w22, #0                         // seg idx i

.Ltrk_seg_loop:
    add w1, w22, #1
    cmp w1, w20
    csel w1, wzr, w1, ge                // next = (i + 1) % nsegs

    lsl w2, w22, #6
    add x23, x21, w2, uxtw              // seg[i]
    lsl w3, w1, #6
    add x24, x21, w3, uxtw              // seg[next]

    // Rail color by flags
    ldr w4, [x23, #0x3C]
    LOAD_U32 w5, 0xFFE03030             // default red
    cmp w4, #1
    b.ne 1f
    LOAD_U32 w5, 0xFFE8B828             // lift gold
    b 3f
1:
    cmp w4, #2
    b.ne 2f
    LOAD_U32 w5, 0xFF38A8E0             // brake cyan
    b 3f
2:
    cmp w4, #3
    b.ne 3f
    LOAD_U32 w5, 0xFFD0D4DC             // station silver
3:
    str w5, [sp, #112]                  // save rail color

    // Load p0, p1, r0, u0
    ldr s0, [x23, #0]
    ldr s1, [x23, #4]
    ldr s2, [x23, #8]
    ldr s3, [x24, #0]
    ldr s4, [x24, #4]
    ldr s5, [x24, #8]

    adrp x2, k_rail_off@PAGE
    add x2, x2, k_rail_off@PAGEOFF
    ldr s16, [x2, #0]                   // 0.38 rail_off
    ldr s17, [x2, #4]                   // 0.06 rail_w
    ldr s18, [x2, #8]                   // 0.07 rail_h
    ldr s19, [x2, #12]                  // 0.52 seg_lap

    // mid = 0.5*(p0 + p1), hfwd = 0.52*(p1 - p0)
    fmov s20, #0.5
    fadd s21, s0, s3
    fmul s21, s21, s20                  // mid_x
    fadd s22, s1, s4
    fmul s22, s22, s20                  // mid_y
    fadd s23, s2, s5
    fmul s23, s23, s20                  // mid_z

    fsub s24, s3, s0
    fmul s24, s24, s19                  // hfwd_x
    fsub s25, s4, s1
    fmul s25, s25, s19                  // hfwd_y
    fsub s26, s5, s2
    fmul s26, s26, s19                  // hfwd_z

    ldr s0, [x23, #0x18]                // rx
    ldr s1, [x23, #0x1C]                // ry
    ldr s2, [x23, #0x20]                // rz
    ldr s3, [x23, #0x24]                // ux
    ldr s4, [x23, #0x28]                // uy
    ldr s5, [x23, #0x2C]                // uz

    // Store R*0.06, U*0.07, hfwd into BoxParams
    fmul s6, s0, s17
    fmul s7, s1, s17
    fmul s27, s2, s17
    str s6, [sp, #64 + 12]
    str s7, [sp, #64 + 16]
    str s27, [sp, #64 + 20]

    fmul s6, s3, s18
    fmul s7, s4, s18
    fmul s27, s5, s18
    str s6, [sp, #64 + 24]
    str s7, [sp, #64 + 28]
    str s27, [sp, #64 + 32]

    str s24, [sp, #64 + 36]
    str s25, [sp, #64 + 40]
    str s26, [sp, #64 + 44]

    // Left rail: center = mid - 0.38*R
    fmsub s6, s0, s16, s21
    fmsub s7, s1, s16, s22
    fmsub s27, s2, s16, s23
    str s6, [sp, #64 + 0]
    str s7, [sp, #64 + 4]
    str s27, [sp, #64 + 8]
    mov x0, x19
    add x1, sp, #64
    ldr w2, [sp, #112]
    bl _render_draw_box

    // Right rail: center = mid + 0.38*R
    ldr s0, [x23, #0x18]
    ldr s1, [x23, #0x1C]
    ldr s2, [x23, #0x20]
    ldr s3, [x24, #0]
    ldr s4, [x24, #4]
    ldr s5, [x24, #8]
    ldr s6, [x23, #0]
    ldr s7, [x23, #4]
    ldr s16, [x23, #8]
    fmov s17, #0.5
    fadd s21, s6, s3
    fmul s21, s21, s17
    fadd s22, s7, s4
    fmul s22, s22, s17
    fadd s23, s16, s5
    fmul s23, s23, s17
    adrp x2, k_rail_off@PAGE
    add x2, x2, k_rail_off@PAGEOFF
    ldr s18, [x2, #0]                   // 0.38
    fmadd s6, s0, s18, s21
    fmadd s7, s1, s18, s22
    fmadd s27, s2, s18, s23
    str s6, [sp, #64 + 0]
    str s7, [sp, #64 + 4]
    str s27, [sp, #64 + 8]
    mov x0, x19
    add x1, sp, #64
    ldr w2, [sp, #112]
    bl _render_draw_box

    // Central spine: center = mid - 0.14*U, R*0.10, U*0.06, hfwd
    ldr s0, [x23, #0]
    ldr s1, [x23, #4]
    ldr s2, [x23, #8]
    ldr s3, [x24, #0]
    ldr s4, [x24, #4]
    ldr s5, [x24, #8]
    fmov s16, #0.5
    fadd s21, s0, s3
    fmul s21, s21, s16
    fadd s22, s1, s4
    fmul s22, s22, s16
    fadd s23, s2, s5
    fmul s23, s23, s16
    adrp x2, k_rail_off@PAGE
    add x2, x2, k_rail_off@PAGEOFF
    ldr s17, [x2, #16]                  // 0.14 spine_off
    ldr s18, [x2, #20]                  // 0.10 spine_w
    ldr s19, [x2, #4]                   // 0.06
    ldr s0, [x23, #0x18]
    ldr s1, [x23, #0x1C]
    ldr s2, [x23, #0x20]
    ldr s3, [x23, #0x24]
    ldr s4, [x23, #0x28]
    ldr s5, [x23, #0x2C]
    fmsub s6, s3, s17, s21
    fmsub s7, s4, s17, s22
    fmsub s27, s5, s17, s23
    str s6, [sp, #64 + 0]
    str s7, [sp, #64 + 4]
    str s27, [sp, #64 + 8]
    fmul s6, s0, s18
    fmul s7, s1, s18
    fmul s27, s2, s18
    str s6, [sp, #64 + 12]
    str s7, [sp, #64 + 16]
    str s27, [sp, #64 + 20]
    fmul s6, s3, s19
    fmul s7, s4, s19
    fmul s27, s5, s19
    str s6, [sp, #64 + 24]
    str s7, [sp, #64 + 28]
    str s27, [sp, #64 + 32]
    mov x0, x19
    add x1, sp, #64
    LOAD_U32 w2, 0xFF444C58
    bl _render_draw_box

    // Cross-tie every 2 segments
    tbnz w22, #0, .Ltrk_chk_pillar
    adrp x2, k_rail_off@PAGE
    add x2, x2, k_rail_off@PAGEOFF
    ldr s16, [x2, #24]                  // 0.06 tie_off
    ldr s17, [x2, #28]                  // 0.44 tie_w
    ldr s18, [x2, #32]                  // 0.04 tie_h
    ldr s0, [x23, #0]
    ldr s1, [x23, #4]
    ldr s2, [x23, #8]
    ldr s3, [x23, #0x24]
    ldr s4, [x23, #0x28]
    ldr s5, [x23, #0x2C]
    fmsub s0, s3, s16, s0
    fmsub s1, s4, s16, s1
    fmsub s2, s5, s16, s2
    str s0, [sp, #64 + 0]
    str s1, [sp, #64 + 4]
    str s2, [sp, #64 + 8]
    fmul s3, s3, s18
    fmul s4, s4, s18
    fmul s5, s5, s18
    str s3, [sp, #64 + 24]
    str s4, [sp, #64 + 28]
    str s5, [sp, #64 + 32]
    ldr s0, [x23, #0x18]
    ldr s1, [x23, #0x1C]
    ldr s2, [x23, #0x20]
    fmul s0, s0, s17
    fmul s1, s1, s17
    fmul s2, s2, s17
    str s0, [sp, #64 + 12]
    str s1, [sp, #64 + 16]
    str s2, [sp, #64 + 20]
    ldr s0, [x23, #0x0C]
    ldr s1, [x23, #0x10]
    ldr s2, [x23, #0x14]
    fmul s0, s0, s16
    fmul s1, s1, s16
    fmul s2, s2, s16
    str s0, [sp, #64 + 36]
    str s1, [sp, #64 + 40]
    str s2, [sp, #64 + 44]
    mov x0, x19
    add x1, sp, #64
    LOAD_U32 w2, 0xFF6E5038
    bl _render_draw_box

.Ltrk_chk_pillar:
    // Support pillar every 8 segments
    tst w22, #7
    b.ne .Ltrk_next_seg

    ldr s0, [x23, #0]
    ldr s1, [x23, #8]
    mov x0, x19
    bl _math_terrain_height             // s0 = gy

    ldr s1, [x23, #4]
    adrp x2, k_rail_off@PAGE
    add x2, x2, k_rail_off@PAGEOFF
    ldr s2, [x2, #16]                   // 0.14
    fsub s1, s1, s2                     // top_y = p0.y - 0.14
    fsub s3, s1, s0                     // height = top_y - gy
    ldr s4, [x2, #40]                   // 0.40 min pillar height
    fcmp s3, s4
    b.le .Ltrk_next_seg

    fmov s5, #0.5
    fadd s6, s0, s1
    fmul s6, s6, s5                     // cy = 0.5*(gy + top_y)
    fmul s7, s3, s5                     // hy = 0.5*height
    ldr s16, [x2, #36]                  // 0.11 pillar_w

    ldr s0, [x23, #0]
    ldr s2, [x23, #8]
    str s0, [sp, #64 + 0]
    str s6, [sp, #64 + 4]
    str s2, [sp, #64 + 8]

    str s16, [sp, #64 + 12]
    str wzr, [sp, #64 + 16]
    str wzr, [sp, #64 + 20]

    str wzr, [sp, #64 + 24]
    str s7,  [sp, #64 + 28]
    str wzr, [sp, #64 + 32]

    str wzr, [sp, #64 + 36]
    str wzr, [sp, #64 + 40]
    str s16, [sp, #64 + 44]

    mov x0, x19
    add x1, sp, #64
    LOAD_U32 w2, 0xFF7A8494
    bl _render_draw_box

.Ltrk_next_seg:
    add w22, w22, #1
    cmp w22, w20
    b.lt .Ltrk_seg_loop

    // Draw Blender-authored station mesh
    mov x0, x19
    adrp x1, _mesh_station@PAGE
    add x1, x1, _mesh_station@PAGEOFF
    adrp x2, k_station_xform@PAGE
    add x2, x2, k_station_xform@PAGEOFF
    mov w3, #0
    bl _render_draw_mesh

.Ltrk_done:
    ldp x23, x24, [sp, #48]
    ldp x21, x22, [sp, #32]
    ldp x19, x20, [sp, #16]
    ldp x29, x30, [sp, #0]
    add sp, sp, #128
    ret

// ---------------------------------------------------------------------------
// void _render_train(void *arena [x0])
// Renders all 5 sculpted Blender coaster cars along their banked track frames
// ---------------------------------------------------------------------------
.global _render_train
_render_train:
    sub sp, sp, #112
    stp x29, x30, [sp, #0]
    mov x29, sp
    stp x19, x20, [sp, #16]
    stp x21, x22, [sp, #32]
    // [sp, #48..#95] = xform48 (O, R, U, F)

    mov x19, x0
    ADD_PAGE x20, x19, OFF_TRAIN
    ldr w21, [x20, #0x10]               // num_cars
    cbz w21, .Ltrn_done
    add x20, x20, #0x20                 // cars base
    mov w22, #0

.Ltrn_car_loop:
    cbnz w22, 1f
    add x1, x19, #OFF_ENGINE
    ldr w0, [x1, #ENG_RIDE_MODE]
    cmp w0, #1
    b.eq .Ltrn_next_car
1:
    lsl w1, w22, #6
    add x3, x20, w1, uxtw               // &cars[i]

    // Copy pos -> O, right -> R, up -> U, tan -> F
    ldr s0, [x3, #0x00]
    ldr s1, [x3, #0x04]
    ldr s2, [x3, #0x08]
    str s0, [sp, #48 + 0]
    str s1, [sp, #48 + 4]
    str s2, [sp, #48 + 8]

    ldr s0, [x3, #0x18]
    ldr s1, [x3, #0x1C]
    ldr s2, [x3, #0x20]
    str s0, [sp, #48 + 12]
    str s1, [sp, #48 + 16]
    str s2, [sp, #48 + 20]

    ldr s0, [x3, #0x24]
    ldr s1, [x3, #0x28]
    ldr s2, [x3, #0x2C]
    str s0, [sp, #48 + 24]
    str s1, [sp, #48 + 28]
    str s2, [sp, #48 + 32]

    ldr s0, [x3, #0x0C]
    ldr s1, [x3, #0x10]
    ldr s2, [x3, #0x14]
    str s0, [sp, #48 + 36]
    str s1, [sp, #48 + 40]
    str s2, [sp, #48 + 44]

    adrp x1, _mesh_coaster_lead@PAGE
    add x1, x1, _mesh_coaster_lead@PAGEOFF
    adrp x4, _mesh_coaster_car@PAGE
    add x4, x4, _mesh_coaster_car@PAGEOFF
    cmp w22, #0
    csel x1, x1, x4, eq

    mov x0, x19
    add x2, sp, #48
    ldr w3, [x3, #0x38]                 // car color override
    bl _render_draw_mesh

.Ltrn_next_car:
    add w22, w22, #1
    cmp w22, w21
    b.lt .Ltrn_car_loop

.Ltrn_done:
    ldp x21, x22, [sp, #32]
    ldp x19, x20, [sp, #16]
    ldp x29, x30, [sp, #0]
    add sp, sp, #112
    ret

// ---------------------------------------------------------------------------
// void _render_scenery(void *arena [x0])
// Renders spinning Ferris Wheel, 3 Kiosks, Entrance Arch, and 32 Pine/Oak trees
// ---------------------------------------------------------------------------
.global _render_scenery
_render_scenery:
    sub sp, sp, #128
    stp x29, x30, [sp, #0]
    mov x29, sp
    stp x19, x20, [sp, #16]
    stp x21, x22, [sp, #32]
    stp d8, d9, [sp, #48]
    // [sp, #64..#111] = xform48

    mov x19, x0

    // 1) Park Entrance Arch
    mov x0, x19
    adrp x1, _mesh_arch@PAGE
    add x1, x1, _mesh_arch@PAGEOFF
    adrp x2, k_arch_xform@PAGE
    add x2, x2, k_arch_xform@PAGEOFF
    mov w3, #0
    bl _render_draw_mesh

    // 2) 3 Park Kiosks
    adrp x20, k_kiosks@PAGE
    add x20, x20, k_kiosks@PAGEOFF
    mov w21, #0
.Lsc_kiosk_loop:
    ldr s8, [x20, #0]                   // kx
    ldr s9, [x20, #4]                   // kz
    fmov s0, s8
    fmov s1, s9
    mov x0, x19
    bl _math_terrain_height             // ky

    str s8, [sp, #64 + 0]
    str s0, [sp, #64 + 4]
    str s9, [sp, #64 + 8]
    ldr s1, [x20, #8]                   // rx
    ldr s2, [x20, #12]                  // rz
    str s1, [sp, #64 + 12]
    str wzr, [sp, #64 + 16]
    str s2, [sp, #64 + 20]
    str wzr, [sp, #64 + 24]
    fmov s3, #1.0
    str s3, [sp, #64 + 28]
    str wzr, [sp, #64 + 32]
    ldr s1, [x20, #16]                  // fx
    ldr s2, [x20, #20]                  // fz
    str s1, [sp, #64 + 36]
    str wzr, [sp, #64 + 40]
    str s2, [sp, #64 + 44]

    mov x0, x19
    adrp x1, _mesh_kiosk@PAGE
    add x1, x1, _mesh_kiosk@PAGEOFF
    add x2, sp, #64
    mov w3, #0
    bl _render_draw_mesh

    add x20, x20, #24
    add w21, w21, #1
    cmp w21, #3
    b.lt .Lsc_kiosk_loop

    // 3) Spinning Ferris Wheel at (13.0, h, 31.5)
    adrp x20, k_ferris_spd@PAGE
    add x20, x20, k_ferris_spd@PAGEOFF
    ldr s8, [x20, #16]                  // fx = 13.0
    ldr s9, [x20, #20]                  // fz = 31.5
    fmov s0, s8
    fmov s1, s9
    mov x0, x19
    bl _math_terrain_height             // hy -> s0

    ldr s1, [x20, #8]                   // c = 0.825336
    ldr s2, [x20, #12]                  // s = 0.564642
    fneg s3, s2                         // -s
    fmov s4, #1.0

    str s8, [sp, #64 + 0]
    str s0, [sp, #64 + 4]
    str s9, [sp, #64 + 8]
    str s1, [sp, #64 + 12]
    str wzr, [sp, #64 + 16]
    str s3, [sp, #64 + 20]
    str wzr, [sp, #64 + 24]
    str s4, [sp, #64 + 28]
    str wzr, [sp, #64 + 32]
    str s2, [sp, #64 + 36]
    str wzr, [sp, #64 + 40]
    str s1, [sp, #64 + 44]
    str s0, [sp, #112]                  // save base hy

    mov x0, x19
    adrp x1, _mesh_ferris_base@PAGE
    add x1, x1, _mesh_ferris_base@PAGEOFF
    add x2, sp, #64
    mov w3, #0
    bl _render_draw_mesh

    // Spin wheel around base axle F=(s, 0, c) at hub_y = hy + 4.55
    add x1, x19, #OFF_ENGINE
    ldr w2, [x1, #ENG_TICKS]
    scvtf s0, w2
    ldr s1, [x20, #0]                   // 0.018
    fmul s8, s0, s1                     // angle
    fmov s0, s8
    mov x0, x19
    bl _math_sin_f
    fmov s9, s0                         // sw
    fmov s0, s8
    mov x0, x19
    bl _math_cos_f                      // s0 = cw

    ldr s1, [x20, #8]                   // c
    ldr s2, [x20, #12]                  // s
    fneg s3, s2                         // -s
    ldr s4, [x20, #16]                  // 13.0
    ldr s5, [x20, #20]                  // 31.5
    ldr s6, [sp, #112]                  // hy
    ldr s7, [x20, #4]                   // 4.55
    fadd s6, s6, s7                     // hub_y

    str s4, [sp, #64 + 0]
    str s6, [sp, #64 + 4]
    str s5, [sp, #64 + 8]

    // R_wheel = cw*R_base + sw*U_base = (cw*c, sw, cw*(-s))
    fmul s16, s0, s1
    fmul s17, s0, s3
    str s16, [sp, #64 + 12]
    str s9,  [sp, #64 + 16]
    str s17, [sp, #64 + 20]

    // U_wheel = -sw*R_base + cw*U_base = (-sw*c, cw, sw*s)
    fneg s16, s9
    fmul s16, s16, s1
    fmul s17, s9, s2
    str s16, [sp, #64 + 24]
    str s0,  [sp, #64 + 28]
    str s17, [sp, #64 + 32]

    // F_wheel = (s, 0, c)
    str s2,  [sp, #64 + 36]
    str wzr, [sp, #64 + 40]
    str s1,  [sp, #64 + 44]

    mov x0, x19
    adrp x1, _mesh_ferris_wheel@PAGE
    add x1, x1, _mesh_ferris_wheel@PAGEOFF
    add x2, sp, #64
    mov w3, #0
    bl _render_draw_mesh

    // -----------------------------------------------------------------
    // 3b) Merry-Go-Round Carousel at (35.2, h, 23.8)
    // -----------------------------------------------------------------
    adrp x20, k_car_x@PAGE
    add x20, x20, k_car_x@PAGEOFF
    ldr s8, [x20, #0]                   // cx = 35.2
    ldr s9, [x20, #4]                   // cz = 23.8
    fmov s0, s8
    fmov s1, s9
    mov x0, x19
    bl _math_terrain_height             // hy -> s0
    str s0, [sp, #112]

    fmov s1, #1.0
    str s8, [sp, #64 + 0]
    str s0, [sp, #64 + 4]
    str s9, [sp, #64 + 8]
    str s1,  [sp, #64 + 12]
    str wzr, [sp, #64 + 16]
    str wzr, [sp, #64 + 20]
    str wzr, [sp, #64 + 24]
    str s1,  [sp, #64 + 28]
    str wzr, [sp, #64 + 32]
    str wzr, [sp, #64 + 36]
    str wzr, [sp, #64 + 40]
    str s1,  [sp, #64 + 44]

    mov x0, x19
    adrp x1, _mesh_carousel_base@PAGE
    add x1, x1, _mesh_carousel_base@PAGEOFF
    add x2, sp, #64
    mov w3, #0
    bl _render_draw_mesh

    // Spin & gallop horses
    add x1, x19, #OFF_ENGINE
    ldr w2, [x1, #ENG_TICKS]
    scvtf s0, w2
    ldr s1, [x20, #8]                   // 0.028
    fmul s8, s0, s1                     // spin angle
    ldr s2, [x20, #12]                  // 0.08 bob speed
    fmul s9, s0, s2                     // bob phase

    fmov s0, s9
    mov x0, x19
    bl _math_sin_f
    ldr s1, [x20, #16]                  // 0.14 bob amp
    ldr s2, [sp, #112]                  // hy
    fmadd s9, s0, s1, s2                // y_horses = hy + 0.14*sin(bob_phase)

    fmov s0, s8
    mov x0, x19
    bl _math_sin_f
    str s0, [sp, #116]                  // sh
    fmov s0, s8
    mov x0, x19
    bl _math_cos_f                      // s0 = ch
    ldr s1, [sp, #116]                  // sh
    fneg s2, s1                         // -sh
    fmov s3, #1.0

    ldr s4, [x20, #0]
    ldr s5, [x20, #4]
    str s4,  [sp, #64 + 0]
    str s9,  [sp, #64 + 4]
    str s5,  [sp, #64 + 8]
    str s0,  [sp, #64 + 12]
    str wzr, [sp, #64 + 16]
    str s2,  [sp, #64 + 20]
    str wzr, [sp, #64 + 24]
    str s3,  [sp, #64 + 28]
    str wzr, [sp, #64 + 32]
    str s1,  [sp, #64 + 36]
    str wzr, [sp, #64 + 40]
    str s0,  [sp, #64 + 44]

    mov x0, x19
    adrp x1, _mesh_carousel_horses@PAGE
    add x1, x1, _mesh_carousel_horses@PAGEOFF
    add x2, sp, #64
    mov w3, #0
    bl _render_draw_mesh

    // -----------------------------------------------------------------
    // 3c) Viking Pirate Ship at (23.5, h, 11.8)
    // -----------------------------------------------------------------
    adrp x20, k_vik_x@PAGE
    add x20, x20, k_vik_x@PAGEOFF
    ldr s8, [x20, #0]                   // vx = 23.5
    ldr s9, [x20, #4]                   // vz = 11.8
    fmov s0, s8
    fmov s1, s9
    mov x0, x19
    bl _math_terrain_height             // hy -> s0
    str s0, [sp, #112]

    fmov s1, #1.0
    str s8, [sp, #64 + 0]
    str s0, [sp, #64 + 4]
    str s9, [sp, #64 + 8]
    str s1,  [sp, #64 + 12]
    str wzr, [sp, #64 + 16]
    str wzr, [sp, #64 + 20]
    str wzr, [sp, #64 + 24]
    str s1,  [sp, #64 + 28]
    str wzr, [sp, #64 + 32]
    str wzr, [sp, #64 + 36]
    str wzr, [sp, #64 + 40]
    str s1,  [sp, #64 + 44]

    mov x0, x19
    adrp x1, _mesh_viking_base@PAGE
    add x1, x1, _mesh_viking_base@PAGEOFF
    add x2, sp, #64
    mov w3, #0
    bl _render_draw_mesh

    // Pendulum swing angle = 0.92 * sin(ticks * 0.035)
    add x1, x19, #OFF_ENGINE
    ldr w2, [x1, #ENG_TICKS]
    scvtf s0, w2
    ldr s1, [x20, #12]                  // 0.035
    fmul s0, s0, s1
    mov x0, x19
    bl _math_sin_f
    ldr s1, [x20, #16]                  // 0.92
    fmul s8, s0, s1                     // swing angle

    fmov s0, s8
    mov x0, x19
    bl _math_sin_f
    fmov s9, s0                         // ss
    fmov s0, s8
    mov x0, x19
    bl _math_cos_f                      // s0 = cs

    ldr s1, [x20, #0]                   // vx
    ldr s2, [x20, #4]                   // vz
    ldr s3, [sp, #112]                  // hy
    ldr s4, [x20, #8]                   // 4.20 piv_y
    fadd s3, s3, s4

    fneg s5, s9                         // -ss
    fmov s6, #1.0

    str s1,  [sp, #64 + 0]
    str s3,  [sp, #64 + 4]
    str s2,  [sp, #64 + 8]
    str s0,  [sp, #64 + 12]
    str s9,  [sp, #64 + 16]
    str wzr, [sp, #64 + 20]
    str s5,  [sp, #64 + 24]
    str s0,  [sp, #64 + 28]
    str wzr, [sp, #64 + 32]
    str wzr, [sp, #64 + 36]
    str wzr, [sp, #64 + 40]
    str s6,  [sp, #64 + 44]

    mov x0, x19
    adrp x1, _mesh_viking_ship@PAGE
    add x1, x1, _mesh_viking_ship@PAGEOFF
    add x2, sp, #64
    mov w3, #0
    bl _render_draw_mesh

    // -----------------------------------------------------------------
    // 3d) Gyro Drop Tower at (32.8, h, 32.0)
    // -----------------------------------------------------------------
    adrp x20, k_drp_x@PAGE
    add x20, x20, k_drp_x@PAGEOFF
    ldr s8, [x20, #0]                   // dx = 32.8
    ldr s9, [x20, #4]                   // dz = 32.0
    fmov s0, s8
    fmov s1, s9
    mov x0, x19
    bl _math_terrain_height             // hy -> s0
    str s0, [sp, #112]

    fmov s1, #1.0
    str s8,  [sp, #64 + 0]
    str s0,  [sp, #64 + 4]
    str s9,  [sp, #64 + 8]
    str s1,  [sp, #64 + 12]
    str wzr, [sp, #64 + 16]
    str wzr, [sp, #64 + 20]
    str wzr, [sp, #64 + 24]
    str s1,  [sp, #64 + 28]
    str wzr, [sp, #64 + 32]
    str wzr, [sp, #64 + 36]
    str wzr, [sp, #64 + 40]
    str s1,  [sp, #64 + 44]

    mov x0, x19
    adrp x1, _mesh_tower_mast@PAGE
    add x1, x1, _mesh_tower_mast@PAGEOFF
    add x2, sp, #64
    mov w3, #0
    bl _render_draw_mesh

    // 240-tick climb / hover / freefall cycle + spin
    add x1, x19, #OFF_ENGINE
    ldr w2, [x1, #ENG_TICKS]
    mov w3, #240
    udiv w4, w2, w3
    msub w4, w4, w3, w2                 // p = ticks % 240

    ldr s16, [x20, #12]                 // 0.6 min_y
    ldr s17, [x20, #16]                 // 8.4 span_y
    ldr s18, [x20, #20]                 // 9.0 max_y
    cmp w4, #140
    b.ge .Ldrp_chk_hover
    scvtf s0, w4
    ldr s1, [x20, #24]                  // 140.0
    fdiv s0, s0, s1
    fmadd s9, s0, s17, s16              // lift = 0.6 + 8.4 * (p / 140)
    b .Ldrp_spin
.Ldrp_chk_hover:
    cmp w4, #170
    b.ge .Ldrp_chk_fall
    fmov s9, s18                        // lift = 9.0
    b .Ldrp_spin
.Ldrp_chk_fall:
    cmp w4, #196
    b.ge .Ldrp_rest
    sub w5, w4, #170
    scvtf s0, w5
    ldr s1, [x20, #28]                  // 26.0
    fdiv s0, s0, s1
    fmul s0, s0, s0                     // u^2
    fmsub s9, s0, s17, s18              // lift = 9.0 - 8.4 * u^2
    b .Ldrp_spin
.Ldrp_rest:
    fmov s9, s16                        // lift = 0.6

.Ldrp_spin:
    ldr s1, [sp, #112]                  // hy
    fadd s9, s9, s1                     // ring_y = hy + lift
    scvtf s0, w2
    ldr s2, [x20, #8]                   // 0.045
    fmul s8, s0, s2                     // spin angle
    fmov s0, s8
    mov x0, x19
    bl _math_sin_f
    str s0, [sp, #116]                  // sr
    fmov s0, s8
    mov x0, x19
    bl _math_cos_f                      // s0 = cr
    ldr s1, [sp, #116]                  // sr
    fneg s2, s1                         // -sr
    fmov s3, #1.0

    ldr s4, [x20, #0]
    ldr s5, [x20, #4]
    str s4,  [sp, #64 + 0]
    str s9,  [sp, #64 + 4]
    str s5,  [sp, #64 + 8]
    str s0,  [sp, #64 + 12]
    str wzr, [sp, #64 + 16]
    str s2,  [sp, #64 + 20]
    str wzr, [sp, #64 + 24]
    str s3,  [sp, #64 + 28]
    str wzr, [sp, #64 + 32]
    str s1,  [sp, #64 + 36]
    str wzr, [sp, #64 + 40]
    str s0,  [sp, #64 + 44]

    mov x0, x19
    adrp x1, _mesh_tower_ring@PAGE
    add x1, x1, _mesh_tower_ring@PAGEOFF
    add x2, sp, #64
    mov w3, #0
    bl _render_draw_mesh

    // 4) 32 Pine & Oak trees snapped to terrain height
    adrp x20, k_trees@PAGE
    add x20, x20, k_trees@PAGEOFF
    mov w21, #0
.Lsc_tree_loop:
    ldr s8, [x20, #0]                   // tx
    ldr s9, [x20, #4]                   // tz
    fmov s0, s8
    fmov s1, s9
    mov x0, x19
    bl _math_terrain_height             // ty -> s0

    ldr s1, [x20, #8]                   // scale
    ldr w22, [x20, #12]                 // type (0=pine, 1=oak)

    str s8, [sp, #64 + 0]
    str s0, [sp, #64 + 4]
    str s9, [sp, #64 + 8]

    str s1,  [sp, #64 + 12]
    str wzr, [sp, #64 + 16]
    str wzr, [sp, #64 + 20]

    str wzr, [sp, #64 + 24]
    str s1,  [sp, #64 + 28]
    str wzr, [sp, #64 + 32]

    str wzr, [sp, #64 + 36]
    str wzr, [sp, #64 + 40]
    str s1,  [sp, #64 + 44]

    adrp x1, _mesh_pine@PAGE
    add x1, x1, _mesh_pine@PAGEOFF
    adrp x4, _mesh_oak@PAGE
    add x4, x4, _mesh_oak@PAGEOFF
    cmp w22, #0
    csel x1, x1, x4, eq

    mov x0, x19
    add x2, sp, #64
    mov w3, #0
    bl _render_draw_mesh

    add x20, x20, #16
    add w21, w21, #1
    cmp w21, #TREE_COUNT
    b.lt .Lsc_tree_loop

    ldp d8, d9, [sp, #48]
    ldp x21, x22, [sp, #32]
    ldp x19, x20, [sp, #16]
    ldp x29, x30, [sp, #0]
    add sp, sp, #128
    ret

// ---------------------------------------------------------------------------
// void _render_guests(void *arena [x0])
// Renders all 1,024 SoA guests as Z-buffered perspective-scaled 3D figures
// ---------------------------------------------------------------------------
.global _render_guests
_render_guests:
    sub sp, sp, #144
    stp x29, x30, [sp, #0]
    mov x29, sp
    stp x19, x20, [sp, #16]
    stp x21, x22, [sp, #32]
    stp x23, x24, [sp, #48]
    stp x25, x26, [sp, #64]
    // [sp, #80..#127] = xform48 (O, R, U, F)

    mov x19, x0
    ADD_PAGE x20, x19, OFF_GUESTS
    ADD_PAGE x21, x19, OFF_FB
    ADD_PAGE x22, x19, OFF_ZBUF
    mov w23, #0                         // guest i = 0..1023

.Lrg_loop:
    add x2, x20, #0x0000                // G_X
    ldr s0, [x2, w23, uxtw #2]
    add x2, x20, #0x2000                // G_Y
    ldr s1, [x2, w23, uxtw #2]
    add x2, x20, #0x1000                // G_Z
    ldr s2, [x2, w23, uxtw #2]

    adrp x3, k_g_mid_y@PAGE
    add x3, x3, k_g_mid_y@PAGEOFF
    ldr s3, [x3, #0]                    // 0.36
    fadd s1, s1, s3

    mov x0, x19
    bl _math_project_point              // w0=vis, s0=sx, s1=sy, s2=iz
    cbz w0, .Lrg_next

    adrp x3, k_g_mid_y@PAGE
    add x3, x3, k_g_mid_y@PAGEOFF
    ldr s6, [x3, #28]                   // -32.0
    fcmp s0, s6
    b.lt .Lrg_next
    ldr s6, [x3, #32]                   // 1056.0
    fcmp s0, s6
    b.gt .Lrg_next
    ldr s6, [x3, #36]                   // -48.0
    fcmp s1, s6
    b.lt .Lrg_next
    ldr s6, [x3, #40]                   // 816.0
    fcmp s1, s6
    b.gt .Lrg_next

    // Check LOD 0: iz > 0.020 -> full Blender 3D humanoid mesh!
    ldr s7, [x3, #56]                   // k_g_lod_iz = 0.020
    fcmp s2, s7
    b.le .Lrg_lod1

    // --- LOD 0: 3D Blender Humanoid ---
    add x2, x20, #0x0000
    ldr s4, [x2, w23, uxtw #2]          // gx
    add x2, x20, #0x2000
    ldr s5, [x2, w23, uxtw #2]          // gy
    add x2, x20, #0x1000
    ldr s6, [x2, w23, uxtw #2]          // gz

    add x2, x20, #0x7000                // G_STATE
    ldr w4, [x2, w23, uxtw #2]
    cmp w4, #3
    b.eq .Lrg_3d_riding
    cmp w4, #2
    b.eq .Lrg_3d_queue

    // Walking guest: subtle walk bob + velocity heading + alternating walk_a/walk_b stride
    add x2, x20, #0xA000                // G_PHASE
    ldr s7, [x2, w23, uxtw #2]
    fcvtzs w5, s7
    tbnz w5, #0, 1f
    ldr s7, [x3, #4]                    // 0.025 bob
    fadd s5, s5, s7
1:
    str s4, [sp, #80 + 0]
    str s5, [sp, #80 + 4]
    str s6, [sp, #80 + 8]

    add x2, x20, #0x3000                // G_VX
    ldr s16, [x2, w23, uxtw #2]
    add x2, x20, #0x4000                // G_VZ
    ldr s17, [x2, w23, uxtw #2]
    fmul s18, s16, s16
    fmadd s18, s17, s17, s18
    fsqrt s18, s18
    ldr s19, [x3, #60]                  // 0.05 min_spd
    fcmp s18, s19
    b.gt 2f
    fmov s16, wzr
    fmov s17, #1.0
    b 3f
2:
    fdiv s16, s16, s18                  // fx
    fdiv s17, s17, s18                  // fz
3:
    // R = (fz, 0, -fx), U = (0, 1, 0), F = (fx, 0, fz)
    fneg s18, s16
    fmov s19, #1.0
    str s17, [sp, #80 + 12]
    str wzr, [sp, #80 + 16]
    str s18, [sp, #80 + 20]
    str wzr, [sp, #80 + 24]
    str s19, [sp, #80 + 28]
    str wzr, [sp, #80 + 32]
    str s16, [sp, #80 + 36]
    str wzr, [sp, #80 + 40]
    str s17, [sp, #80 + 44]

    adrp x1, _mesh_guest_walk_a@PAGE
    add x1, x1, _mesh_guest_walk_a@PAGEOFF
    adrp x4, _mesh_guest_walk_b@PAGE
    add x4, x4, _mesh_guest_walk_b@PAGEOFF
    tst w5, #1
    csel x1, x1, x4, eq
    b .Lrg_3d_draw

.Lrg_3d_queue:
    str s4, [sp, #80 + 0]
    str s5, [sp, #80 + 4]
    str s6, [sp, #80 + 8]
    fmov s16, #1.0
    fneg s17, s16
    str s17, [sp, #80 + 12]
    str wzr, [sp, #80 + 16]
    str wzr, [sp, #80 + 20]
    str wzr, [sp, #80 + 24]
    str s16, [sp, #80 + 28]
    str wzr, [sp, #80 + 32]
    str wzr, [sp, #80 + 36]
    str wzr, [sp, #80 + 40]
    str s17, [sp, #80 + 44]
    adrp x1, _mesh_guest_idle@PAGE
    add x1, x1, _mesh_guest_idle@PAGEOFF
    b .Lrg_3d_draw

.Lrg_3d_riding:
    str s4, [sp, #80 + 0]
    str s5, [sp, #80 + 4]
    str s6, [sp, #80 + 8]
    add x2, x20, #0xC000                // G_SLOT
    ldr w5, [x2, w23, uxtw #2]
    lsr w5, w5, #2                      // car = slot / 4
    lsl w5, w5, #6
    ADD_PAGE x6, x19, OFF_TRAIN
    add x6, x6, #0x20
    add x6, x6, w5, uxtw                // &cars[car]

    // R = car.right, U = car.up, F = car.tan
    ldr s16, [x6, #0x18]
    ldr s17, [x6, #0x1C]
    ldr s18, [x6, #0x20]
    str s16, [sp, #80 + 12]
    str s17, [sp, #80 + 16]
    str s18, [sp, #80 + 20]
    ldr s16, [x6, #0x24]
    ldr s17, [x6, #0x28]
    ldr s18, [x6, #0x2C]
    str s16, [sp, #80 + 24]
    str s17, [sp, #80 + 28]
    str s18, [sp, #80 + 32]
    ldr s16, [x6, #0x0C]
    ldr s17, [x6, #0x10]
    ldr s18, [x6, #0x14]
    str s16, [sp, #80 + 36]
    str s17, [sp, #80 + 40]
    str s18, [sp, #80 + 44]
    adrp x1, _mesh_guest_idle@PAGE
    add x1, x1, _mesh_guest_idle@PAGEOFF

.Lrg_3d_draw:
    add x2, x20, #0x9000                // G_COLOR
    ldr w3, [x2, w23, uxtw #2]
    mov x0, x19
    add x2, sp, #80
    bl _render_draw_mesh
    b .Lrg_next

    // --- LOD 1: Far-distance slim proportional human silhouette ---
.Lrg_lod1:
    add x1, x19, #OFF_ENGINE
    ldr s25, [x1, #ENG_FOCAL]
    ldr s3, [x3, #8]                    // 0.72 hscale
    fmul s4, s25, s2
    fmul s4, s4, s3

    ldr s5, [x3, #12]                   // 2.0 min_px
    fcmp s4, s5
    b.lt .Lrg_next

    fcvtns w24, s0                      // cx
    fcvtns w25, s1                      // cy

    ldr s5, [x3, #16]                   // 0.15 wfrac
    fmul s5, s4, s5
    fcvtns w4, s5
    cmp w4, #1
    mov w5, #1
    csel w4, w5, w4, lt
    cmp w4, #8
    mov w5, #8
    csel w4, w5, w4, gt                 // w4 = half_w

    ldr s5, [x3, #20]                   // 0.32 tfrac
    fmul s5, s4, s5
    fcvtns w5, s5
    cmp w5, #1
    mov w6, #1
    csel w5, w6, w5, lt
    cmp w5, #14
    mov w6, #14
    csel w5, w6, w5, gt                 // w5 = torso_hh

    ldr s5, [x3, #24]                   // 0.26 hfrac
    fmul s5, s4, s5
    fcvtns w6, s5
    cmp w6, #1
    mov w7, #1
    csel w6, w7, w6, lt
    cmp w6, #8
    mov w7, #8
    csel w6, w7, w6, gt                 // w6 = head_h

    add x2, x20, #0x9000                // G_COLOR
    ldr w26, [x2, w23, uxtw #2]         // shirt color

    sub w7, w25, w5                     // y0_torso
    add w8, w25, w5                     // y1_torso
    sub w9, w24, w4                     // x0
    add w10, w24, w4                    // x1

    cmp w7, #0
    csel w7, wzr, w7, lt
    mov w11, #SCREEN_H - 1
    cmp w8, w11
    csel w8, w11, w8, gt
    cmp w9, #0
    csel w9, wzr, w9, lt
    mov w11, #SCREEN_W - 1
    cmp w10, w11
    csel w10, w11, w10, gt
    cmp w7, w8
    b.gt .Lrg_head
    cmp w9, w10
    b.gt .Lrg_head

    LOAD_U32 w15, 0xFF283244
    mov w11, w7
.Lrg_ty:
    mov w0, w26
    cmp w5, #2
    b.lt 6f
    cmp w11, w25
    csel w0, w15, w26, gt
6:
    lsl w12, w11, #10
    mov w13, w9
.Lrg_tx:
    // Gap between separated legs when half_w >= 2 and y > cy
    cmp w4, #2
    b.lt 7f
    cmp w11, w25
    b.le 7f
    cmp w13, w24
    b.eq 2f
7:
    add w14, w12, w13
    ldr s3, [x22, w14, uxtw #2]
    fcmp s2, s3
    b.le 2f
    str s2, [x22, w14, uxtw #2]
    str w0, [x21, w14, uxtw #2]
2:
    add w13, w13, #1
    cmp w13, w10
    b.le .Lrg_tx
    add w11, w11, #1
    cmp w11, w8
    b.le .Lrg_ty

.Lrg_head:
    sub w8, w25, w5
    sub w7, w8, w6
    sub w8, w8, #1
    cmp w4, #2
    cset w11, ge
    sub w12, w4, w11
    cmp w12, #1
    mov w11, #1
    csel w12, w11, w12, lt
    sub w9, w24, w12
    add w10, w24, w12

    cmp w7, #0
    csel w7, wzr, w7, lt
    mov w11, #SCREEN_H - 1
    cmp w8, w11
    csel w8, w11, w8, gt
    cmp w9, #0
    csel w9, wzr, w9, lt
    mov w11, #SCREEN_W - 1
    cmp w10, w11
    csel w10, w11, w10, gt
    cmp w7, w8
    b.gt .Lrg_next
    cmp w9, w10
    b.gt .Lrg_next

    LOAD_U32 w26, 0xFFF2C6A0
    LOAD_U32 w15, 0xFF3A2820
    mov w11, w7
.Lrg_hy:
    mov w0, w26
    cmp w6, #3
    b.lt 3f
    cmp w11, w7
    csel w0, w15, w26, eq
3:
    lsl w12, w11, #10
    mov w13, w9
.Lrg_hx:
    add w14, w12, w13
    ldr s3, [x22, w14, uxtw #2]
    fcmp s2, s3
    b.le 4f
    str s2, [x22, w14, uxtw #2]
    str w0, [x21, w14, uxtw #2]
4:
    add w13, w13, #1
    cmp w13, w10
    b.le .Lrg_hx
    add w11, w11, #1
    cmp w11, w8
    b.le .Lrg_hy

.Lrg_next:
    add w23, w23, #1
    cmp w23, #GUEST_COUNT
    b.lt .Lrg_loop

    ldp x25, x26, [sp, #64]
    ldp x23, x24, [sp, #48]
    ldp x21, x22, [sp, #32]
    ldp x19, x20, [sp, #16]
    ldp x29, x30, [sp, #0]
    add sp, sp, #144
    ret

// ---------------------------------------------------------------------------
// void _render_fill_rect(void *fb [x0], int x [w1], int y [w2], int w [w3], int h [w4], uint32_t col [w5])
// Leaf helper: clobbers ONLY x0, w2, w6..w9, x8
// ---------------------------------------------------------------------------
_render_fill_rect:
    add w6, w2, w4                      // y_end
.Lfr_y:
    cmp w2, w6
    b.ge .Lfr_done
    lsl w7, w2, #10
    add w7, w7, w1
    add x8, x0, w7, uxtw #2
    mov w9, w3
.Lfr_x:
    cbz w9, .Lfr_next_y
    str w5, [x8], #4
    sub w9, w9, #1
    b .Lfr_x
.Lfr_next_y:
    add w2, w2, #1
    b .Lfr_y
.Lfr_done:
    ret

// ---------------------------------------------------------------------------
// void _render_hud_and_cursor(void *arena [x0])
// Draws 3D raycast reticle on terrain + pure-asm top-left HUD bar
// ---------------------------------------------------------------------------
.global _render_hud_and_cursor
_render_hud_and_cursor:
    sub sp, sp, #112
    stp x29, x30, [sp, #0]
    mov x29, sp
    stp x19, x20, [sp, #16]
    stp x21, x22, [sp, #32]
    stp x23, x24, [sp, #48]
    stp x25, x26, [sp, #64]
    // [sp, #80..#103] = 24B pts buffer for _render_draw_line_3d

    mov x19, x0
    add x20, x19, #OFF_ENGINE

    // 1) Draw 3D terrain reticle if ENG_RIDE_MODE == 0 && ENG_RAY_VALID && ENG_TOOL != 0
    ldr w0, [x20, #ENG_RIDE_MODE]
    cbnz w0, .Lhud_panel
    ldr w21, [x20, #ENG_TOOL]
    cbz w21, .Lhud_panel
    ldr w1, [x20, #ENG_RAY_VALID]
    cbz w1, .Lhud_panel

    adrp x2, k_cur_colors@PAGE
    add x2, x2, k_cur_colors@PAGEOFF
    ldr w22, [x2, w21, uxtw #2]         // reticle color

    adrp x2, k_cur_lift@PAGE
    add x2, x2, k_cur_lift@PAGEOFF
    ldr s16, [x2, #0]                   // 0.18
    ldr s17, [x2, #4]                   // 1.4
    ldr s18, [x2, #8]                   // 0.75
    cmp w21, #3
    fcsel s17, s18, s17, eq

    ldr s0, [x20, #ENG_RAY_X]
    ldr s1, [x20, #ENG_RAY_Y]
    ldr s2, [x20, #ENG_RAY_Z]
    fadd s1, s1, s16

    // Cross X line
    fsub s3, s0, s17
    fadd s4, s0, s17
    str s3, [sp, #80 + 0]
    str s1, [sp, #80 + 4]
    str s2, [sp, #80 + 8]
    str s4, [sp, #80 + 12]
    str s1, [sp, #80 + 16]
    str s2, [sp, #80 + 20]
    mov x0, x19
    add x1, sp, #80
    mov w2, w22
    bl _render_draw_line_3d

    // Cross Z line
    ldr s0, [x20, #ENG_RAY_X]
    ldr s1, [x20, #ENG_RAY_Y]
    ldr s2, [x20, #ENG_RAY_Z]
    adrp x2, k_cur_lift@PAGE
    add x2, x2, k_cur_lift@PAGEOFF
    ldr s16, [x2, #0]
    ldr s17, [x2, #4]
    ldr s18, [x2, #8]
    cmp w21, #3
    fcsel s17, s18, s17, eq
    fadd s1, s1, s16
    fsub s3, s2, s17
    fadd s4, s2, s17
    str s0, [sp, #80 + 0]
    str s1, [sp, #80 + 4]
    str s3, [sp, #80 + 8]
    str s0, [sp, #80 + 12]
    str s1, [sp, #80 + 16]
    str s4, [sp, #80 + 20]
    mov x0, x19
    add x1, sp, #80
    mov w2, w22
    bl _render_draw_line_3d

    // Diamond N->E
    ldr s0, [x20, #ENG_RAY_X]
    ldr s1, [x20, #ENG_RAY_Y]
    ldr s2, [x20, #ENG_RAY_Z]
    adrp x2, k_cur_lift@PAGE
    add x2, x2, k_cur_lift@PAGEOFF
    ldr s16, [x2, #0]
    ldr s17, [x2, #4]
    ldr s18, [x2, #8]
    cmp w21, #3
    fcsel s17, s18, s17, eq
    fadd s1, s1, s16
    fadd s3, s2, s17
    fadd s4, s0, s17
    str s0, [sp, #80 + 0]
    str s1, [sp, #80 + 4]
    str s3, [sp, #80 + 8]
    str s4, [sp, #80 + 12]
    str s1, [sp, #80 + 16]
    str s2, [sp, #80 + 20]
    mov x0, x19
    add x1, sp, #80
    mov w2, w22
    bl _render_draw_line_3d

    // Diamond E->S
    ldr s0, [x20, #ENG_RAY_X]
    ldr s1, [x20, #ENG_RAY_Y]
    ldr s2, [x20, #ENG_RAY_Z]
    adrp x2, k_cur_lift@PAGE
    add x2, x2, k_cur_lift@PAGEOFF
    ldr s16, [x2, #0]
    ldr s17, [x2, #4]
    ldr s18, [x2, #8]
    cmp w21, #3
    fcsel s17, s18, s17, eq
    fadd s1, s1, s16
    fadd s3, s0, s17
    fsub s4, s2, s17
    str s3, [sp, #80 + 0]
    str s1, [sp, #80 + 4]
    str s2, [sp, #80 + 8]
    str s0, [sp, #80 + 12]
    str s1, [sp, #80 + 16]
    str s4, [sp, #80 + 20]
    mov x0, x19
    add x1, sp, #80
    mov w2, w22
    bl _render_draw_line_3d

    // Diamond S->W
    ldr s0, [x20, #ENG_RAY_X]
    ldr s1, [x20, #ENG_RAY_Y]
    ldr s2, [x20, #ENG_RAY_Z]
    adrp x2, k_cur_lift@PAGE
    add x2, x2, k_cur_lift@PAGEOFF
    ldr s16, [x2, #0]
    ldr s17, [x2, #4]
    ldr s18, [x2, #8]
    cmp w21, #3
    fcsel s17, s18, s17, eq
    fadd s1, s1, s16
    fsub s3, s2, s17
    fsub s4, s0, s17
    str s0, [sp, #80 + 0]
    str s1, [sp, #80 + 4]
    str s3, [sp, #80 + 8]
    str s4, [sp, #80 + 12]
    str s1, [sp, #80 + 16]
    str s2, [sp, #80 + 20]
    mov x0, x19
    add x1, sp, #80
    mov w2, w22
    bl _render_draw_line_3d

    // Diamond W->N
    ldr s0, [x20, #ENG_RAY_X]
    ldr s1, [x20, #ENG_RAY_Y]
    ldr s2, [x20, #ENG_RAY_Z]
    adrp x2, k_cur_lift@PAGE
    add x2, x2, k_cur_lift@PAGEOFF
    ldr s16, [x2, #0]
    ldr s17, [x2, #4]
    ldr s18, [x2, #8]
    cmp w21, #3
    fcsel s17, s18, s17, eq
    fadd s1, s1, s16
    fsub s3, s0, s17
    fadd s4, s2, s17
    str s3, [sp, #80 + 0]
    str s1, [sp, #80 + 4]
    str s2, [sp, #80 + 8]
    str s0, [sp, #80 + 12]
    str s1, [sp, #80 + 16]
    str s4, [sp, #80 + 20]
    mov x0, x19
    add x1, sp, #80
    mov w2, w22
    bl _render_draw_line_3d

.Lhud_panel:
    ADD_PAGE x21, x19, OFF_FB

    // 1) Top-left Compact Telemetry Card (14, 14, 392, 48)
    mov x0, x21
    mov w1, #14
    mov w2, #14
    mov w3, #392
    mov w4, #48
    LOAD_U32 w5, 0xFF4A5A70
    bl _render_fill_rect

    mov x0, x21
    mov w1, #16
    mov w2, #16
    mov w3, #388
    mov w4, #44
    LOAD_U32 w5, 0xFF141C27
    bl _render_fill_rect

    // Money: "$" + ENG_CITY_MONEY at (24, 22)
    mov x0, x21
    mov w1, #24
    mov w2, #22
    mov w3, #2
    adrp x4, k_str_dollar@PAGE
    add x4, x4, k_str_dollar@PAGEOFF
    LOAD_U32 w5, 0xFF4ADE80
    bl _render_draw_text
    mov w1, w0
    mov x0, x21
    mov w2, #22
    mov w3, #2
    ldr w4, [x20, #ENG_CITY_MONEY]
    LOAD_U32 w5, 0xFFF8FAFC
    bl _render_draw_uint

    // Population: "POP " + ENG_CITY_POP at (24, 39)
    mov x0, x21
    mov w1, #24
    mov w2, #39
    mov w3, #2
    adrp x4, k_str_pop@PAGE
    add x4, x4, k_str_pop@PAGEOFF
    LOAD_U32 w5, 0xFF94A3B8
    bl _render_draw_text
    mov w1, w0
    mov x0, x21
    mov w2, #39
    mov w3, #2
    ldr w4, [x20, #ENG_CITY_POP]
    LOAD_U32 w5, 0xFF38BDF8
    bl _render_draw_uint

    // Thrill bar ("T" + 190px bar at y=20)
    mov x0, x21
    mov w1, #188
    mov w2, #19
    mov w3, #2
    adrp x4, k_str_t@PAGE
    add x4, x4, k_str_t@PAGEOFF
    LOAD_U32 w5, 0xFFF43F5E
    bl _render_draw_text
    mov x0, x21
    mov w1, #202
    mov w2, #20
    mov w3, #190
    mov w4, #8
    LOAD_U32 w5, 0xFF2C3646
    bl _render_fill_rect
    ldr w3, [x20, #ENG_CITY_THRILL]
    mov w12, #190
    mul w3, w3, w12
    mov w12, #100
    udiv w3, w3, w12
    mov w12, #190
    cmp w3, w12
    csel w3, w12, w3, gt
    cbz w3, .Lhud_nbar
    mov x0, x21
    mov w1, #202
    mov w2, #20
    mov w4, #8
    LOAD_U32 w5, 0xFFF43F5E
    bl _render_fill_rect

.Lhud_nbar:
    // Nausea bar ("N" + 190px bar at y=33)
    mov x0, x21
    mov w1, #188
    mov w2, #32
    mov w3, #2
    adrp x4, k_str_n@PAGE
    add x4, x4, k_str_n@PAGEOFF
    LOAD_U32 w5, 0xFFA3E635
    bl _render_draw_text
    mov x0, x21
    mov w1, #202
    mov w2, #33
    mov w3, #190
    mov w4, #8
    LOAD_U32 w5, 0xFF2C3646
    bl _render_fill_rect
    ldr w3, [x20, #ENG_CITY_NAUSEA]
    mov w12, #190
    mul w3, w3, w12
    mov w12, #100
    udiv w3, w3, w12
    mov w12, #190
    cmp w3, w12
    csel w3, w12, w3, gt
    cbz w3, .Lhud_hbar
    mov x0, x21
    mov w1, #202
    mov w2, #33
    mov w4, #8
    LOAD_U32 w5, 0xFFA3E635
    bl _render_fill_rect

.Lhud_hbar:
    // Happiness bar ("H" + 190px bar at y=46)
    mov x0, x21
    mov w1, #188
    mov w2, #45
    mov w3, #2
    adrp x4, k_str_h@PAGE
    add x4, x4, k_str_h@PAGEOFF
    LOAD_U32 w5, 0xFF38BDF8
    bl _render_draw_text
    mov x0, x21
    mov w1, #202
    mov w2, #46
    mov w3, #190
    mov w4, #8
    LOAD_U32 w5, 0xFF2C3646
    bl _render_fill_rect
    ldr w3, [x20, #ENG_CITY_HAPPY]
    mov w12, #190
    mul w3, w3, w12
    mov w12, #100
    udiv w3, w3, w12
    mov w12, #190
    cmp w3, w12
    csel w3, w12, w3, gt
    cbz w3, .Lhud_status_pills
    mov x0, x21
    mov w1, #202
    mov w2, #46
    mov w4, #8
    LOAD_U32 w5, 0xFF38BDF8
    bl _render_fill_rect

.Lhud_status_pills:
    // 2) Active Ride Name Pill (when riding)
    ldr w22, [x20, #ENG_RIDE_MODE]
    cbz w22, .Lhud_chk_pause_pill
    cmp w22, #5
    b.gt .Lhud_chk_pause_pill
    mov x0, x21
    mov w1, #420
    mov w2, #14
    mov w3, #176
    mov w4, #34
    LOAD_U32 w5, 0xFFA855F7
    bl _render_fill_rect
    mov x0, x21
    mov w1, #422
    mov w2, #16
    mov w3, #172
    mov w4, #30
    LOAD_U32 w5, 0xFF1E1B2E
    bl _render_fill_rect
    adrp x12, k_ride_name_ptrs@PAGE
    add x12, x12, k_ride_name_ptrs@PAGEOFF
    ldr x4, [x12, w22, uxtw #3]
    mov x0, x21
    mov w1, #432
    mov w2, #26
    mov w3, #2
    LOAD_U32 w5, 0xFFF8FAFC
    bl _render_draw_text

.Lhud_chk_pause_pill:
    // PAUSED Pill (top-right when paused)
    ldr w22, [x20, #ENG_PAUSED]
    cbz w22, .Lhud_dock
    mov x0, x21
    mov w1, #900
    mov w2, #14
    mov w3, #110
    mov w4, #34
    LOAD_U32 w5, 0xFFF59E0B
    bl _render_fill_rect
    mov x0, x21
    mov w1, #902
    mov w2, #16
    mov w3, #106
    mov w4, #30
    LOAD_U32 w5, 0xFF2B1F0E
    bl _render_fill_rect
    mov x0, x21
    mov w1, #931
    mov w2, #26
    mov w3, #2
    adrp x4, k_str_paused@PAGE
    add x4, x4, k_str_paused@PAGEOFF
    LOAD_U32 w5, 0xFFFBBF24
    bl _render_draw_text

.Lhud_dock:
    // 3) Bottom-Center Clickable Icon Dock (168, 696, 688, 64)
    mov x0, x21
    mov w1, #168
    mov w2, #696
    mov w3, #688
    mov w4, #64
    LOAD_U32 w5, 0xFF4A5A70
    bl _render_fill_rect

    mov x0, x21
    mov w1, #170
    mov w2, #698
    mov w3, #684
    mov w4, #60
    LOAD_U32 w5, 0xFF141C27
    bl _render_fill_rect

    // Group dividers between [0]|[1..3]|[4..7]|[8..11]
    mov x0, x21
    mov w1, #231
    mov w2, #708
    mov w3, #2
    mov w4, #40
    LOAD_U32 w5, 0xFF334155
    bl _render_fill_rect
    mov x0, x21
    mov w1, #399
    mov w2, #708
    mov w3, #2
    mov w4, #40
    LOAD_U32 w5, 0xFF334155
    bl _render_fill_rect
    mov x0, x21
    mov w1, #623
    mov w2, #708
    mov w3, #2
    mov w4, #40
    LOAD_U32 w5, 0xFF334155
    bl _render_fill_rect

    // Render 12 dock buttons i = 0..11 at bx = 180 + i * 56, by = 704
    mov w22, #0
.Ldock_loop:
    mov w11, #56
    madd w23, w22, w11, wzr
    add w23, w23, #180                  // bx

    adrp x12, k_dock_colors@PAGE
    add x12, x12, k_dock_colors@PAGEOFF
    ldr w26, [x12, w22, uxtw #2]        // accent color

    // Determine active state w24
    mov w24, #0
    cmp w22, #7
    b.gt 1f
    ldr w10, [x20, #ENG_RIDE_MODE]
    cbnz w10, 3f
    ldr w10, [x20, #ENG_TOOL]
    cmp w10, w22
    cset w24, eq
    b 3f
1:
    cmp w22, #8
    b.ne 2f
    ldr w10, [x20, #ENG_RIDE_MODE]
    cmp w10, #0
    cset w24, ne
    b 3f
2:
    cmp w22, #10
    b.ne 3f
    ldr w10, [x20, #ENG_PAUSED]
    cmp w10, #0
    cset w24, ne
3:
    // Determine hover state w25
    ldr w10, [x20, #ENG_UI_HOVER]
    cmp w10, w22
    cset w25, eq

    cbz w24, .Ldock_not_active
    // Active button: 52x52 accent frame + 48x48 lit dark bg + bottom accent bar
    mov x0, x21
    sub w1, w23, #2
    mov w2, #702
    mov w3, #52
    mov w4, #52
    mov w5, w26
    bl _render_fill_rect

    mov x0, x21
    mov w1, w23
    mov w2, #704
    mov w3, #48
    mov w4, #48
    LOAD_U32 w5, 0xFF273549
    bl _render_fill_rect

    mov x0, x21
    add w1, w23, #8
    mov w2, #746
    mov w3, #32
    mov w4, #3
    mov w5, w26
    bl _render_fill_rect
    b .Ldock_draw_icon

.Ldock_not_active:
    cbz w25, .Ldock_normal
    // Hovered button
    mov x0, x21
    sub w1, w23, #1
    mov w2, #703
    mov w3, #50
    mov w4, #50
    LOAD_U32 w5, 0xFF94A3B8
    bl _render_fill_rect

    mov x0, x21
    mov w1, w23
    mov w2, #704
    mov w3, #48
    mov w4, #48
    LOAD_U32 w5, 0xFF2D3B4E
    bl _render_fill_rect
    b .Ldock_draw_icon

.Ldock_normal:
    mov x0, x21
    sub w1, w23, #1
    mov w2, #703
    mov w3, #50
    mov w4, #50
    LOAD_U32 w5, 0xFF2A3647
    bl _render_fill_rect

    mov x0, x21
    mov w1, w23
    mov w2, #704
    mov w3, #48
    mov w4, #48
    LOAD_U32 w5, 0xFF1E293B
    bl _render_fill_rect

.Ldock_draw_icon:
    mov w4, w22
    cmp w22, #8
    b.ne 4f
    ldr w10, [x20, #ENG_RIDE_MODE]
    mov w11, #12                        // Exit Ride icon
    cmp w10, #0
    csel w4, w11, w4, ne
    b 5f
4:
    cmp w22, #10
    b.ne 5f
    ldr w10, [x20, #ENG_PAUSED]
    mov w11, #13                        // Play icon
    cmp w10, #0
    csel w4, w11, w4, ne
5:
    orr w10, w24, w25
    LOAD_U32 w5, 0xFFFFFFFF
    cmp w10, #0
    csel w5, w5, w26, ne
    mov x0, x21
    add w1, w23, #12
    mov w2, #715
    mov w3, #3
    bl _render_draw_icon8x8

    add w22, w22, #1
    cmp w22, #12
    b.lt .Ldock_loop

    // 4) Hover Tooltip Banner at y = 664
    ldr w22, [x20, #ENG_UI_HOVER]
    cmp w22, #0
    b.lt .Lhud_done
    cmp w22, #12
    b.ge .Lhud_done

    adrp x12, k_dock_tip_ptrs@PAGE
    add x12, x12, k_dock_tip_ptrs@PAGEOFF
    ldr x23, [x12, w22, uxtw #3]
    cmp w22, #8
    b.ne 6f
    ldr w10, [x20, #ENG_RIDE_MODE]
    cbz w10, 7f
    adrp x23, k_tip_8x@PAGE
    add x23, x23, k_tip_8x@PAGEOFF
    b 7f
6:
    cmp w22, #10
    b.ne 7f
    ldr w10, [x20, #ENG_PAUSED]
    cbz w10, 7f
    adrp x23, k_tip_10p@PAGE
    add x23, x23, k_tip_10p@PAGEOFF
7:
    mov w24, #0                         // strlen
8:
    ldrb w10, [x23, w24, uxtw]
    cbz w10, 9f
    add w24, w24, #1
    b 8b
9:
    lsl w25, w24, #3
    add w25, w25, #18                   // tw = len * 8 + 18
    mov w11, #56
    mul w10, w22, w11
    add w10, w10, #204                  // button center x = 180 + i*56 + 24
    lsr w11, w25, #1
    sub w26, w10, w11                   // tx
    mov w10, #168
    cmp w26, w10
    csel w26, w10, w26, lt
    mov w10, #856
    sub w10, w10, w25
    cmp w26, w10
    csel w26, w10, w26, gt

    mov x0, x21
    sub w1, w26, #1
    mov w2, #663
    add w3, w25, #2
    mov w4, #26
    LOAD_U32 w5, 0xFF64748B
    bl _render_fill_rect

    mov x0, x21
    mov w1, w26
    mov w2, #664
    mov w3, w25
    mov w4, #24
    LOAD_U32 w5, 0xFF0F172A
    bl _render_fill_rect

    mov x0, x21
    add w1, w26, #10
    mov w2, #671
    mov w3, #2
    mov x4, x23
    LOAD_U32 w5, 0xFFF8FAFC
    bl _render_draw_text

.Lhud_done:
    ldp x25, x26, [sp, #64]
    ldp x23, x24, [sp, #48]
    ldp x21, x22, [sp, #32]
    ldp x19, x20, [sp, #16]
    ldp x29, x30, [sp, #0]
    add sp, sp, #112
    ret

// ===========================================================================
// MODERN VISUAL EFFECTS: Constants, PBR Lighting, Shadows, Water, Post-FX
// ===========================================================================
.section __TEXT,__const
.p2align 4
k_ride_pill_cols:
    .long 0xFF2C3646, 0xFFEF4444, 0xFF0EA5E9, 0xFFF59E0B, 0xFFF97316, 0xFFA855F7
k_ride_glyphs:
    // F, R, 1, 2, 3, 4, 5
    .long 0x79E4, 0x6BAD, 0x2C97, 0x73E7, 0x73CF, 0x5BC9, 0x79CF

.p2align 4
k_cloud_consts:
    .float 0.25, 220.0, 1240.0, 0.0008064516, 100.0, 0.55, 256.0, 0.0

.p2align 4
k_clouds:
    // base_x (f32), cy (i32), rx (i32), ry (i32)
    .float 110.0
    .long 88, 95, 24
    .float 185.0
    .long 76, 75, 26
    .float 420.0
    .long 118, 115, 22
    .float 505.0
    .long 106, 80, 24
    .float 740.0
    .long 76, 105, 24
    .float 825.0
    .long 92, 85, 22
    .float 965.0
    .long 136, 90, 20

.p2align 4
k_sun_consts:
    .float 0.10, 512.0, 384.0, 150.0, 22500.0, 16.0, 0.006666667, 130.0
    .float 96.0, 46.0, 0.5, 0.0

.p2align 4
k_hemi_shade:
    // B_amb, B_sun, G_amb, G_sun, R_amb, R_sun
    .float 0.45, 0.62, 0.38, 0.72, 0.34, 0.76

.p2align 4
k_tex_pbr:
    .float 0.36, 0.58, 256.0, 0.22

.p2align 4
k_pbr_consts:
    // 0: 0.5, 4: 165.0
    // 8: b_gnd(0.20), 12: b_sky(0.34), 16: b_sun(0.64), 20: sp_b(0.82)
    // 24: g_gnd(0.24), 28: g_sky(0.19), 32: g_sun(0.75), 36: sp_g(0.94)
    // 40: r_gnd(0.26), 44: r_sky(0.10), 48: r_sun(0.80), 52: sp_r(1.00)
    .float 0.5, 165.0
    .float 0.20, 0.34, 0.64, 0.82
    .float 0.24, 0.19, 0.75, 0.94
    .float 0.26, 0.10, 0.80, 1.00

.text
.p2align 2

// ---------------------------------------------------------------------------
// uint32_t _render_shade_color_pbr(uint32_t argb [w0], float ndotl [s0], float ny [s1], float spec [s2]) -> w0
// Hemisphere sky/ground ambient + warm directional sun + Blinn-Phong specular
// ---------------------------------------------------------------------------
.global _render_shade_color_pbr
_render_shade_color_pbr:
    fmov s7, wzr
    fmov s6, #1.0
    fmax s3, s0, s7
    fmin s3, s3, s6                     // diff = clamp(ndotl, 0, 1)

    adrp x1, k_pbr_consts@PAGE
    add x1, x1, k_pbr_consts@PAGEOFF
    ldr s4, [x1, #0]                    // 0.5
    fmadd s4, s1, s4, s4
    fmax s4, s4, s7
    fmin s4, s4, s6                     // hemi = clamp(ny*0.5 + 0.5, 0, 1)

    fmax s5, s2, s7
    fmin s5, s5, s6
    ldr s6, [x1, #4]                    // 165.0
    fmul s5, s5, s6                     // sp = clamp(spec, 0, 1) * 165.0

    and w2, w0, #0xFF                   // B
    ubfx w3, w0, #8, #8                 // G
    ubfx w4, w0, #16, #8                // R
    mov w5, #255

    // B
    ldr s6, [x1, #8]
    ldr s7, [x1, #12]
    fmadd s6, s4, s7, s6
    ldr s7, [x1, #16]
    fmadd s6, s3, s7, s6
    scvtf s7, w2
    fmul s6, s7, s6
    ldr s7, [x1, #20]
    fmadd s6, s5, s7, s6
    fcvtns w2, s6
    cmp w2, #0
    csel w2, wzr, w2, lt
    cmp w2, w5
    csel w2, w5, w2, gt

    // G
    ldr s6, [x1, #24]
    ldr s7, [x1, #28]
    fmadd s6, s4, s7, s6
    ldr s7, [x1, #32]
    fmadd s6, s3, s7, s6
    scvtf s7, w3
    fmul s6, s7, s6
    ldr s7, [x1, #36]
    fmadd s6, s5, s7, s6
    fcvtns w3, s6
    cmp w3, #0
    csel w3, wzr, w3, lt
    cmp w3, w5
    csel w3, w5, w3, gt

    // R
    ldr s6, [x1, #40]
    ldr s7, [x1, #44]
    fmadd s6, s4, s7, s6
    ldr s7, [x1, #48]
    fmadd s6, s3, s7, s6
    scvtf s7, w4
    fmul s6, s7, s6
    ldr s7, [x1, #52]
    fmadd s6, s5, s7, s6
    fcvtns w4, s6
    cmp w4, #0
    csel w4, wzr, w4, lt
    cmp w4, w5
    csel w4, w5, w4, gt

    movz w6, #0xFF00, lsl #16
    orr w0, w6, w4, lsl #16
    orr w0, w0, w3, lsl #8
    orr w0, w0, w2
    ret

// ===========================================================================
// STEP 3: PROJECTED GROUND SHADOWS
// ===========================================================================
.section __TEXT,__const
.p2align 4
k_shad_consts:
    // 0: 0.06(lift), 4: -0.0020(zmin), 8: 0.0250(zmax), 12: 0.001
    .float 0.06, -0.0020, 0.0250, 0.001

.p2align 4
k_hex_cos:
    .float 1.0, 0.5, -0.5, -1.0, -0.5, 0.5
k_hex_sin:
    .float 0.0, 0.8660254, 0.8660254, 0.0, -0.8660254, -0.8660254

.p2align 4
k_shad_static:
    // 0: station(23.0, 4.0, 19.3), 12: arch(24.5, 4.3, 30.8)
    .float 23.0, 4.0, 19.3
    .float 24.5, 4.3, 30.8
    // 24: misc floats: 0.48(track hw), 0.42(car lift), 0.45(car hw), 0.55(car hl), 2.4(kiosk h), 1.55(kiosk r)
    .float 0.48, 0.42, 0.45, 0.55, 2.4, 1.55
    // 48: ferris/car/vik/drop: 3.0(ferris hw), 0.5(ferris hl), 2.2(ferris base r), 3.2(car h), 2.9(car r), 3.1(vik L)
    .float 3.0, 0.5, 2.2, 3.2, 2.9, 3.1
    // 72: vik hw(2.3), vik hl(0.8), drop h(10.5), drop hw(0.55), drop br(1.5), tree h(2.6)
    .float 2.3, 0.8, 10.5, 0.55, 1.5, 2.6
    // 96: tree r(1.25), guest h(0.35), guest r(0.24), station hw(2.1), station hl(1.4), arch hw(1.8)
    .float 1.25, 0.35, 0.24, 2.1, 1.4, 1.8
    // 120: arch hl(0.45)
    .float 0.45

.text
.p2align 2

// ---------------------------------------------------------------------------
// int _render_project_shadow_pt(void *arena [x0], float wx [s0], float wy [s1], float wz [s2])
// Casts world point along -sun_dir onto terrain height + 0.06f, projects to screen.
// Returns w0=vis, s0=sx, s1=sy, s2=iz
// ---------------------------------------------------------------------------
_render_project_shadow_pt:
    stp x29, x30, [sp, #-64]!
    mov x29, sp
    stp x19, x20, [sp, #16]
    stp d8, d9, [sp, #32]
    stp d10, d11, [sp, #48]
    sub sp, sp, #32
    stp d12, d13, [sp, #0]
    stp d14, d15, [sp, #16]

    mov x19, x0
    fmov s8, s0
    fmov s9, s1
    fmov s10, s2

    add x1, x19, #OFF_ENGINE
    ldr s0, [x1, #ENG_SUN_X]
    ldr s1, [x1, #ENG_SUN_Y]
    ldr s2, [x1, #ENG_SUN_Z]
    fdiv s11, s0, s1                    // sx / sy
    fdiv s12, s2, s1                    // sz / sy

    mov x0, x19
    fmov s0, s8
    fmov s1, s10
    bl _math_terrain_height
    fsub s0, s9, s0
    fmov s1, wzr
    fmax s0, s0, s1                     // dy0
    fmsub s13, s0, s11, s8              // gx0
    fmsub s14, s0, s12, s10             // gz0

    mov x0, x19
    fmov s0, s13
    fmov s1, s14
    bl _math_terrain_height
    fsub s0, s9, s0
    fmov s1, wzr
    fmax s0, s0, s1                     // dy1
    fmsub s13, s0, s11, s8              // gx1
    fmsub s14, s0, s12, s10             // gz1

    mov x0, x19
    fmov s0, s13
    fmov s1, s14
    bl _math_terrain_height
    adrp x1, k_shad_consts@PAGE
    add x1, x1, k_shad_consts@PAGEOFF
    ldr s1, [x1, #0]                    // 0.06
    fadd s1, s0, s1                     // gy + 0.06
    fmov s0, s13
    fmov s2, s14
    mov x0, x19
    bl _math_project_point

    ldp d14, d15, [sp, #16]
    ldp d12, d13, [sp, #0]
    add sp, sp, #32
    ldp d10, d11, [sp, #48]
    ldp d8, d9, [sp, #32]
    ldp x19, x20, [sp, #16]
    ldp x29, x30, [sp], #64
    ret

// ---------------------------------------------------------------------------
// void _render_shadow_tri_screen(void *arena [x0], float *tri36 [x1])
// tri36: x0,y0,iz0, x1,y1,iz1, x2,y2,iz2
// Double-sided, Z-band terrain-only cool atmospheric shadow without double-darkening
// ---------------------------------------------------------------------------
_render_shadow_tri_screen:
    stp x29, x30, [sp, #-112]!
    mov x29, sp
    stp x19, x20, [sp, #16]
    stp x21, x22, [sp, #32]
    stp d8, d9, [sp, #48]
    stp d10, d11, [sp, #64]
    stp d12, d13, [sp, #80]
    stp d14, d15, [sp, #96]

    ldr s13, [x1, #0]                   // x0
    ldr s14, [x1, #4]                   // y0
    ldr s12, [x1, #8]                   // iz0
    ldr s15, [x1, #12]                  // x1
    ldr s24, [x1, #16]                  // y1
    ldr s16, [x1, #20]                  // iz1
    ldr s25, [x1, #24]                  // x2
    ldr s26, [x1, #28]                  // y2
    ldr s17, [x1, #32]                  // iz2

    fsub s18, s15, s13
    fsub s19, s24, s14
    fsub s20, s25, s13
    fsub s21, s26, s14
    fmul s22, s18, s21
    fmsub s22, s19, s20, s22            // area2

    fmov s0, wzr
    fcmp s22, s0
    b.ge .Lsh_pos_area
    // Swap v1 and v2 to make area2 positive
    fmov s0, s15
    fmov s15, s25
    fmov s25, s0
    fmov s0, s24
    fmov s24, s26
    fmov s26, s0
    fmov s0, s16
    fmov s16, s17
    fmov s17, s0
    fneg s22, s22
    fsub s18, s15, s13
    fsub s19, s24, s14
    fsub s20, s25, s13
    fsub s21, s26, s14

.Lsh_pos_area:
    adrp x2, k_min_area@PAGE
    add x2, x2, k_min_area@PAGEOFF
    ldr s23, [x2]
    fcmp s22, s23
    b.le .Lsh_done

    fmin s27, s13, s15
    fmin s27, s27, s25
    fmax s28, s13, s15
    fmax s28, s28, s25
    fmin s29, s14, s24
    fmin s29, s29, s26
    fmax s30, s14, s24
    fmax s30, s30, s26

    fmov s31, wzr
    fcmp s28, s31
    b.le .Lsh_done
    fcmp s30, s31
    b.le .Lsh_done
    LOAD_F32 s31, w2, 0x44800000
    fcmp s27, s31
    b.ge .Lsh_done
    LOAD_F32 s31, w2, 0x44400000
    fcmp s29, s31
    b.ge .Lsh_done

    adrp x2, k_max_clip@PAGE
    add x2, x2, k_max_clip@PAGEOFF
    ldp s31, s0, [x2]
    fcmp s27, s0
    b.lt .Lsh_done
    fcmp s29, s0
    b.lt .Lsh_done
    fcmp s28, s31
    b.gt .Lsh_done
    fcmp s30, s31
    b.gt .Lsh_done

    fmov s23, #1.0
    fdiv s22, s23, s22
    fsub s27, s16, s12
    fsub s28, s17, s12
    fmul s29, s27, s21
    fmsub s29, s28, s19, s29
    fmul s8, s29, s22                   // diz_dx
    fmul s29, s18, s28
    fmsub s29, s20, s27, s29
    fmul s9, s29, s22                   // diz_dy

    fmov s10, s13
    fmov s11, s14

    fcmp s14, s24
    b.le 1f
    fmov s16, s13
    fmov s13, s15
    fmov s15, s16
    fmov s16, s14
    fmov s14, s24
    fmov s24, s16
1:
    fcmp s24, s26
    b.le 2f
    fmov s16, s15
    fmov s15, s25
    fmov s25, s16
    fmov s16, s24
    fmov s24, s26
    fmov s26, s16
2:
    fcmp s14, s24
    b.le 3f
    fmov s16, s13
    fmov s13, s15
    fmov s15, s16
    fmov s16, s14
    fmov s14, s24
    fmov s24, s16
3:
    ADD_PAGE x19, x0, OFF_FB
    ADD_PAGE x20, x0, OFF_ZBUF
    adrp x2, k_shad_consts@PAGE
    add x2, x2, k_shad_consts@PAGEOFF
    ldr s30, [x2, #4]                   // zmin = -0.0020
    ldr s31, [x2, #8]                   // zmax =  0.0250

    fsub s16, s26, s14                  // dy02
    adrp x2, k_min_area@PAGE
    add x2, x2, k_min_area@PAGEOFF
    ldr s17, [x2]                       // 0.001
    fcmp s16, s17
    b.le .Lsh_done
    fsub s28, s25, s13
    fdiv s28, s28, s16                  // slope02

    adrp x2, k_half@PAGE
    add x2, x2, k_half@PAGEOFF
    ldr s27, [x2]                       // 0.5

    // --- Upper half: v0..v1 ---
    fsub s16, s24, s14
    fcmp s16, s17
    b.le .Lsh_lower_prep

    fsub s29, s15, s13
    fdiv s29, s29, s16                  // slope01

    fsub s16, s14, s27
    adrp x2, k_y_min_clamp@PAGE
    add x2, x2, k_y_min_clamp@PAGEOFF
    ldp s18, s19, [x2]
    fmax s16, s16, s18
    fmin s16, s16, s19
    fcvtps w2, s16
    cmp w2, #0
    csel w2, wzr, w2, lt

    fsub s16, s24, s27
    fmax s16, s16, s18
    fmin s16, s16, s19
    fcvtps w3, s16
    sub w3, w3, #1
    mov w0, #767
    cmp w3, w0
    csel w3, w0, w3, gt
    cmp w2, w3
    b.gt .Lsh_lower_prep

.Lsh_upper_y:
    scvtf s16, w2
    fadd s16, s16, s27
    fsub s17, s16, s14
    fmadd s18, s17, s28, s13            // xa
    fmadd s19, s17, s29, s13            // xb
    fcmp s18, s19
    fcsel s20, s18, s19, le
    fcsel s21, s19, s18, le

    fsub s20, s20, s27
    adrp x1, k_x_min_clamp@PAGE
    add x1, x1, k_x_min_clamp@PAGEOFF
    ldp s22, s23, [x1]
    fmax s20, s20, s22
    fmin s20, s20, s23
    fcvtps w4, s20
    cmp w4, #0
    csel w4, wzr, w4, lt

    fsub s21, s21, s27
    fmax s21, s21, s22
    fmin s21, s21, s23
    fcvtps w5, s21
    sub w5, w5, #1
    mov w0, #1023
    cmp w5, w0
    csel w5, w0, w5, gt
    cmp w4, w5
    b.gt .Lsh_upper_next

    sub w6, w5, w4
    add w6, w6, #1

    fsub s16, s16, s11
    scvtf s19, w4
    fadd s19, s19, s27
    fsub s19, s19, s10
    fmadd s18, s16, s9, s12
    fmadd s18, s19, s8, s18

    lsl w7, w2, #10
    add w7, w7, w4
    add x8, x19, w7, uxtw #2
    add x9, x20, w7, uxtw #2

.Lsh_upper_px:
    ldr s19, [x9]
    fmov s20, wzr
    fcmp s19, s20
    b.le 4f
    fsub s20, s18, s19
    fcmp s20, s30
    b.lt 4f
    fcmp s20, s31
    b.gt 4f
    ldr w10, [x8]
    lsr w11, w10, #24
    cmp w11, #0xFF
    b.ne 4f
    and w11, w10, #0xFF
    mov w14, #184
    mul w11, w11, w14
    lsr w11, w11, #8
    ubfx w12, w10, #8, #8
    mov w14, #159
    mul w12, w12, w14
    lsr w12, w12, #8
    ubfx w13, w10, #16, #8
    mov w14, #150
    mul w13, w13, w14
    lsr w13, w13, #8
    movz w14, #0xFE00, lsl #16
    orr w14, w14, w13, lsl #16
    orr w14, w14, w12, lsl #8
    orr w14, w14, w11
    str w14, [x8]
4:
    add x9, x9, #4
    add x8, x8, #4
    fadd s18, s18, s8
    subs w6, w6, #1
    b.ne .Lsh_upper_px

.Lsh_upper_next:
    add w2, w2, #1
    cmp w2, w3
    b.le .Lsh_upper_y

    // --- Lower half: v1..v2 ---
.Lsh_lower_prep:
    fsub s16, s26, s24
    adrp x2, k_min_area@PAGE
    add x2, x2, k_min_area@PAGEOFF
    ldr s17, [x2]
    fcmp s16, s17
    b.le .Lsh_done

    fsub s29, s25, s15
    fdiv s29, s29, s16

    fsub s16, s24, s27
    adrp x2, k_y_min_clamp@PAGE
    add x2, x2, k_y_min_clamp@PAGEOFF
    ldp s18, s19, [x2]
    fmax s16, s16, s18
    fmin s16, s16, s19
    fcvtps w2, s16
    cmp w2, #0
    csel w2, wzr, w2, lt

    fsub s16, s26, s27
    fmax s16, s16, s18
    fmin s16, s16, s19
    fcvtps w3, s16
    sub w3, w3, #1
    mov w0, #767
    cmp w3, w0
    csel w3, w0, w3, gt
    cmp w2, w3
    b.gt .Lsh_done

.Lsh_lower_y:
    scvtf s16, w2
    fadd s16, s16, s27
    fsub s17, s16, s14
    fmadd s18, s17, s28, s13
    fsub s17, s16, s24
    fmadd s19, s17, s29, s15
    fcmp s18, s19
    fcsel s20, s18, s19, le
    fcsel s21, s19, s18, le

    fsub s20, s20, s27
    adrp x1, k_x_min_clamp@PAGE
    add x1, x1, k_x_min_clamp@PAGEOFF
    ldp s22, s23, [x1]
    fmax s20, s20, s22
    fmin s20, s20, s23
    fcvtps w4, s20
    cmp w4, #0
    csel w4, wzr, w4, lt

    fsub s21, s21, s27
    fmax s21, s21, s22
    fmin s21, s21, s23
    fcvtps w5, s21
    sub w5, w5, #1
    mov w0, #1023
    cmp w5, w0
    csel w5, w0, w5, gt
    cmp w4, w5
    b.gt .Lsh_lower_next

    sub w6, w5, w4
    add w6, w6, #1

    fsub s16, s16, s11
    scvtf s19, w4
    fadd s19, s19, s27
    fsub s19, s19, s10
    fmadd s18, s16, s9, s12
    fmadd s18, s19, s8, s18

    lsl w7, w2, #10
    add w7, w7, w4
    add x8, x19, w7, uxtw #2
    add x9, x20, w7, uxtw #2

.Lsh_lower_px:
    ldr s19, [x9]
    fmov s20, wzr
    fcmp s19, s20
    b.le 4f
    fsub s20, s18, s19
    fcmp s20, s30
    b.lt 4f
    fcmp s20, s31
    b.gt 4f
    ldr w10, [x8]
    lsr w11, w10, #24
    cmp w11, #0xFF
    b.ne 4f
    and w11, w10, #0xFF
    mov w14, #184
    mul w11, w11, w14
    lsr w11, w11, #8
    ubfx w12, w10, #8, #8
    mov w14, #159
    mul w12, w12, w14
    lsr w12, w12, #8
    ubfx w13, w10, #16, #8
    mov w14, #150
    mul w13, w13, w14
    lsr w13, w13, #8
    movz w14, #0xFE00, lsl #16
    orr w14, w14, w13, lsl #16
    orr w14, w14, w12, lsl #8
    orr w14, w14, w11
    str w14, [x8]
4:
    add x9, x9, #4
    add x8, x8, #4
    fadd s18, s18, s8
    subs w6, w6, #1
    b.ne .Lsh_lower_px

.Lsh_lower_next:
    add w2, w2, #1
    cmp w2, w3
    b.le .Lsh_lower_y

.Lsh_done:
    ldp d14, d15, [sp, #96]
    ldp d12, d13, [sp, #80]
    ldp d10, d11, [sp, #64]
    ldp d8, d9, [sp, #48]
    ldp x21, x22, [sp, #32]
    ldp x19, x20, [sp, #16]
    ldp x29, x30, [sp], #112
    ret

// ---------------------------------------------------------------------------
// void _render_shadow_quad(void *arena [x0], float *pts48 [x1])
// Projects 4 world points (P0..P3, 12B each) along -sun_dir and rasterizes 2 tris
// ---------------------------------------------------------------------------
_render_shadow_quad:
    stp x29, x30, [sp, #-48]!
    mov x29, sp
    stp x19, x20, [sp, #16]
    stp x21, x22, [sp, #32]
    sub sp, sp, #96

    mov x19, x0
    mov x20, x1
    mov w21, #0
    mov w22, #0
.Lsq_proj:
    mov w0, #12
    mul w1, w22, w0
    add x2, x20, w1, uxtw
    ldr s0, [x2, #0]
    ldr s1, [x2, #4]
    ldr s2, [x2, #8]
    mov x0, x19
    bl _render_project_shadow_pt
    cbz w0, .Lsq_next_p
    mov w1, #1
    lsl w1, w1, w22
    orr w21, w21, w1
    mov w0, #12
    mul w1, w22, w0
    add x2, sp, w1, uxtw
    str s0, [x2, #0]
    str s1, [x2, #4]
    str s2, [x2, #8]
.Lsq_next_p:
    add w22, w22, #1
    cmp w22, #4
    b.lt .Lsq_proj

    and w0, w21, #7
    cmp w0, #7
    b.ne .Lsq_tri2
    ldr s0, [sp, #0]
    ldr s1, [sp, #4]
    ldr s2, [sp, #8]
    str s0, [sp, #48 + 0]
    str s1, [sp, #48 + 4]
    str s2, [sp, #48 + 8]
    ldr s0, [sp, #12]
    ldr s1, [sp, #16]
    ldr s2, [sp, #20]
    str s0, [sp, #48 + 12]
    str s1, [sp, #48 + 16]
    str s2, [sp, #48 + 20]
    ldr s0, [sp, #24]
    ldr s1, [sp, #28]
    ldr s2, [sp, #32]
    str s0, [sp, #48 + 24]
    str s1, [sp, #48 + 28]
    str s2, [sp, #48 + 32]
    mov x0, x19
    add x1, sp, #48
    bl _render_shadow_tri_screen

.Lsq_tri2:
    mov w0, #13
    and w0, w21, w0
    cmp w0, #13
    b.ne .Lsq_done
    ldr s0, [sp, #0]
    ldr s1, [sp, #4]
    ldr s2, [sp, #8]
    str s0, [sp, #48 + 0]
    str s1, [sp, #48 + 4]
    str s2, [sp, #48 + 8]
    ldr s0, [sp, #24]
    ldr s1, [sp, #28]
    ldr s2, [sp, #32]
    str s0, [sp, #48 + 12]
    str s1, [sp, #48 + 16]
    str s2, [sp, #48 + 20]
    ldr s0, [sp, #36]
    ldr s1, [sp, #40]
    ldr s2, [sp, #44]
    str s0, [sp, #48 + 24]
    str s1, [sp, #48 + 28]
    str s2, [sp, #48 + 32]
    mov x0, x19
    add x1, sp, #48
    bl _render_shadow_tri_screen

.Lsq_done:
    add sp, sp, #96
    ldp x21, x22, [sp, #32]
    ldp x19, x20, [sp, #16]
    ldp x29, x30, [sp], #48
    ret

// ---------------------------------------------------------------------------
// void _render_shadow_disc(void *arena [x0], float cx [s0], float cy [s1], float cz [s2], float r [s3])
// ---------------------------------------------------------------------------
_render_shadow_disc:
    stp x29, x30, [sp, #-64]!
    mov x29, sp
    stp x19, x20, [sp, #16]
    stp x21, x22, [sp, #32]
    stp d8, d9, [sp, #48]
    sub sp, sp, #160
    stp d10, d11, [sp, #0]

    mov x19, x0
    fmov s8, s0
    fmov s9, s1
    fmov s10, s2
    fmov s11, s3

    mov x0, x19
    bl _render_project_shadow_pt
    cbz w0, .Lsd_done
    str s0, [sp, #16 + 0]
    str s1, [sp, #16 + 4]
    str s2, [sp, #16 + 8]

    adrp x20, k_hex_cos@PAGE
    add x20, x20, k_hex_cos@PAGEOFF
    adrp x21, k_hex_sin@PAGE
    add x21, x21, k_hex_sin@PAGEOFF
    mov w22, #0
.Lsd_rim:
    ldr s0, [x20, w22, uxtw #2]
    ldr s2, [x21, w22, uxtw #2]
    fmadd s0, s0, s11, s8
    fmov s1, s9
    fmadd s2, s2, s11, s10
    mov x0, x19
    bl _render_project_shadow_pt
    cbz w0, .Lsd_done
    add w1, w22, #1
    mov w2, #12
    mul w1, w1, w2
    add x2, sp, #16
    add x2, x2, w1, uxtw
    str s0, [x2, #0]
    str s1, [x2, #4]
    str s2, [x2, #8]
    add w22, w22, #1
    cmp w22, #6
    b.lt .Lsd_rim

    mov w22, #0
.Lsd_fan:
    ldr s0, [sp, #16 + 0]
    ldr s1, [sp, #16 + 4]
    ldr s2, [sp, #16 + 8]
    str s0, [sp, #100 + 0]
    str s1, [sp, #100 + 4]
    str s2, [sp, #100 + 8]

    add w1, w22, #1
    mov w2, #12
    mul w1, w1, w2
    add x2, sp, #16
    add x2, x2, w1, uxtw
    ldr s0, [x2, #0]
    ldr s1, [x2, #4]
    ldr s2, [x2, #8]
    str s0, [sp, #100 + 12]
    str s1, [sp, #100 + 16]
    str s2, [sp, #100 + 20]

    add w1, w22, #1
    cmp w1, #6
    csel w1, wzr, w1, ge
    add w1, w1, #1
    mov w2, #12
    mul w1, w1, w2
    add x2, sp, #16
    add x2, x2, w1, uxtw
    ldr s0, [x2, #0]
    ldr s1, [x2, #4]
    ldr s2, [x2, #8]
    str s0, [sp, #100 + 24]
    str s1, [sp, #100 + 28]
    str s2, [sp, #100 + 32]

    mov x0, x19
    add x1, sp, #100
    bl _render_shadow_tri_screen

    add w22, w22, #1
    cmp w22, #6
    b.lt .Lsd_fan

.Lsd_done:
    ldp d10, d11, [sp, #0]
    add sp, sp, #160
    ldp d8, d9, [sp, #48]
    ldp x21, x22, [sp, #32]
    ldp x19, x20, [sp, #16]
    ldp x29, x30, [sp], #64
    ret

// ---------------------------------------------------------------------------
// void _render_shadows(void *arena [x0])
// ---------------------------------------------------------------------------
.global _render_shadows
_render_shadows:
    stp x29, x30, [sp, #-112]!
    mov x29, sp
    stp x19, x20, [sp, #16]
    stp x21, x22, [sp, #32]
    stp x23, x24, [sp, #48]
    stp x25, x26, [sp, #64]
    stp x27, x28, [sp, #80]
    stp d8, d9, [sp, #96]
    sub sp, sp, #96
    stp d10, d11, [sp, #0]
    stp d12, d13, [sp, #16]
    // [sp, #32..#79] = quad48

    mov x19, x0
    add x20, x19, #OFF_ENGINE
    adrp x28, k_shad_static@PAGE
    add x28, x28, k_shad_static@PAGEOFF

    // 1) Coaster Track (step 2 over ENG_NSEGS)
    ldr w21, [x20, #ENG_NSEGS]
    cmp w21, #4
    b.lt .Lrs_train
    ADD_PAGE x22, x19, OFF_TRACK_SEGS
    ldr s8, [x28, #24]                  // 0.48
    mov w23, #0
.Lrs_track_loop:
    add w24, w23, #2
    cmp w24, w21
    b.lt 1f
    sub w24, w24, w21
1:
    lsl w0, w23, #6
    add x1, x22, w0, uxtw
    lsl w0, w24, #6
    add x2, x22, w0, uxtw

    ldr s0, [x1, #0]
    ldr s1, [x1, #4]
    ldr s2, [x1, #8]
    ldr s3, [x1, #0x18]
    ldr s4, [x1, #0x1C]
    ldr s5, [x1, #0x20]
    fmsub s6, s3, s8, s0
    fmsub s7, s4, s8, s1
    fmsub s9, s5, s8, s2
    str s6, [sp, #32 + 0]
    str s7, [sp, #32 + 4]
    str s9, [sp, #32 + 8]
    fmadd s6, s3, s8, s0
    fmadd s7, s4, s8, s1
    fmadd s9, s5, s8, s2
    str s6, [sp, #32 + 12]
    str s7, [sp, #32 + 16]
    str s9, [sp, #32 + 20]

    ldr s0, [x2, #0]
    ldr s1, [x2, #4]
    ldr s2, [x2, #8]
    ldr s3, [x2, #0x18]
    ldr s4, [x2, #0x1C]
    ldr s5, [x2, #0x20]
    fmadd s6, s3, s8, s0
    fmadd s7, s4, s8, s1
    fmadd s9, s5, s8, s2
    str s6, [sp, #32 + 24]
    str s7, [sp, #32 + 28]
    str s9, [sp, #32 + 32]
    fmsub s6, s3, s8, s0
    fmsub s7, s4, s8, s1
    fmsub s9, s5, s8, s2
    str s6, [sp, #32 + 36]
    str s7, [sp, #32 + 40]
    str s9, [sp, #32 + 44]

    mov x0, x19
    add x1, sp, #32
    bl _render_shadow_quad

    add w23, w23, #2
    cmp w23, w21
    b.lt .Lrs_track_loop

    // 2) Coaster Train (5 cars)
.Lrs_train:
    ADD_PAGE x21, x19, OFF_TRAIN
    add x21, x21, #0x20
    ldr s8, [x28, #28]                  // 0.42
    ldr s9, [x28, #32]                  // 0.45
    ldr s10, [x28, #36]                 // 0.55
    mov w22, #0
.Lrs_car_loop:
    lsl w0, w22, #6
    add x1, x21, w0, uxtw
    ldr s0, [x1, #0]
    ldr s1, [x1, #4]
    ldr s2, [x1, #8]
    fadd s1, s1, s8
    ldr s3, [x1, #0x0C]
    ldr s4, [x1, #0x10]
    ldr s5, [x1, #0x14]
    ldr s6, [x1, #0x18]
    ldr s7, [x1, #0x1C]
    ldr s11, [x1, #0x20]

    fmsub s12, s6, s9, s0
    fmsub s12, s3, s10, s12
    fmsub s13, s7, s9, s1
    fmsub s13, s4, s10, s13
    fmsub s14, s11, s9, s2
    fmsub s14, s5, s10, s14
    str s12, [sp, #32 + 0]
    str s13, [sp, #32 + 4]
    str s14, [sp, #32 + 8]

    fmadd s12, s6, s9, s0
    fmsub s12, s3, s10, s12
    fmadd s13, s7, s9, s1
    fmsub s13, s4, s10, s13
    fmadd s14, s11, s9, s2
    fmsub s14, s5, s10, s14
    str s12, [sp, #32 + 12]
    str s13, [sp, #32 + 16]
    str s14, [sp, #32 + 20]

    fmadd s12, s6, s9, s0
    fmadd s12, s3, s10, s12
    fmadd s13, s7, s9, s1
    fmadd s13, s4, s10, s13
    fmadd s14, s11, s9, s2
    fmadd s14, s5, s10, s14
    str s12, [sp, #32 + 24]
    str s13, [sp, #32 + 28]
    str s14, [sp, #32 + 32]

    fmsub s12, s6, s9, s0
    fmadd s12, s3, s10, s12
    fmsub s13, s7, s9, s1
    fmadd s13, s4, s10, s13
    fmsub s14, s11, s9, s2
    fmadd s14, s5, s10, s14
    str s12, [sp, #32 + 36]
    str s13, [sp, #32 + 40]
    str s14, [sp, #32 + 44]

    mov x0, x19
    add x1, sp, #32
    bl _render_shadow_quad

    add w22, w22, #1
    cmp w22, #5
    b.lt .Lrs_car_loop

    // 3) Station roof shadow
    ldr s0, [x28, #0]
    ldr s1, [x28, #4]
    ldr s2, [x28, #8]
    ldr s3, [x28, #108]
    ldr s4, [x28, #112]
    fsub s5, s0, s3
    fadd s6, s0, s3
    fsub s7, s2, s4
    fadd s8, s2, s4
    str s5, [sp, #32 + 0]
    str s1, [sp, #32 + 4]
    str s7, [sp, #32 + 8]
    str s6, [sp, #32 + 12]
    str s1, [sp, #32 + 16]
    str s7, [sp, #32 + 20]
    str s6, [sp, #32 + 24]
    str s1, [sp, #32 + 28]
    str s8, [sp, #32 + 32]
    str s5, [sp, #32 + 36]
    str s1, [sp, #32 + 40]
    str s8, [sp, #32 + 44]
    mov x0, x19
    add x1, sp, #32
    bl _render_shadow_quad

    // 4) Entrance Arch shadow
    ldr s0, [x28, #12]
    ldr s1, [x28, #16]
    ldr s2, [x28, #20]
    ldr s3, [x28, #116]
    ldr s4, [x28, #120]
    fsub s5, s0, s3
    fadd s6, s0, s3
    fsub s7, s2, s4
    fadd s8, s2, s4
    str s5, [sp, #32 + 0]
    str s1, [sp, #32 + 4]
    str s7, [sp, #32 + 8]
    str s6, [sp, #32 + 12]
    str s1, [sp, #32 + 16]
    str s7, [sp, #32 + 20]
    str s6, [sp, #32 + 24]
    str s1, [sp, #32 + 28]
    str s8, [sp, #32 + 32]
    str s5, [sp, #32 + 36]
    str s1, [sp, #32 + 40]
    str s8, [sp, #32 + 44]
    mov x0, x19
    add x1, sp, #32
    bl _render_shadow_quad

    // 5) 3 Kiosks
    adrp x21, k_kiosks@PAGE
    add x21, x21, k_kiosks@PAGEOFF
    mov w22, #0
.Lrs_kiosk_loop:
    mov w0, #24
    mul w1, w22, w0
    add x2, x21, w1, uxtw
    ldr s8, [x2, #0]
    ldr s9, [x2, #4]
    mov x0, x19
    fmov s0, s8
    fmov s1, s9
    bl _math_terrain_height
    ldr s1, [x28, #40]
    fadd s1, s0, s1
    fmov s0, s8
    fmov s2, s9
    ldr s3, [x28, #44]
    mov x0, x19
    bl _render_shadow_disc
    add w22, w22, #1
    cmp w22, #3
    b.lt .Lrs_kiosk_loop

    // 6) Ferris Wheel
    adrp x21, k_ferris_x@PAGE
    add x21, x21, k_ferris_x@PAGEOFF
    ldr s8, [x21]
    adrp x21, k_ferris_z@PAGE
    add x21, x21, k_ferris_z@PAGEOFF
    ldr s9, [x21]
    mov x0, x19
    fmov s0, s8
    fmov s1, s9
    bl _math_terrain_height
    fmov s10, s0
    adrp x21, k_ferris_hub_y@PAGE
    add x21, x21, k_ferris_hub_y@PAGEOFF
    ldr s1, [x21]
    fadd s11, s10, s1

    adrp x21, k_ferris_c@PAGE
    add x21, x21, k_ferris_c@PAGEOFF
    ldr s12, [x21]
    adrp x21, k_ferris_s@PAGE
    add x21, x21, k_ferris_s@PAGEOFF
    ldr s13, [x21]
    fmov s0, #1.5
    fadd s1, s11, s0
    ldr s2, [x28, #48]
    ldr s3, [x28, #52]
    fmul s4, s12, s2
    fneg s5, s13
    fmul s5, s5, s2
    fmul s6, s13, s3
    fmul s7, s12, s3

    fsub s0, s8, s4
    fsub s0, s0, s6
    str s0, [sp, #32 + 0]
    str s1, [sp, #32 + 4]
    fsub s0, s9, s5
    fsub s0, s0, s7
    str s0, [sp, #32 + 8]

    fadd s0, s8, s4
    fsub s0, s0, s6
    str s0, [sp, #32 + 12]
    str s1, [sp, #32 + 16]
    fadd s0, s9, s5
    fsub s0, s0, s7
    str s0, [sp, #32 + 20]

    fadd s0, s8, s4
    fadd s0, s0, s6
    str s0, [sp, #32 + 24]
    str s1, [sp, #32 + 28]
    fadd s0, s9, s5
    fadd s0, s0, s7
    str s0, [sp, #32 + 32]

    fsub s0, s8, s4
    fadd s0, s0, s6
    str s0, [sp, #32 + 36]
    str s1, [sp, #32 + 40]
    fsub s0, s9, s5
    fadd s0, s0, s7
    str s0, [sp, #32 + 44]

    mov x0, x19
    add x1, sp, #32
    bl _render_shadow_quad

    fmov s0, #1.0
    fadd s1, s10, s0
    fmov s0, s8
    fmov s2, s9
    ldr s3, [x28, #56]
    mov x0, x19
    bl _render_shadow_disc

    // 7) Carousel
    adrp x21, k_car_x@PAGE
    add x21, x21, k_car_x@PAGEOFF
    ldr s8, [x21]
    adrp x21, k_car_z@PAGE
    add x21, x21, k_car_z@PAGEOFF
    ldr s9, [x21]
    mov x0, x19
    fmov s0, s8
    fmov s1, s9
    bl _math_terrain_height
    ldr s1, [x28, #60]
    fadd s1, s0, s1
    fmov s0, s8
    fmov s2, s9
    ldr s3, [x28, #64]
    mov x0, x19
    bl _render_shadow_disc

    // 8) Swinging Viking Ship
    adrp x21, k_vik_x@PAGE
    add x21, x21, k_vik_x@PAGEOFF
    ldr s8, [x21]
    adrp x21, k_vik_z@PAGE
    add x21, x21, k_vik_z@PAGEOFF
    ldr s9, [x21]
    mov x0, x19
    fmov s0, s8
    fmov s1, s9
    bl _math_terrain_height
    adrp x21, k_vik_piv_y@PAGE
    add x21, x21, k_vik_piv_y@PAGEOFF
    ldr s1, [x21]
    fadd s10, s0, s1

    ldr w0, [x20, #ENG_TICKS]
    scvtf s0, w0
    adrp x21, k_vik_spd@PAGE
    add x21, x21, k_vik_spd@PAGEOFF
    ldr s1, [x21]
    fmul s0, s0, s1
    mov x0, x19
    bl _math_sin_f
    adrp x21, k_vik_amp@PAGE
    add x21, x21, k_vik_amp@PAGEOFF
    ldr s1, [x21]
    fmul s11, s0, s1

    fmov s0, s11
    mov x0, x19
    bl _math_sin_f
    fmov s12, s0
    fmov s0, s11
    mov x0, x19
    bl _math_cos_f
    fmov s13, s0

    ldr s1, [x28, #68]
    fmadd s0, s12, s1, s8
    fmsub s1, s13, s1, s10
    ldr s2, [x28, #72]
    ldr s3, [x28, #76]
    fsub s4, s0, s2
    fadd s5, s0, s2
    fsub s6, s9, s3
    fadd s7, s9, s3
    str s4, [sp, #32 + 0]
    str s1, [sp, #32 + 4]
    str s6, [sp, #32 + 8]
    str s5, [sp, #32 + 12]
    str s1, [sp, #32 + 16]
    str s6, [sp, #32 + 20]
    str s5, [sp, #32 + 24]
    str s1, [sp, #32 + 28]
    str s7, [sp, #32 + 32]
    str s4, [sp, #32 + 36]
    str s1, [sp, #32 + 40]
    str s7, [sp, #32 + 44]
    mov x0, x19
    add x1, sp, #32
    bl _render_shadow_quad

    // 9) Gyro Drop Tower
    adrp x21, k_drp_x@PAGE
    add x21, x21, k_drp_x@PAGEOFF
    ldr s8, [x21]
    adrp x21, k_drp_z@PAGE
    add x21, x21, k_drp_z@PAGEOFF
    ldr s9, [x21]
    mov x0, x19
    fmov s0, s8
    fmov s1, s9
    bl _math_terrain_height
    fmov s10, s0
    ldr s1, [x28, #80]
    fadd s11, s10, s1
    ldr s2, [x28, #84]
    fsub s3, s8, s2
    fadd s4, s8, s2
    str s3, [sp, #32 + 0]
    str s10, [sp, #32 + 4]
    str s9, [sp, #32 + 8]
    str s4, [sp, #32 + 12]
    str s10, [sp, #32 + 16]
    str s9, [sp, #32 + 20]
    str s4, [sp, #32 + 24]
    str s11, [sp, #32 + 28]
    str s9, [sp, #32 + 32]
    str s3, [sp, #32 + 36]
    str s11, [sp, #32 + 40]
    str s9, [sp, #32 + 44]
    mov x0, x19
    add x1, sp, #32
    bl _render_shadow_quad

    fmov s0, #1.0
    fadd s1, s10, s0
    fmov s0, s8
    fmov s2, s9
    ldr s3, [x28, #88]
    mov x0, x19
    bl _render_shadow_disc

    // 10) 32 Trees
    adrp x21, k_trees@PAGE
    add x21, x21, k_trees@PAGEOFF
    mov w22, #0
.Lrs_tree_loop:
    lsl w0, w22, #4
    add x1, x21, w0, uxtw
    ldr s8, [x1, #0]
    ldr s9, [x1, #4]
    ldr s10, [x1, #8]
    mov x0, x19
    fmov s0, s8
    fmov s1, s9
    bl _math_terrain_height
    ldr s1, [x28, #92]
    fmadd s1, s10, s1, s0
    ldr s3, [x28, #96]
    fmul s3, s10, s3
    fmov s0, s8
    fmov s2, s9
    mov x0, x19
    bl _render_shadow_disc
    add w22, w22, #1
    cmp w22, #32
    b.lt .Lrs_tree_loop

    // 11) Non-riding guest foot contact shadows
    ADD_PAGE x21, x19, OFF_GUESTS
    ldr s8, [x28, #100]
    ldr s9, [x28, #104]
    mov w22, #0
.Lrs_guest_loop:
    add x1, x21, #0x7000
    ldr w0, [x1, w22, uxtw #2]
    cmp w0, #3
    b.eq .Lrs_g_next

    ldr s0, [x21, w22, uxtw #2]
    add x1, x21, #0x2000
    ldr s1, [x1, w22, uxtw #2]
    add x2, x21, #0x1000
    ldr s2, [x2, w22, uxtw #2]
    fadd s1, s1, s8

    fsub s3, s0, s9
    str s3, [sp, #32 + 0]
    str s1, [sp, #32 + 4]
    str s2, [sp, #32 + 8]

    str s0, [sp, #32 + 12]
    str s1, [sp, #32 + 16]
    fsub s3, s2, s9
    str s3, [sp, #32 + 20]

    fadd s3, s0, s9
    str s3, [sp, #32 + 24]
    str s1, [sp, #32 + 28]
    str s2, [sp, #32 + 32]

    str s0, [sp, #32 + 36]
    str s1, [sp, #32 + 40]
    fadd s3, s2, s9
    str s3, [sp, #32 + 44]

    mov x0, x19
    add x1, sp, #32
    bl _render_shadow_quad

.Lrs_g_next:
    add w22, w22, #1
    cmp w22, #GUEST_COUNT
    b.lt .Lrs_guest_loop

    // 12) City building rooftop shadows (levels 1..3)
    ADD_PAGE x21, x19, OFF_CITY
    ADD_PAGE x22, x19, OFF_TERRAIN_H
    adrp x27, k_city_sh_consts@PAGE
    add x27, x27, k_city_sh_consts@PAGEOFF
    ldr s8, [x27, #0]                   // 0.5
    ldr s9, [x27, #4]                   // 0.38
    mov w23, #1                         // gz = 1..46
.Lrs_city_z:
    mov w24, #1                         // gx = 1..46
.Lrs_city_x:
    lsl w0, w23, #6
    add w0, w0, w24
    add x1, x21, w0, uxtw #3
    ldrb w2, [x1, #CITY_LVL]
    cmp w2, #2
    b.lt .Lrs_city_next                 // cast tall rooftop shadows for level 2..3 towers

    ldr s0, [x22, w0, uxtw #2]          // hy
    ldr s1, [x27, #8]                   // 1.45 (lvl 1)
    ldr s2, [x27, #12]                  // 3.50 (lvl 2)
    ldr s3, [x27, #16]                  // 6.80 (lvl 3)
    cmp w2, #2
    fcsel s1, s2, s1, eq
    cmp w2, #3
    fcsel s1, s3, s1, eq
    fadd s1, s0, s1                     // top_y

    scvtf s2, w24
    fadd s2, s2, s8                     // cx
    scvtf s3, w23
    fadd s3, s3, s8                     // cz

    fsub s4, s2, s9
    fadd s5, s2, s9
    fsub s6, s3, s9
    fadd s7, s3, s9

    str s4, [sp, #32 + 0]
    str s1, [sp, #32 + 4]
    str s6, [sp, #32 + 8]
    str s5, [sp, #32 + 12]
    str s1, [sp, #32 + 16]
    str s6, [sp, #32 + 20]
    str s5, [sp, #32 + 24]
    str s1, [sp, #32 + 28]
    str s7, [sp, #32 + 32]
    str s4, [sp, #32 + 36]
    str s1, [sp, #32 + 40]
    str s7, [sp, #32 + 44]

    mov x0, x19
    add x1, sp, #32
    bl _render_shadow_quad

.Lrs_city_next:
    add w24, w24, #1
    cmp w24, #46
    b.le .Lrs_city_x
    add w23, w23, #1
    cmp w23, #46
    b.le .Lrs_city_z

.Lrs_done:
    ldp d12, d13, [sp, #16]
    ldp d10, d11, [sp, #0]
    add sp, sp, #96
    ldp d8, d9, [sp, #96]
    ldp x27, x28, [sp, #80]
    ldp x25, x26, [sp, #64]
    ldp x23, x24, [sp, #48]
    ldp x21, x22, [sp, #32]
    ldp x19, x20, [sp, #16]
    ldp x29, x30, [sp], #112
    ret

// ===========================================================================
// STEP 4: ANIMATED REFLECTIVE WATER SHADER
// ===========================================================================
.section __TEXT,__const
.p2align 4
k_wat_consts:
    // 0: 0.82(water_y), 4: 0.55(scroll_spd), 8: 11.0(pond_cx), 12: 12.0(pond_cz)
    // 16: 0.03305785(1/30.25), 20: 14.0(uv1), 24: 19.0(uv2), 28: 0.0032(wave_n)
    // 32: 0.7(v1_mul), 36: 0.8(u2_mul), 40: 1.1(v2_mul), 44: 21.5(foam_r2)
    // 48: 0.14(foam_scale), 52: 0.012(foam_c), 56: 0.05(fres_min), 60: 0.55(fres_span)
    // 64: 210.0(glint_amp), 68: 36.0(pond_max_r2), 72: 5.0(grid_x0), 76: 6.0(grid_z0)
    .float 0.82, 0.55, 11.0, 12.0
    .float 0.03305785, 14.0, 19.0, 0.0032
    .float 0.7, 0.8, 1.1, 21.5
    .float 0.14, 0.012, 0.05, 0.55
    .float 210.0, 36.0, 5.0, 6.0

.p2align 4
k_wat_col:
    // 0: 24.0(shR), 4: 14.0(dR), 8: 138.0(shG), 12: 84.0(dG), 16: 156.0(shB), 20: 50.0(dB)
    // 24: 108.0(skyR), 28: 168.0(skyG), 32: 224.0(skyB), 36: 235.0(fR), 40: 245.0(fG), 44: 255.0(fB)
    // 48: 0.45(cR), 52: 0.85(cG), 56: 0.96(glintG), 60: 0.84(glintB)
    // 64: 0.15(caust_base), 68: 0.22(caust_sh), 72: 0.80(foam_max), 76: 0.00001(eps)
    .float 24.0, 14.0, 138.0, 84.0, 156.0, 50.0
    .float 108.0, 168.0, 224.0, 235.0, 245.0, 255.0
    .float 0.45, 0.85, 0.96, 0.84
    .float 0.15, 0.22, 0.80, 0.00001

.text
.p2align 2

// ---------------------------------------------------------------------------
// uint32_t _render_water_shade_px(uint32_t *tex [x0], float *env [x1], float wx [s0], float wz [s1])
// env: [0]=scroll, [4]=cam_px, [8]=cam_dy, [12]=cam_pz, [16]=sun_x, [20]=sun_y, [24]=sun_z
// Leaf function: preserves x8..x28, s8..s15, s18..s31! Only clobbers x2..x7, s0..s7, s16..s17
// ---------------------------------------------------------------------------
_render_water_shade_px:
    str s0, [x1, #28]                   // save wx
    str s1, [x1, #32]                   // save wz

    adrp x2, k_wat_consts@PAGE
    add x2, x2, k_wat_consts@PAGEOFF
    adrp x3, k_wat_col@PAGE
    add x3, x3, k_wat_col@PAGEOFF

    ldr s2, [x1, #0]                    // scroll_a
    // Layer 1 UVs
    ldr s3, [x2, #20]                   // 14.0
    fmadd s4, s0, s3, s2                // wx*14 + scroll
    ldr s5, [x2, #32]                   // 0.7
    fmul s5, s2, s5
    fmadd s5, s1, s3, s5                // wz*14 + scroll*0.7
    fcvtms w4, s4
    and w4, w4, #63
    fcvtms w5, s5
    and w5, w5, #63
    orr w4, w4, w5, lsl #6
    ldr w4, [x0, w4, uxtw #2]           // tex1

    // Layer 2 UVs
    ldr s3, [x2, #24]                   // 19.0
    ldr s5, [x2, #36]                   // 0.8
    fmul s6, s0, s3
    fmsub s6, s2, s5, s6                // wx*19 - scroll*0.8
    ldr s5, [x2, #40]                   // 1.1
    fmul s7, s2, s5
    fmadd s7, s1, s3, s7                // wz*19 + scroll*1.1
    fcvtms w5, s6
    and w5, w5, #63
    fcvtms w6, s7
    and w6, w6, #63
    orr w5, w5, w6, lsl #6
    ldr w5, [x0, w5, uxtw #2]           // tex2

    // Extract wave normal & caustic brightness
    ubfx w2, w4, #8, #8                 // g1
    and w3, w4, #0xFF                   // b1
    ubfx w6, w5, #8, #8                 // g2
    and w7, w5, #0xFF                   // b2
    add w4, w2, w6
    lsr w4, w4, #1                      // caust_i (0..255)

    sub w3, w3, w7                      // b1 - b2
    sub w2, w2, w6                      // g1 - g2
    scvtf s2, w3
    scvtf s3, w2
    adrp x2, k_wat_consts@PAGE
    add x2, x2, k_wat_consts@PAGEOFF
    adrp x3, k_wat_col@PAGE
    add x3, x3, k_wat_col@PAGEOFF
    ldr s4, [x2, #28]                   // 0.0032
    fmul s2, s2, s4                     // nx
    fmul s3, s3, s4                     // nz

    // Radial depth from pond center (11, 12)
    ldr s4, [x2, #8]                    // 11.0
    ldr s5, [x2, #12]                   // 12.0
    fsub s4, s0, s4
    fsub s5, s1, s5
    fmul s6, s4, s4
    fmadd s6, s5, s5, s6                // r2

    ldr s7, [x2, #16]                   // 1/30.25
    fmov s4, #1.0
    fmsub s4, s6, s7, s4
    fmov s5, wzr
    fmax s4, s4, s5
    fmov s5, #1.0
    fmin s4, s4, s5                     // depth = clamp(1 - r2/30.25, 0, 1)

    // Base shallow -> deep water color (s5=R, s16=G, s17=B; keep s6=r2, s4=depth)
    ldr s5, [x3, #0]
    ldr s7, [x3, #4]
    fmsub s5, s4, s7, s5                // wR
    ldr s16, [x3, #8]
    ldr s7, [x3, #12]
    fmsub s16, s4, s7, s16              // wG
    ldr s17, [x3, #16]
    ldr s7, [x3, #20]
    fmsub s17, s4, s7, s17              // wB

    // Caustic shimmer add: max(0, caust_i - 135) * (0.15 + 0.22*(1 - depth))
    sub w4, w4, #135
    cmp w4, #0
    b.le .Lws_no_caust
    scvtf s7, w4
    fmov s0, #1.0
    fsub s0, s0, s4                     // 1 - depth
    ldr s1, [x3, #68]                   // 0.22
    ldr s4, [x3, #64]                   // 0.15
    fmadd s0, s0, s1, s4
    fmul s7, s7, s0                     // c_add
    ldr s0, [x3, #48]                   // 0.45
    fmadd s5, s7, s0, s5
    ldr s0, [x3, #52]                   // 0.85
    fmadd s16, s7, s0, s16
    fadd s17, s17, s7

.Lws_no_caust:
    // Shoreline foam if r2 > 21.5 and caust_i > 17 (orig > 152)
    ldr s0, [x2, #44]                   // 21.5
    fcmp s6, s0
    b.le .Lws_fresnel
    cmp w4, #17
    b.le .Lws_fresnel
    fsub s0, s6, s0
    ldr s1, [x2, #48]                   // 0.14
    fmul s0, s0, s1
    fmov s1, #1.0
    fmin s0, s0, s1                     // ring
    sub w4, w4, #17
    scvtf s1, w4
    ldr s4, [x2, #52]                   // 0.012
    fmul s1, s1, s4
    fmul s0, s0, s1
    ldr s1, [x3, #72]                   // 0.90
    fmin s0, s0, s1                     // foam
    ldr s1, [x3, #36]                   // 242
    fsub s1, s1, s5
    fmadd s5, s0, s1, s5
    ldr s1, [x3, #40]                   // 248
    fsub s1, s1, s16
    fmadd s16, s0, s1, s16
    ldr s1, [x3, #44]                   // 255
    fsub s1, s1, s17
    fmadd s17, s0, s1, s17

.Lws_fresnel:
    // Compute V = normalize(cam_pos - (wx, 0.34, wz))
    ldr s0, [x1, #28]                   // wx
    ldr s7, [x1, #32]                   // wz
    ldr s4, [x1, #4]                    // cam_px
    fsub s0, s4, s0                     // Vx
    ldr s4, [x1, #12]                   // cam_pz
    fsub s4, s4, s7                     // Vz
    ldr s1, [x1, #8]                    // Vy = cam_py - 0.34

    fmul s6, s0, s0
    fmadd s6, s1, s1, s6
    fmadd s6, s4, s4, s6
    ldr s7, [x3, #76]                   // 0.00001
    fadd s6, s6, s7
    fsqrt s6, s6
    fdiv s0, s0, s6
    fdiv s1, s1, s6
    fdiv s4, s4, s6                     // V normalized

    // Normalize N_wave = (s2=nx, 1.0, s3=nz) -> (s2, s7, s3)
    fmov s6, #1.0
    fmadd s6, s2, s2, s6
    fmadd s6, s3, s3, s6
    fsqrt s6, s6
    fdiv s2, s2, s6
    fdiv s3, s3, s6
    fmov s7, #1.0
    fdiv s7, s7, s6

    // ndotv = clamp(dot(N, V), 0, 1), stash in [x1, #28]
    fmul s6, s2, s0
    fmadd s6, s7, s1, s6
    fmadd s6, s3, s4, s6
    fcmp s6, #0.0
    b.ge 1f
    fmov s6, wzr
1:
    str s6, [x1, #28]

    // H = normalize(V + sun) -> (s0, s1, s4)
    ldr s6, [x1, #16]                   // sun_x
    fadd s0, s0, s6
    ldr s6, [x1, #20]                   // sun_y
    fadd s1, s1, s6
    ldr s6, [x1, #24]                   // sun_z
    fadd s4, s4, s6
    fmul s6, s0, s0
    fmadd s6, s1, s1, s6
    fmadd s6, s4, s4, s6
    str s1, [x1, #32]
    ldr s1, [x3, #76]                   // 0.00001
    fadd s6, s6, s1
    fsqrt s6, s6
    ldr s1, [x1, #32]
    fdiv s0, s0, s6
    fdiv s1, s1, s6
    fdiv s4, s4, s6                     // H normalized

    // ndoth = clamp(dot(N, H), 0, 1) -> glint = ndoth^32 * 240.0 in s6
    fmul s6, s2, s0
    fmadd s6, s7, s1, s6
    fmadd s6, s3, s4, s6
    fcmp s6, #0.0
    b.ge 2f
    fmov s6, wzr
2:
    fmul s6, s6, s6                     // ^2
    fmul s6, s6, s6                     // ^4
    fmul s6, s6, s6                     // ^8
    fmul s6, s6, s6                     // ^16
    fmul s6, s6, s6                     // ^32
    fmul s6, s6, s6                     // ^64
    ldr s7, [x2, #64]                   // 210.0
    fmul s6, s6, s7                     // glint

    // Fresnel: fres = 0.08 + 0.80 * (1 - ndotv)^3
    ldr s0, [x1, #28]                   // ndotv
    fmov s1, #1.0
    fsub s0, s1, s0                     // 1 - ndotv
    fmul s2, s0, s0
    fmul s0, s2, s0                     // (1 - ndotv)^3
    ldr s1, [x2, #56]                   // 0.08
    ldr s2, [x2, #60]                   // 0.80
    fmadd s0, s0, s2, s1                // fres

    // Blend wR=s5, wG=s16, wB=s17 toward sky(152, 202, 238) + add glint
    ldr s1, [x3, #24]                   // 152.0
    fsub s1, s1, s5
    fmadd s5, s0, s1, s5
    fadd s5, s5, s6                     // + glint * 1.0

    ldr s1, [x3, #28]                   // 202.0
    fsub s1, s1, s16
    fmadd s16, s0, s1, s16
    ldr s2, [x3, #56]                   // 0.96
    fmadd s16, s6, s2, s16

    ldr s1, [x3, #32]                   // 238.0
    fsub s1, s1, s17
    fmadd s17, s0, s1, s17
    ldr s2, [x3, #60]                   // 0.84
    fmadd s17, s6, s2, s17

    mov w4, #255
    fcvtns w5, s5
    cmp w5, #0
    csel w5, wzr, w5, lt
    cmp w5, w4
    csel w5, w4, w5, gt

    fcvtns w6, s16
    cmp w6, #0
    csel w6, wzr, w6, lt
    cmp w6, w4
    csel w6, w4, w6, gt

    fcvtns w7, s17
    cmp w7, #0
    csel w7, wzr, w7, lt
    cmp w7, w4
    csel w7, w4, w7, gt

    movz w0, #0xFF00, lsl #16
    orr w0, w0, w5, lsl #16
    orr w0, w0, w6, lsl #8
    orr w0, w0, w7
    ret

// ---------------------------------------------------------------------------
// void _render_draw_water_tri(void *arena [x0], WaterTri *tri [x1])
// WaterTri (60B): 3 x (x, y, iz, wx, wz)
// Z-buffered reflective water triangle rasterizer
// ---------------------------------------------------------------------------
_render_draw_water_tri:
    sub sp, sp, #240
    stp x29, x30, [sp, #0]
    mov x29, sp
    stp x19, x20, [sp, #16]
    stp x21, x22, [sp, #32]
    stp x23, x24, [sp, #48]
    stp x25, x26, [sp, #64]
    stp x27, x28, [sp, #80]
    stp d8, d9, [sp, #96]
    stp d10, d11, [sp, #112]
    stp d12, d13, [sp, #128]
    stp d14, d15, [sp, #144]
    // [sp, #160..#183] = ref_wx, ref_wz, dwx_dx, dwx_dy, dwz_dx, dwz_dy
    // [sp, #184..#219] = env (36B)

    // Setup env from arena (x0)
    add x2, x0, #OFF_ENGINE
    ldr w3, [x2, #ENG_TICKS]
    scvtf s0, w3
    adrp x3, k_wat_consts@PAGE
    add x3, x3, k_wat_consts@PAGEOFF
    ldr s1, [x3, #4]                    // 0.55
    fmul s0, s0, s1
    str s0, [sp, #184 + 0]              // scroll_a

    ldr s0, [x2, #ENG_CAM_PX]
    ldr s1, [x2, #ENG_CAM_PY]
    ldr s2, [x3, #0]                    // 0.34
    fsub s1, s1, s2                     // cam_dy
    ldr s2, [x2, #ENG_CAM_PZ]
    str s0, [sp, #184 + 4]
    str s1, [sp, #184 + 8]
    str s2, [sp, #184 + 12]

    ldr s0, [x2, #ENG_SUN_X]
    ldr s1, [x2, #ENG_SUN_Y]
    ldr s2, [x2, #ENG_SUN_Z]
    str s0, [sp, #184 + 16]
    str s1, [sp, #184 + 20]
    str s2, [sp, #184 + 24]

    // Load screen coords & iz
    ldr s13, [x1, #0x00]                // x0
    ldr s14, [x1, #0x04]                // y0
    ldr s12, [x1, #0x08]                // iz0
    ldr s15, [x1, #0x14]                // x1
    ldr s24, [x1, #0x18]                // y1
    ldr s16, [x1, #0x1C]                // iz1
    ldr s25, [x1, #0x28]                // x2
    ldr s26, [x1, #0x2C]                // y2
    ldr s17, [x1, #0x30]                // iz2

    ldr s0, [x1, #0x0C]                 // wx0
    ldr s1, [x1, #0x20]                 // wx1
    ldr s2, [x1, #0x34]                 // wx2
    ldr s3, [x1, #0x10]                 // wz0
    ldr s4, [x1, #0x24]                 // wz1
    ldr s5, [x1, #0x38]                 // wz2

    fsub s18, s15, s13
    fsub s19, s24, s14
    fsub s20, s25, s13
    fsub s21, s26, s14
    fmul s22, s18, s21
    fmsub s22, s19, s20, s22            // area2

    fmov s6, wzr
    fcmp s22, s6
    b.ge .Lwt_pos_area
    // Swap v1 & v2
    fmov s6, s15
    fmov s15, s25
    fmov s25, s6
    fmov s6, s24
    fmov s24, s26
    fmov s26, s6
    fmov s6, s16
    fmov s16, s17
    fmov s17, s6
    fmov s6, s1
    fmov s1, s2
    fmov s2, s6
    fmov s6, s4
    fmov s4, s5
    fmov s5, s6
    fneg s22, s22
    fsub s18, s15, s13
    fsub s19, s24, s14
    fsub s20, s25, s13
    fsub s21, s26, s14

.Lwt_pos_area:
    adrp x2, k_min_area@PAGE
    add x2, x2, k_min_area@PAGEOFF
    ldr s23, [x2]
    fcmp s22, s23
    b.le .Lwt_done

    fmin s27, s13, s15
    fmin s27, s27, s25
    fmax s28, s13, s15
    fmax s28, s28, s25
    fmin s29, s14, s24
    fmin s29, s29, s26
    fmax s30, s14, s24
    fmax s30, s30, s26

    fmov s31, wzr
    fcmp s28, s31
    b.le .Lwt_done
    fcmp s30, s31
    b.le .Lwt_done
    LOAD_F32 s31, w2, 0x44800000
    fcmp s27, s31
    b.ge .Lwt_done
    LOAD_F32 s31, w2, 0x44400000
    fcmp s29, s31
    b.ge .Lwt_done

    adrp x2, k_max_clip@PAGE
    add x2, x2, k_max_clip@PAGEOFF
    ldp s31, s6, [x2]
    fcmp s27, s6
    b.lt .Lwt_done
    fcmp s29, s6
    b.lt .Lwt_done
    fcmp s28, s31
    b.gt .Lwt_done
    fcmp s30, s31
    b.gt .Lwt_done

    fmov s23, #1.0
    fdiv s22, s23, s22                  // inv_area

    fsub s27, s16, s12
    fsub s28, s17, s12
    fmul s29, s27, s21
    fmsub s29, s28, s19, s29
    fmul s8, s29, s22                   // diz_dx
    fmul s29, s18, s28
    fmsub s29, s20, s27, s29
    fmul s9, s29, s22                   // diz_dy

    // wx gradients (s0=wx0, s1=wx1, s2=wx2)
    str s0, [sp, #160]                  // ref_wx
    fsub s6, s1, s0
    fsub s7, s2, s0
    fmul s27, s6, s21
    fmsub s27, s7, s19, s27
    fmul s27, s27, s22
    str s27, [sp, #168]                 // dwx_dx
    fmul s28, s18, s7
    fmsub s28, s20, s6, s28
    fmul s28, s28, s22
    str s28, [sp, #172]                 // dwx_dy

    // wz gradients (s3=wz0, s4=wz1, s5=wz2)
    str s3, [sp, #164]                  // ref_wz
    fsub s6, s4, s3
    fsub s7, s5, s3
    fmul s29, s6, s21
    fmsub s29, s7, s19, s29
    fmul s29, s29, s22
    str s29, [sp, #176]                 // dwz_dx
    fmul s30, s18, s7
    fmsub s30, s20, s6, s30
    fmul s30, s30, s22
    str s30, [sp, #180]                 // dwz_dy

    fmov s10, s13                       // ref_x
    fmov s11, s14                       // ref_y

    // Sort 3 vertices by y: v0=(s13,s14), v1=(s15,s24), v2=(s25,s26)
    fcmp s14, s24
    b.le 1f
    fmov s16, s13
    fmov s13, s15
    fmov s15, s16
    fmov s16, s14
    fmov s14, s24
    fmov s24, s16
1:
    fcmp s24, s26
    b.le 2f
    fmov s16, s15
    fmov s15, s25
    fmov s25, s16
    fmov s16, s24
    fmov s24, s26
    fmov s26, s16
2:
    fcmp s14, s24
    b.le 3f
    fmov s16, s13
    fmov s13, s15
    fmov s15, s16
    fmov s16, s14
    fmov s14, s24
    fmov s24, s16
3:
    ADD_PAGE x19, x0, OFF_FB
    ADD_PAGE x20, x0, OFF_ZBUF
    add x21, sp, #184                   // env_ptr
    adrp x23, _tex_water@PAGE
    add x23, x23, _tex_water@PAGEOFF

    fsub s16, s26, s14                  // dy02
    adrp x2, k_min_area@PAGE
    add x2, x2, k_min_area@PAGEOFF
    ldr s17, [x2]
    fcmp s16, s17
    b.le .Lwt_done
    fsub s28, s25, s13
    fdiv s28, s28, s16                  // slope02

    adrp x2, k_half@PAGE
    add x2, x2, k_half@PAGEOFF
    ldr s27, [x2]                       // 0.5

    // --- Upper half: v0..v1 ---
    fsub s16, s24, s14
    fcmp s16, s17
    b.le .Lwt_lower_prep

    fsub s29, s15, s13
    fdiv s29, s29, s16                  // slope01

    fsub s16, s14, s27
    adrp x2, k_y_min_clamp@PAGE
    add x2, x2, k_y_min_clamp@PAGEOFF
    ldp s18, s19, [x2]
    fmax s16, s16, s18
    fmin s16, s16, s19
    fcvtps w24, s16
    cmp w24, #0
    csel w24, wzr, w24, lt

    fsub s16, s24, s27
    fmax s16, s16, s18
    fmin s16, s16, s19
    fcvtps w25, s16
    sub w25, w25, #1
    mov w0, #767
    cmp w25, w0
    csel w25, w0, w25, gt
    cmp w24, w25
    b.gt .Lwt_lower_prep

.Lwt_upper_y:
    scvtf s16, w24
    fadd s16, s16, s27                  // py = y + 0.5
    fsub s17, s16, s14
    fmadd s18, s17, s28, s13
    fmadd s19, s17, s29, s13
    fcmp s18, s19
    fcsel s20, s18, s19, le
    fcsel s21, s19, s18, le

    fsub s20, s20, s27
    adrp x1, k_x_min_clamp@PAGE
    add x1, x1, k_x_min_clamp@PAGEOFF
    ldp s22, s23, [x1]
    fmax s20, s20, s22
    fmin s20, s20, s23
    fcvtps w26, s20
    cmp w26, #0
    csel w26, wzr, w26, lt

    fsub s21, s21, s27
    fmax s21, s21, s22
    fmin s21, s21, s23
    fcvtps w27, s21
    sub w27, w27, #1
    mov w0, #1023
    cmp w27, w0
    csel w27, w0, w27, gt
    cmp w26, w27
    b.gt .Lwt_upper_next

    sub w28, w27, w26
    add w28, w28, #1

    fsub s16, s16, s11                  // py_dy
    scvtf s17, w26
    fadd s17, s17, s27
    fsub s17, s17, s10                  // px_dx

    fmadd s18, s16, s9, s12
    fmadd s18, s17, s8, s18             // iz

    ldr s0, [sp, #160]                  // ref_wx
    ldr s1, [sp, #172]                  // dwx_dy
    ldr s21, [sp, #168]                 // dwx_dx
    fmadd s19, s16, s1, s0
    fmadd s19, s17, s21, s19            // wx

    ldr s0, [sp, #164]                  // ref_wz
    ldr s1, [sp, #180]                  // dwz_dy
    ldr s22, [sp, #176]                 // dwz_dx
    fmadd s20, s16, s1, s0
    fmadd s20, s17, s22, s20            // wz

    lsl w7, w24, #10
    add w7, w7, w26
    add x8, x19, w7, uxtw #2
    add x9, x20, w7, uxtw #2

.Lwt_upper_px:
    ldr s0, [x9]
    fcmp s18, s0
    b.le 4f
    str s18, [x9]
    mov x0, x23
    mov x1, x21
    fmov s0, s19
    fmov s1, s20
    bl _render_water_shade_px
    str w0, [x8]
4:
    add x9, x9, #4
    add x8, x8, #4
    fadd s18, s18, s8
    fadd s19, s19, s21
    fadd s20, s20, s22
    subs w28, w28, #1
    b.ne .Lwt_upper_px

.Lwt_upper_next:
    add w24, w24, #1
    cmp w24, w25
    b.le .Lwt_upper_y

    // --- Lower half: v1..v2 ---
.Lwt_lower_prep:
    fsub s16, s26, s24
    adrp x2, k_min_area@PAGE
    add x2, x2, k_min_area@PAGEOFF
    ldr s17, [x2]
    fcmp s16, s17
    b.le .Lwt_done

    fsub s29, s25, s15
    fdiv s29, s29, s16                  // slope12

    fsub s16, s24, s27
    adrp x2, k_y_min_clamp@PAGE
    add x2, x2, k_y_min_clamp@PAGEOFF
    ldp s18, s19, [x2]
    fmax s16, s16, s18
    fmin s16, s16, s19
    fcvtps w24, s16
    cmp w24, #0
    csel w24, wzr, w24, lt

    fsub s16, s26, s27
    fmax s16, s16, s18
    fmin s16, s16, s19
    fcvtps w25, s16
    sub w25, w25, #1
    mov w0, #767
    cmp w25, w0
    csel w25, w0, w25, gt
    cmp w24, w25
    b.gt .Lwt_done

.Lwt_lower_y:
    scvtf s16, w24
    fadd s16, s16, s27
    fsub s17, s16, s14
    fmadd s18, s17, s28, s13
    fsub s17, s16, s24
    fmadd s19, s17, s29, s15
    fcmp s18, s19
    fcsel s20, s18, s19, le
    fcsel s21, s19, s18, le

    fsub s20, s20, s27
    adrp x1, k_x_min_clamp@PAGE
    add x1, x1, k_x_min_clamp@PAGEOFF
    ldp s22, s23, [x1]
    fmax s20, s20, s22
    fmin s20, s20, s23
    fcvtps w26, s20
    cmp w26, #0
    csel w26, wzr, w26, lt

    fsub s21, s21, s27
    fmax s21, s21, s22
    fmin s21, s21, s23
    fcvtps w27, s21
    sub w27, w27, #1
    mov w0, #1023
    cmp w27, w0
    csel w27, w0, w27, gt
    cmp w26, w27
    b.gt .Lwt_lower_next

    sub w28, w27, w26
    add w28, w28, #1

    fsub s16, s16, s11
    scvtf s17, w26
    fadd s17, s17, s27
    fsub s17, s17, s10

    fmadd s18, s16, s9, s12
    fmadd s18, s17, s8, s18

    ldr s0, [sp, #160]
    ldr s1, [sp, #172]
    ldr s21, [sp, #168]
    fmadd s19, s16, s1, s0
    fmadd s19, s17, s21, s19

    ldr s0, [sp, #164]
    ldr s1, [sp, #180]
    ldr s22, [sp, #176]
    fmadd s20, s16, s1, s0
    fmadd s20, s17, s22, s20

    lsl w7, w24, #10
    add w7, w7, w26
    add x8, x19, w7, uxtw #2
    add x9, x20, w7, uxtw #2

.Lwt_lower_px:
    ldr s0, [x9]
    fcmp s18, s0
    b.le 4f
    str s18, [x9]
    mov x0, x23
    mov x1, x21
    fmov s0, s19
    fmov s1, s20
    bl _render_water_shade_px
    str w0, [x8]
4:
    add x9, x9, #4
    add x8, x8, #4
    fadd s18, s18, s8
    fadd s19, s19, s21
    fadd s20, s20, s22
    subs w28, w28, #1
    b.ne .Lwt_lower_px

.Lwt_lower_next:
    add w24, w24, #1
    cmp w24, w25
    b.le .Lwt_lower_y

.Lwt_done:
    ldp d14, d15, [sp, #144]
    ldp d12, d13, [sp, #128]
    ldp d10, d11, [sp, #112]
    ldp d8, d9, [sp, #96]
    ldp x27, x28, [sp, #80]
    ldp x25, x26, [sp, #64]
    ldp x23, x24, [sp, #48]
    ldp x21, x22, [sp, #32]
    ldp x19, x20, [sp, #16]
    ldp x29, x30, [sp, #0]
    add sp, sp, #240
    ret

// ---------------------------------------------------------------------------
// void _render_water(void *arena [x0])
// Renders 12x12 reflective/caustic/Fresnel pond grid at y=0.34f over (5..17, 6..18)
// ---------------------------------------------------------------------------
.global _render_water
_render_water:
    stp x29, x30, [sp, #-80]!
    mov x29, sp
    stp x19, x20, [sp, #16]
    stp x21, x22, [sp, #32]
    stp x23, x24, [sp, #48]
    stp d8, d9, [sp, #64]
    sub sp, sp, #96
    // [sp, #0..#59] = WaterTri (60B)

    mov x19, x0
    ADD_PAGE x20, x19, OFF_SCRATCH
    adrp x21, k_wat_consts@PAGE
    add x21, x21, k_wat_consts@PAGEOFF
    ldr s8, [x21, #0]                   // water_y = 0.34

    // Project 13x13 grid vertices into OFF_SCRATCH (32B stride: sx, sy, iz, vis, wx, wz)
    mov w22, #0                         // gz = 0..12
.Lrw_proj_z:
    mov w23, #0                         // gx = 0..12
.Lrw_proj_x:
    scvtf s0, w23
    ldr s1, [x21, #72]                  // 5.0
    fadd s0, s0, s1                     // wx = 5 + gx
    scvtf s2, w22
    ldr s1, [x21, #76]                  // 6.0
    fadd s2, s2, s1                     // wz = 6 + gz
    fmov s1, s8                         // wy = 0.34

    mov w0, #13
    mul w0, w22, w0
    add w0, w0, w23
    lsl w0, w0, #5
    add x24, x20, w0, uxtw
    str s0, [x24, #16]                  // wx
    str s2, [x24, #20]                  // wz

    mov x0, x19
    bl _math_project_point
    str s0, [x24, #0]
    str s1, [x24, #4]
    str s2, [x24, #8]
    str w0, [x24, #12]

    add w23, w23, #1
    cmp w23, #13
    b.lt .Lrw_proj_x
    add w22, w22, #1
    cmp w22, #13
    b.lt .Lrw_proj_z

    // Emit 12x12 quads overlapping pond radius^2 < 36.0
    ldr s8, [x21, #68]                  // 36.0
    mov w22, #0                         // gz = 0..11
.Lrw_quad_z:
    mov w23, #0                         // gx = 0..11
.Lrw_quad_x:
    scvtf s0, w23
    ldr s1, [x21, #72]
    fadd s0, s0, s1
    fmov s2, #0.5
    fadd s0, s0, s2
    ldr s3, [x21, #8]                   // 11.0
    fsub s0, s0, s3

    scvtf s1, w22
    ldr s4, [x21, #76]
    fadd s1, s1, s4
    fadd s1, s1, s2
    ldr s5, [x21, #12]                  // 12.0
    fsub s1, s1, s5

    fmul s0, s0, s0
    fmadd s0, s1, s1, s0
    fcmp s0, s8
    b.ge .Lrw_next_q

    mov w0, #13
    mul w0, w22, w0
    add w0, w0, w23
    lsl w0, w0, #5
    add x1, x20, w0, uxtw               // p00
    add x2, x1, #32                     // p10
    add x3, x1, #416                    // p01 (13*32 = 416)
    add x4, x3, #32                     // p11

    ldr w5, [x1, #12]
    cbz w5, .Lrw_next_q
    ldr w5, [x2, #12]
    cbz w5, .Lrw_next_q
    ldr w5, [x3, #12]
    cbz w5, .Lrw_next_q
    ldr w5, [x4, #12]
    cbz w5, .Lrw_next_q

    stp x1, x3, [sp, #64]
    str x4, [sp, #80]

    // Tri 1: p00, p10, p11
    ldr s0, [x1, #0]
    ldr s1, [x1, #4]
    ldr s2, [x1, #8]
    ldr s3, [x1, #16]
    ldr s4, [x1, #20]
    str s0, [sp, #0x00]
    str s1, [sp, #0x04]
    str s2, [sp, #0x08]
    str s3, [sp, #0x0C]
    str s4, [sp, #0x10]

    ldr s0, [x2, #0]
    ldr s1, [x2, #4]
    ldr s2, [x2, #8]
    ldr s3, [x2, #16]
    ldr s4, [x2, #20]
    str s0, [sp, #0x14]
    str s1, [sp, #0x18]
    str s2, [sp, #0x1C]
    str s3, [sp, #0x20]
    str s4, [sp, #0x24]

    ldr s0, [x4, #0]
    ldr s1, [x4, #4]
    ldr s2, [x4, #8]
    ldr s3, [x4, #16]
    ldr s4, [x4, #20]
    str s0, [sp, #0x28]
    str s1, [sp, #0x2C]
    str s2, [sp, #0x30]
    str s3, [sp, #0x34]
    str s4, [sp, #0x38]

    mov x0, x19
    mov x1, sp
    bl _render_draw_water_tri

    // Tri 2: p00, p11, p01
    ldp x1, x3, [sp, #64]
    ldr x4, [sp, #80]

    ldr s0, [x1, #0]
    ldr s1, [x1, #4]
    ldr s2, [x1, #8]
    ldr s3, [x1, #16]
    ldr s4, [x1, #20]
    str s0, [sp, #0x00]
    str s1, [sp, #0x04]
    str s2, [sp, #0x08]
    str s3, [sp, #0x0C]
    str s4, [sp, #0x10]

    ldr s0, [x4, #0]
    ldr s1, [x4, #4]
    ldr s2, [x4, #8]
    ldr s3, [x4, #16]
    ldr s4, [x4, #20]
    str s0, [sp, #0x14]
    str s1, [sp, #0x18]
    str s2, [sp, #0x1C]
    str s3, [sp, #0x20]
    str s4, [sp, #0x24]

    ldr s0, [x3, #0]
    ldr s1, [x3, #4]
    ldr s2, [x3, #8]
    ldr s3, [x3, #16]
    ldr s4, [x3, #20]
    str s0, [sp, #0x28]
    str s1, [sp, #0x2C]
    str s2, [sp, #0x30]
    str s3, [sp, #0x34]
    str s4, [sp, #0x38]

    mov x0, x19
    mov x1, sp
    bl _render_draw_water_tri

.Lrw_next_q:
    add w23, w23, #1
    cmp w23, #12
    b.lt .Lrw_quad_x
    add w22, w22, #1
    cmp w22, #12
    b.lt .Lrw_quad_z

    add sp, sp, #96
    ldp d8, d9, [sp, #64]
    ldp x23, x24, [sp, #48]
    ldp x21, x22, [sp, #32]
    ldp x19, x20, [sp, #16]
    ldp x29, x30, [sp, #0]
    add sp, sp, #80
    ret

// ===========================================================================
// STEP 5: POST-PROCESSING (Bloom, 4-tap Depth SSAO, Distance Fog, Vignette)
// ===========================================================================
.section __TEXT,__const
.p2align 4
k_post_consts:
    // 0: 0.0005(ssao_min), 4: 0.0120(ssao_max), 8: 0.036(fog_thresh), 12: 8192.0(fog_scale)
    .float 0.0005, 0.0120, 0.036, 8192.0

.text
.p2align 2

// ---------------------------------------------------------------------------
// void _render_bloom_hblur(uint32_t *src [x0], uint32_t *dst [x1], int step [w2])
// 256x192 5-tap [1,4,6,4,1]/16 horizontal blur with fast-zero skip
// ---------------------------------------------------------------------------
_render_bloom_hblur:
    lsl w3, w2, #1                      // 2 * step
    mov w4, #0                          // y = 0..191
.Lbh_y:
    lsl w5, w4, #8                      // y * 256
    add x6, x0, w5, uxtw #2             // src row
    add x7, x1, w5, uxtw #2             // dst row
    mov w8, #0                          // x = 0..255
.Lbh_x:
    sub w9, w8, w3
    cmp w9, #0
    csel w9, wzr, w9, lt                // xm2
    sub w10, w8, w2
    cmp w10, #0
    csel w10, wzr, w10, lt              // xm1
    add w11, w8, w2
    mov w12, #255
    cmp w11, w12
    csel w11, w12, w11, gt              // xp1
    add w13, w8, w3
    cmp w13, w12
    csel w13, w12, w13, gt              // xp2

    ldr w9,  [x6, w9,  uxtw #2]
    ldr w10, [x6, w10, uxtw #2]
    ldr w14, [x6, w8,  uxtw #2]
    ldr w11, [x6, w11, uxtw #2]
    ldr w13, [x6, w13, uxtw #2]

    orr w15, w9, w10
    orr w15, w15, w14
    orr w15, w15, w11
    orr w15, w15, w13
    cbnz w15, 1f
    str wzr, [x7, w8, uxtw #2]
    b .Lbh_next_x
1:
    // B
    and w15, w9, #0xFF
    and w16, w10, #0xFF
    add w15, w15, w16, lsl #2
    and w16, w14, #0xFF
    add w15, w15, w16, lsl #2
    add w15, w15, w16, lsl #1
    and w16, w11, #0xFF
    add w15, w15, w16, lsl #2
    and w16, w13, #0xFF
    add w15, w15, w16
    lsr w15, w15, #4

    // G
    ubfx w16, w9, #8, #8
    ubfx w17, w10, #8, #8
    add w16, w16, w17, lsl #2
    ubfx w17, w14, #8, #8
    add w16, w16, w17, lsl #2
    add w16, w16, w17, lsl #1
    ubfx w17, w11, #8, #8
    add w16, w16, w17, lsl #2
    ubfx w17, w13, #8, #8
    add w16, w16, w17
    lsr w16, w16, #4

    // R
    ubfx w17, w9, #16, #8
    ubfx w9, w10, #16, #8
    add w17, w17, w9, lsl #2
    ubfx w9, w14, #16, #8
    add w17, w17, w9, lsl #2
    add w17, w17, w9, lsl #1
    ubfx w9, w11, #16, #8
    add w17, w17, w9, lsl #2
    ubfx w9, w13, #16, #8
    add w17, w17, w9
    lsr w17, w17, #4

    orr w15, w15, w16, lsl #8
    orr w15, w15, w17, lsl #16
    str w15, [x7, w8, uxtw #2]

.Lbh_next_x:
    add w8, w8, #1
    cmp w8, #256
    b.lt .Lbh_x
    add w4, w4, #1
    cmp w4, #192
    b.lt .Lbh_y
    ret

// ---------------------------------------------------------------------------
// void _render_bloom_vblur(uint32_t *src [x0], uint32_t *dst [x1], int step [w2])
// 256x192 5-tap [1,4,6,4,1]/16 vertical blur with fast-zero skip
// ---------------------------------------------------------------------------
_render_bloom_vblur:
    stp x19, x20, [sp, #-32]!
    stp x21, x22, [sp, #16]

    lsl w3, w2, #1                      // 2 * step
    mov w4, #0                          // y = 0..191
.Lbv_y:
    sub w5, w4, w3
    cmp w5, #0
    csel w5, wzr, w5, lt                // ym2
    sub w6, w4, w2
    cmp w6, #0
    csel w6, wzr, w6, lt                // ym1
    add w7, w4, w2
    mov w8, #191
    cmp w7, w8
    csel w7, w8, w7, gt                 // yp1
    add w9, w4, w3
    cmp w9, w8
    csel w9, w8, w9, gt                 // yp2

    lsl w5, w5, #10                     // ym2 * 256 * 4
    add x19, x0, w5, uxtw
    lsl w6, w6, #10
    add x20, x0, w6, uxtw
    lsl w5, w4, #10
    add x21, x0, w5, uxtw               // y0 src
    add x22, x1, w5, uxtw               // dst row
    lsl w7, w7, #10
    add x6, x0, w7, uxtw                // yp1 src
    lsl w9, w9, #10
    add x7, x0, w9, uxtw                // yp2 src

    mov w8, #0                          // x = 0..255
.Lbv_x:
    ldr w9,  [x19, w8, uxtw #2]
    ldr w10, [x20, w8, uxtw #2]
    ldr w14, [x21, w8, uxtw #2]
    ldr w11, [x6,  w8, uxtw #2]
    ldr w13, [x7,  w8, uxtw #2]

    orr w15, w9, w10
    orr w15, w15, w14
    orr w15, w15, w11
    orr w15, w15, w13
    cbnz w15, 1f
    str wzr, [x22, w8, uxtw #2]
    b .Lbv_next_x
1:
    // B
    and w15, w9, #0xFF
    and w16, w10, #0xFF
    add w15, w15, w16, lsl #2
    and w16, w14, #0xFF
    add w15, w15, w16, lsl #2
    add w15, w15, w16, lsl #1
    and w16, w11, #0xFF
    add w15, w15, w16, lsl #2
    and w16, w13, #0xFF
    add w15, w15, w16
    lsr w15, w15, #4

    // G
    ubfx w16, w9, #8, #8
    ubfx w17, w10, #8, #8
    add w16, w16, w17, lsl #2
    ubfx w17, w14, #8, #8
    add w16, w16, w17, lsl #2
    add w16, w16, w17, lsl #1
    ubfx w17, w11, #8, #8
    add w16, w16, w17, lsl #2
    ubfx w17, w13, #8, #8
    add w16, w16, w17
    lsr w16, w16, #4

    // R
    ubfx w17, w9, #16, #8
    ubfx w9, w10, #16, #8
    add w17, w17, w9, lsl #2
    ubfx w9, w14, #16, #8
    add w17, w17, w9, lsl #2
    add w17, w17, w9, lsl #1
    ubfx w9, w11, #16, #8
    add w17, w17, w9, lsl #2
    ubfx w9, w13, #16, #8
    add w17, w17, w9
    lsr w17, w17, #4

    orr w15, w15, w16, lsl #8
    orr w15, w15, w17, lsl #16
    str w15, [x22, w8, uxtw #2]

.Lbv_next_x:
    add w8, w8, #1
    cmp w8, #256
    b.lt .Lbv_x
    add w4, w4, #1
    cmp w4, #192
    b.lt .Lbv_y

    ldp x21, x22, [sp, #16]
    ldp x19, x20, [sp], #32
    ret

// ---------------------------------------------------------------------------
// void _render_postprocess(void *arena [x0])
// Pass 1: 4x4 bright-pass downsample -> OFF_BLOOM_A
// Pass 2: 2-stage 5-tap separable blur (OFF_BLOOM_A <-> OFF_BLOOM_B)
// Pass 3: Unified 1024x768 composite (4-tap SSAO, fog, bloom, vignette)
// ---------------------------------------------------------------------------
.global _render_postprocess
_render_postprocess:
    stp x29, x30, [sp, #-80]!
    mov x29, sp
    stp x19, x20, [sp, #16]
    stp x21, x22, [sp, #32]
    stp x23, x24, [sp, #48]
    stp x25, x26, [sp, #64]

    mov x19, x0
    ADD_PAGE x20, x19, OFF_FB
    ADD_PAGE x21, x19, OFF_ZBUF
    ADD_PAGE x22, x19, OFF_BLOOM_A
    ADD_PAGE x23, x19, OFF_BLOOM_B

    // --- Pass 1: 4x4 Bright-pass downsample (256x192) ---
    // Start at row y=1, x=1 (offset 1025 * 4 = 4100 bytes), sample p1=[ptr] and p2=[ptr+8200]
    add x1, x20, #4096
    add x1, x1, #4                      // row1 + x1
    mov x2, x22                         // bloom_a out
    mov w3, #0                          // by = 0..191
.Lpp_bp_y:
    mov x4, x1
    mov w5, #0                          // bx = 0..255
.Lpp_bp_x:
    ldr w6, [x4]                        // p1
    ldr w7, [x4, #8200]                 // p2 (dy=+2, dx=+2 => 2*4096 + 8 = 8200)

    ubfx w8,  w6, #16, #8
    ubfx w9,  w7, #16, #8
    add w8, w8, w9
    lsr w8, w8, #1                      // R

    ubfx w9,  w6, #8, #8
    ubfx w10, w7, #8, #8
    add w9, w9, w10
    lsr w9, w9, #1                      // G

    and w10, w6, #0xFF
    and w11, w7, #0xFF
    add w10, w10, w11
    lsr w10, w10, #1                    // B

    mov w11, #77
    mul w12, w8, w11
    mov w11, #150
    madd w12, w9, w11, w12
    mov w11, #29
    madd w12, w10, w11, w12
    lsr w12, w12, #8                    // L

    cmp w12, #205
    b.le .Lpp_bp_zero
    sub w12, w12, #205
    mov w11, #5
    mul w12, w12, w11
    mov w11, #255
    cmp w12, w11
    csel w12, w11, w12, gt              // weight = min(255, (L - 205)*5)

    mul w8,  w8,  w12
    lsr w8,  w8,  #8
    mul w9,  w9,  w12
    lsr w9,  w9,  #8
    mul w10, w10, w12
    lsr w10, w10, #8
    orr w13, w10, w9, lsl #8
    orr w13, w13, w8, lsl #16
    str w13, [x2], #4
    b .Lpp_bp_next

.Lpp_bp_zero:
    str wzr, [x2], #4

.Lpp_bp_next:
    add x4, x4, #16                     // +4 px
    add w5, w5, #1
    cmp w5, #256
    b.lt .Lpp_bp_x

    add x1, x1, #16384                  // +4 rows (4 * 4096)
    add w3, w3, #1
    cmp w3, #192
    b.lt .Lpp_bp_y

    // --- Pass 2: 2-Stage Separable Bloom Blur ---
    mov x0, x22
    mov x1, x23
    mov w2, #1
    bl _render_bloom_hblur

    mov x0, x23
    mov x1, x22
    mov w2, #1
    bl _render_bloom_vblur

    mov x0, x22
    mov x1, x23
    mov w2, #2
    bl _render_bloom_hblur

    mov x0, x23
    mov x1, x22
    mov w2, #2
    bl _render_bloom_vblur

    // --- Pass 3: Unified 1024x768 Final Composite ---
    adrp x1, k_post_consts@PAGE
    add x1, x1, k_post_consts@PAGEOFF
    ldr s2, [x1, #0]                    // 0.0005 ssao_min
    ldr s3, [x1, #4]                    // 0.0120 ssao_max
    ldr s4, [x1, #8]                    // 0.036  fog_thresh
    ldr s5, [x1, #12]                   // 8192.0 fog_scale
    fmov s6, wzr

    mov x8, x20                         // fb ptr
    mov x9, x21                         // zbuf ptr
    mov w25, #0                         // y = 0..767
    mov w26, #255
.Lpp_comp_y:
    sub w0, w25, #384
    mul w0, w0, w0
    lsr w0, w0, #9                      // dy2 = ((y - 384)^2) >> 9

    lsr w1, w25, #2
    lsl w1, w1, #10                     // (y >> 2) * 256 * 4
    add x2, x22, w1, uxtw               // bloom row ptr

    cmp w25, #3
    b.lt 1f
    cmp w25, #764
    b.gt 1f
    mov w3, #1
    b 2f
1:
    mov w3, #0                          // y interior flag for SSAO
2:
    mov w24, #0                         // x = 0..1023
.Lpp_comp_x:
    ldr w10, [x8]
    ldr s0, [x9]

    ubfx w11, w10, #16, #8              // R
    ubfx w12, w10, #8, #8               // G
    and  w13, w10, #0xFF                // B

    fcmp s0, s6
    b.le .Lpp_bloom

    // 4-tap Depth SSAO
    cbz w3, .Lpp_fog
    cmp w24, #3
    b.lt .Lpp_fog
    cmp w24, #1020
    b.gt .Lpp_fog

    mov w14, #0                         // occ = 0..4
    ldur s1, [x9, #-12]
    fsub s1, s1, s0
    fcmp s1, s2
    b.le 1f
    fcmp s1, s3
    b.ge 1f
    add w14, w14, #1
1:
    ldr s1, [x9, #12]
    fsub s1, s1, s0
    fcmp s1, s2
    b.le 2f
    fcmp s1, s3
    b.ge 2f
    add w14, w14, #1
2:
    sub x4, x9, #3, lsl #12             // -12288 (-3 rows)
    ldr s1, [x4]
    fsub s1, s1, s0
    fcmp s1, s2
    b.le 3f
    fcmp s1, s3
    b.ge 3f
    add w14, w14, #1
3:
    add x4, x9, #3, lsl #12             // +12288 (+3 rows)
    ldr s1, [x4]
    fsub s1, s1, s0
    fcmp s1, s2
    b.le 4f
    fcmp s1, s3
    b.ge 4f
    add w14, w14, #1
4:
    cbz w14, .Lpp_fog
    mov w15, #22
    mul w14, w14, w15
    mov w15, #256
    sub w14, w15, w14                   // 256 - occ*22
    mul w11, w11, w14
    lsr w11, w11, #8
    mul w12, w12, w14
    lsr w12, w12, #8
    mul w13, w13, w14
    lsr w13, w13, #8

.Lpp_fog:
    // Reciprocal-Depth Distance Fog toward golden haze (234, 208, 186)
    fcmp s0, s4
    b.ge .Lpp_bloom
    fsub s1, s4, s0
    fmul s1, s1, s5
    fcvtns w15, s1
    cmp w15, #0
    csel w15, wzr, w15, lt
    cmp w15, #184
    mov w14, #184
    csel w15, w14, w15, gt

    mov w14, #234
    sub w14, w14, w11
    mul w14, w14, w15
    asr w14, w14, #8
    add w11, w11, w14

    mov w14, #208
    sub w14, w14, w12
    mul w14, w14, w15
    asr w14, w14, #8
    add w12, w12, w14

    mov w14, #186
    sub w14, w14, w13
    mul w14, w14, w15
    asr w14, w14, #8
    add w13, w13, w14

.Lpp_bloom:
    lsr w14, w24, #2
    ldr w15, [x2, w14, uxtw #2]
    cbz w15, .Lpp_vignette

    mov w16, #135
    ubfx w17, w15, #16, #8
    mul w17, w17, w16
    add w11, w11, w17, lsr #8
    cmp w11, w26
    csel w11, w26, w11, gt

    ubfx w17, w15, #8, #8
    mul w17, w17, w16
    add w12, w12, w17, lsr #8
    cmp w12, w26
    csel w12, w26, w12, gt

    and w17, w15, #0xFF
    mul w17, w17, w16
    add w13, w13, w17, lsr #8
    cmp w13, w26
    csel w13, w26, w13, gt

.Lpp_vignette:
    sub w14, w24, #512
    mul w14, w14, w14
    add w14, w0, w14, lsr #10           // r2 = dy2 + ((x-512)^2 >> 10)
    cmp w14, #220
    b.le .Lpp_store

    sub w14, w14, #220
    mov w15, #44
    mul w14, w14, w15
    lsr w14, w14, #8
    cmp w14, #110
    mov w15, #110
    csel w14, w15, w14, gt
    mov w15, #256
    sub w14, w15, w14

    mul w11, w11, w14
    lsr w11, w11, #8
    mul w12, w12, w14
    lsr w12, w12, #8
    mul w13, w13, w14
    lsr w13, w13, #8

.Lpp_store:
    movz w14, #0xFF00, lsl #16
    orr w14, w14, w11, lsl #16
    orr w14, w14, w12, lsl #8
    orr w14, w14, w13
    str w14, [x8], #4
    add x9, x9, #4

    add w24, w24, #1
    cmp w24, #SCREEN_W
    b.lt .Lpp_comp_x

    add w25, w25, #1
    cmp w25, #SCREEN_H
    b.lt .Lpp_comp_y

    ldp x25, x26, [sp, #64]
    ldp x23, x24, [sp, #48]
    ldp x21, x22, [sp, #32]
    ldp x19, x20, [sp, #16]
    ldp x29, x30, [sp], #80
    ret

// ===========================================================================
// COASTERPOLIS: 3D Procedural City Buildings & Shadow Constants
// ===========================================================================
.section __TEXT,__const
.p2align 4
k_city_sh_consts:
    .float 0.5, 0.38, 1.45, 3.50, 6.80, -3.0, 2.0, 0.0

.p2align 4
k_city_lot_cols:
    .long 0xFF64748B, 0xFF2ECC71, 0xFF38BDF8, 0xFFF59E0B
k_city_r_cols:
    .long 0xFFF5EBDC, 0xFFD97757, 0xFF7FA98E, 0xFFE6C27A
    .long 0xFF8B3A2E, 0xFF475569, 0xFF3F624D, 0xFFB45309
k_city_c_cols:
    .long 0xFF3B82F6, 0xFF06B6D4, 0xFF6366F1, 0xFF64748B
    .long 0xFFE0F2FE, 0xFFA5F3FC, 0xFFBAE6FD, 0xFFF8FAFC
k_city_i_cols:
    .long 0xFF94A3B8, 0xFF475569, 0xFFB45309, 0xFF78716C
    .long 0xFFFBBF24

// Dim table per (zone 1..3, lvl 1..3):
// hx_main, hy_main, hx_top, hy_top
.p2align 4
k_city_dims:
    // R (zone 1)
    .float 0.34, 0.68, 0.37, 0.10       // R lvl 1
    .float 0.36, 1.55, 0.25, 0.38       // R lvl 2
    .float 0.38, 2.70, 0.26, 0.52       // R lvl 3
    // C (zone 2)
    .float 0.36, 0.78, 0.39, 0.12       // C lvl 1
    .float 0.38, 1.80, 0.28, 0.48       // C lvl 2
    .float 0.40, 3.30, 0.27, 0.85       // C lvl 3
    // I (zone 3)
    .float 0.37, 0.72, 0.18, 0.18       // I lvl 1
    .float 0.38, 1.65, 0.40, 0.14       // I lvl 2
    .float 0.39, 2.90, 0.24, 0.65       // I lvl 3

.p2align 4
k_city_pad_dims:
    .float 0.44, 0.05, 0.04, 0.46, 0.06, 0.05, 0.08, 0.70

.text
.p2align 2

// ---------------------------------------------------------------------------
// Internal: _render_city_box(arena [x0], cx [s0], cy [s1], cz [s2], hx [s3], hy [s4], hz [s5], col [w1])
// ---------------------------------------------------------------------------
_render_city_box:
    stp x29, x30, [sp, #-64]!
    mov x29, sp
    // [sp, #16..#63] = BoxParams (48B)
    str s0,  [sp, #16 + 0]
    str s1,  [sp, #16 + 4]
    str s2,  [sp, #16 + 8]
    str s3,  [sp, #16 + 12]
    str wzr, [sp, #16 + 16]
    str wzr, [sp, #16 + 20]
    str wzr, [sp, #16 + 24]
    str s4,  [sp, #16 + 28]
    str wzr, [sp, #16 + 32]
    str wzr, [sp, #16 + 36]
    str wzr, [sp, #16 + 40]
    str s5,  [sp, #16 + 44]

    mov w2, w1
    add x1, sp, #16
    bl _render_draw_box
    ldp x29, x30, [sp], #64
    ret

// ---------------------------------------------------------------------------
// void _render_city(void *arena [x0])
// Renders all zoned R/C/I lots and multi-part architectural buildings
// ---------------------------------------------------------------------------
.global _render_city
_render_city:
    stp x29, x30, [sp, #-112]!
    mov x29, sp
    stp x19, x20, [sp, #16]
    stp x21, x22, [sp, #32]
    stp x23, x24, [sp, #48]
    stp x25, x26, [sp, #64]
    stp x27, x28, [sp, #80]
    stp d8, d9, [sp, #96]
    sub sp, sp, #48
    stp d10, d11, [sp, #0]
    stp d12, d13, [sp, #16]
    stp d14, d15, [sp, #32]

    mov x19, x0
    ADD_PAGE x20, x19, OFF_CITY
    add x21, x19, #OFF_ENGINE
    add x21, x21, #ENG_VIEW_MAT

    adrp x27, k_city_sh_consts@PAGE
    add x27, x27, k_city_sh_consts@PAGEOFF
    adrp x28, k_city_pad_dims@PAGE
    add x28, x28, k_city_pad_dims@PAGEOFF

    mov w22, #1                         // gz = 1..46
.Lrcy_z:
    mov w23, #1                         // gx = 1..46
.Lrcy_x:
    lsl w0, w22, #6
    add w0, w0, w23
    add x1, x20, w0, uxtw #3
    ldrb w24, [x1, #CITY_ZONE]
    cbz w24, .Lrcy_next
    ldrb w25, [x1, #CITY_LVL]
    ldrb w26, [x1, #CITY_VAR]
    and w26, w26, #3

    ldr s11, [x27, #0]                  // 0.5
    scvtf s8, w23
    fadd s8, s8, s11                    // cx
    scvtf s9, w22
    fadd s9, s9, s11                    // cz

    mov x0, x19
    fmov s0, s8
    fmov s1, s9
    bl _math_terrain_height
    fmov s10, s0                        // hy

    // Quick near-plane reject: vz = row2 . (cx, hy + 2.0, cz, 1.0)
    ldr s0, [x27, #24]                  // 2.0
    fadd s0, s10, s0
    ldp s1, s2, [x21, #32]
    ldp s3, s4, [x21, #40]
    fmul s5, s1, s8
    fmadd s5, s2, s0, s5
    fmadd s5, s3, s9, s5
    fadd s5, s5, s4
    ldr s6, [x27, #20]                  // -3.0
    fcmp s5, s6
    b.lt .Lrcy_next

    // 1) Draw lot base pad
    adrp x2, k_city_lot_cols@PAGE
    add x2, x2, k_city_lot_cols@PAGEOFF
    cbz w25, .Lrcy_empty_pad

    ldr w1, [x2, #0]                    // concrete plinth 0xFF64748B
    ldr s3, [x28, #12]                  // 0.46
    ldr s4, [x28, #16]                  // 0.06
    ldr s0, [x28, #20]                  // 0.05
    b 1f
.Lrcy_empty_pad:
    ldr w1, [x2, w24, uxtw #2]          // vibrant zone color
    ldr s3, [x28, #0]                   // 0.44
    ldr s4, [x28, #4]                   // 0.05
    ldr s0, [x28, #8]                   // 0.04
1:
    fadd s1, s10, s0                    // cy = hy + lift
    mov x0, x19
    fmov s0, s8
    fmov s2, s9
    fmov s5, s3
    bl _render_city_box

    cbz w25, .Lrcy_next

    // 2) Draw main building body & upper crown/tier from k_city_dims[(zone-1)*3 + (lvl-1)]
    sub w0, w24, #1
    mov w1, #3
    mul w0, w0, w1
    sub w1, w25, #1
    add w0, w0, w1
    lsl w0, w0, #4                      // * 16B
    adrp x2, k_city_dims@PAGE
    add x2, x2, k_city_dims@PAGEOFF
    add x2, x2, w0, uxtw
    ldr s12, [x2, #0]                   // hx_main
    ldr s13, [x2, #4]                   // hy_main
    ldr s14, [x2, #8]                   // hx_top
    ldr s15, [x2, #12]                  // hy_top

    // Pick body & crown colors by zone (1=R, 2=C, 3=I) & variant (0..3)
    cmp w24, #ZONE_R
    b.ne .Lrcy_col_c
    adrp x3, k_city_r_cols@PAGE
    add x3, x3, k_city_r_cols@PAGEOFF
    ldr w1, [x3, w26, uxtw #2]
    add w4, w26, #4
    ldr w2, [x3, w4, uxtw #2]
    b .Lrcy_draw_bldg
.Lrcy_col_c:
    cmp w24, #ZONE_C
    b.ne .Lrcy_col_i
    adrp x3, k_city_c_cols@PAGE
    add x3, x3, k_city_c_cols@PAGEOFF
    ldr w1, [x3, w26, uxtw #2]
    add w4, w26, #4
    ldr w2, [x3, w4, uxtw #2]
    b .Lrcy_draw_bldg
.Lrcy_col_i:
    adrp x3, k_city_i_cols@PAGE
    add x3, x3, k_city_i_cols@PAGEOFF
    ldr w1, [x3, w26, uxtw #2]
    ldr w2, [x3, #16]                   // amber accent

.Lrcy_draw_bldg:
    str w2, [sp, #-16]!

    // Main body center y = hy + 0.05 + hy_main
    ldr s0, [x28, #20]                  // 0.05
    fadd s1, s10, s0
    fadd s1, s1, s13
    mov x0, x19
    fmov s0, s8
    fmov s2, s9
    fmov s3, s12
    fmov s4, s13
    fmov s5, s12
    bl _render_city_box

    // Upper tier / roof crown center y = hy + 0.05 + 2*hy_main + hy_top
    ldr w1, [sp], #16
    ldr s0, [x28, #20]                  // 0.05
    fadd s1, s10, s0
    fadd s1, s1, s13
    fadd s1, s1, s13
    fadd s1, s1, s15
    mov x0, x19
    fmov s0, s8
    fmov s2, s9
    fmov s3, s14
    fmov s4, s15
    fmov s5, s14
    bl _render_city_box

    // Commercial Level 3 gleaming spire
    cmp w24, #ZONE_C
    b.ne .Lrcy_next
    cmp w25, #3
    b.ne .Lrcy_next
    ldr s0, [x28, #20]                  // 0.05
    fadd s1, s10, s0
    fadd s1, s1, s13
    fadd s1, s1, s13
    fadd s1, s1, s15
    fadd s1, s1, s15
    ldr s4, [x28, #28]                  // 0.70 half spire height
    fadd s1, s1, s4
    ldr s3, [x28, #24]                  // 0.08 spire width
    fmov s5, s3
    mov x0, x19
    fmov s0, s8
    fmov s2, s9
    LOAD_U32 w1, 0xFFF8FAFC
    bl _render_city_box

.Lrcy_next:
    add w23, w23, #1
    cmp w23, #46
    b.le .Lrcy_x
    add w22, w22, #1
    cmp w22, #46
    b.le .Lrcy_z

    ldp d14, d15, [sp, #32]
    ldp d12, d13, [sp, #16]
    ldp d10, d11, [sp, #0]
    add sp, sp, #48
    ldp d8, d9, [sp, #96]
    ldp x27, x28, [sp, #80]
    ldp x25, x26, [sp, #64]
    ldp x23, x24, [sp, #48]
    ldp x21, x22, [sp, #32]
    ldp x19, x20, [sp, #16]
    ldp x29, x30, [sp], #112
    ret

// ===========================================================================
// Icon UI & 3x5 Bitmap Font Data + Drawing Helpers
// ===========================================================================
.data
.p2align 3
k_ui_icons:
    // 0: Camera / Orbit
    .byte 0x3C, 0x42, 0x99, 0xBD, 0xBD, 0x99, 0x42, 0x3C
    // 1: Raise Land
    .byte 0x18, 0x3C, 0x7E, 0x18, 0x18, 0x18, 0x00, 0xFF
    // 2: Lower Land
    .byte 0xFF, 0x00, 0x18, 0x18, 0x18, 0x7E, 0x3C, 0x18
    // 3: Coaster Track
    .byte 0x00, 0x3C, 0x42, 0x81, 0xFF, 0x42, 0x42, 0xE7
    // 4: Residential House (R)
    .byte 0x18, 0x3C, 0x7E, 0xFF, 0x7E, 0x66, 0x66, 0x7E
    // 5: Commercial Skyscraper (C)
    .byte 0x0E, 0x0A, 0x6E, 0x4A, 0x6F, 0x4A, 0x6F, 0x7F
    // 6: Industrial Factory (I)
    .byte 0x06, 0x06, 0x26, 0x66, 0xEE, 0xFF, 0xDB, 0xFF
    // 7: Bulldozer (X)
    .byte 0xC3, 0xE7, 0x7E, 0x3C, 0x3C, 0x7E, 0xE7, 0xC3
    // 8: Board Ride POV (coaster car + rider)
    .byte 0x30, 0x30, 0x79, 0xFF, 0xFF, 0x7E, 0x24, 0x00
    // 9: Next Ride (>>)
    .byte 0x00, 0x88, 0xCC, 0xEE, 0xEE, 0xCC, 0x88, 0x00
    // 10: Pause (||)
    .byte 0x00, 0x66, 0x66, 0x66, 0x66, 0x66, 0x66, 0x00
    // 11: Reset (circular arrow)
    .byte 0x3C, 0x46, 0x87, 0x80, 0x81, 0x42, 0x3C, 0x00
    // 12: Exit Ride (door + arrow)
    .byte 0xF0, 0x94, 0x9E, 0x9F, 0x9E, 0x94, 0xF0, 0x00
    // 13: Play (triangle)
    .byte 0x00, 0x60, 0x78, 0x7E, 0x78, 0x60, 0x00, 0x00

.p2align 1
k_font3x5:
    // 0..9
    .hword 7*4096 + 5*512 + 5*64 + 5*8 + 7
    .hword 2*4096 + 6*512 + 2*64 + 2*8 + 7
    .hword 7*4096 + 1*512 + 7*64 + 4*8 + 7
    .hword 7*4096 + 1*512 + 7*64 + 1*8 + 7
    .hword 5*4096 + 5*512 + 7*64 + 1*8 + 1
    .hword 7*4096 + 4*512 + 7*64 + 1*8 + 7
    .hword 7*4096 + 4*512 + 7*64 + 5*8 + 7
    .hword 7*4096 + 1*512 + 1*64 + 2*8 + 2
    .hword 7*4096 + 5*512 + 7*64 + 5*8 + 7
    .hword 7*4096 + 5*512 + 7*64 + 1*8 + 7
    // A..Z (10..35)
    .hword 2*4096 + 5*512 + 7*64 + 5*8 + 5
    .hword 6*4096 + 5*512 + 6*64 + 5*8 + 6
    .hword 7*4096 + 4*512 + 4*64 + 4*8 + 7
    .hword 6*4096 + 5*512 + 5*64 + 5*8 + 6
    .hword 7*4096 + 4*512 + 6*64 + 4*8 + 7
    .hword 7*4096 + 4*512 + 6*64 + 4*8 + 4
    .hword 7*4096 + 4*512 + 5*64 + 5*8 + 7
    .hword 5*4096 + 5*512 + 7*64 + 5*8 + 5
    .hword 7*4096 + 2*512 + 2*64 + 2*8 + 7
    .hword 1*4096 + 1*512 + 1*64 + 5*8 + 7
    .hword 5*4096 + 5*512 + 6*64 + 5*8 + 5
    .hword 4*4096 + 4*512 + 4*64 + 4*8 + 7
    .hword 5*4096 + 7*512 + 7*64 + 5*8 + 5
    .hword 7*4096 + 5*512 + 5*64 + 5*8 + 5
    .hword 2*4096 + 5*512 + 5*64 + 5*8 + 2
    .hword 7*4096 + 5*512 + 7*64 + 4*8 + 4
    .hword 7*4096 + 5*512 + 5*64 + 7*8 + 1
    .hword 6*4096 + 5*512 + 6*64 + 5*8 + 5
    .hword 7*4096 + 4*512 + 7*64 + 1*8 + 7
    .hword 7*4096 + 2*512 + 2*64 + 2*8 + 2
    .hword 5*4096 + 5*512 + 5*64 + 5*8 + 7
    .hword 5*4096 + 5*512 + 5*64 + 2*8 + 2
    .hword 5*4096 + 5*512 + 7*64 + 7*8 + 5
    .hword 5*4096 + 5*512 + 2*64 + 5*8 + 5
    .hword 5*4096 + 5*512 + 2*64 + 2*8 + 2
    .hword 7*4096 + 1*512 + 2*64 + 4*8 + 7
    // 36:$  37:+  38:-  39::  40:/
    .hword 2*4096 + 7*512 + 6*64 + 3*8 + 2
    .hword 0*4096 + 2*512 + 7*64 + 2*8 + 0
    .hword 0*4096 + 0*512 + 7*64 + 0*8 + 0
    .hword 0*4096 + 2*512 + 0*64 + 2*8 + 0
    .hword 1*4096 + 1*512 + 2*64 + 4*8 + 4

.p2align 2
k_dock_colors:
    .long 0xFFE2E8F0, 0xFF38BDF8, 0xFFFB923C, 0xFFFACC15
    .long 0xFF4ADE80, 0xFF60A5FA, 0xFFFBBF24, 0xFFEF4444
    .long 0xFFA855F7, 0xFFC084FC, 0xFFF59E0B, 0xFF94A3B8

k_tip_0:    .asciz "CAMERA"
k_tip_1:    .asciz "RAISE LAND"
k_tip_2:    .asciz "LOWER LAND"
k_tip_3:    .asciz "COASTER $250"
k_tip_4:    .asciz "ZONE RES $100"
k_tip_5:    .asciz "ZONE COM $150"
k_tip_6:    .asciz "ZONE IND $150"
k_tip_7:    .asciz "BULLDOZE +$25"
k_tip_8:    .asciz "RIDE POV"
k_tip_8x:   .asciz "EXIT RIDE"
k_tip_9:    .asciz "NEXT RIDE"
k_tip_10:   .asciz "PAUSE"
k_tip_10p:  .asciz "PLAY"
k_tip_11:   .asciz "RESET PARK"

k_str_free:   .asciz ""
k_str_r1:     .asciz "COASTER"
k_str_r2:     .asciz "FERRIS WHEEL"
k_str_r3:     .asciz "CAROUSEL"
k_str_r4:     .asciz "VIKING SHIP"
k_str_r5:     .asciz "DROP TOWER"
k_str_dollar: .asciz "$"
k_str_pop:    .asciz "POP "
k_str_paused: .asciz "PAUSED"
k_str_t:      .asciz "T"
k_str_n:      .asciz "N"
k_str_h:      .asciz "H"

.p2align 3
k_dock_tip_ptrs:
    .quad k_tip_0, k_tip_1, k_tip_2, k_tip_3
    .quad k_tip_4, k_tip_5, k_tip_6, k_tip_7
    .quad k_tip_8, k_tip_9, k_tip_10, k_tip_11

k_ride_name_ptrs:
    .quad k_str_free, k_str_r1, k_str_r2, k_str_r3, k_str_r4, k_str_r5

.text
.p2align 2

// ---------------------------------------------------------------------------
// void _render_draw_icon8x8(void *fb [x0], int x [w1], int y [w2],
//                           int scale [w3], int icon_id [w4], uint32_t col [w5])
// ---------------------------------------------------------------------------
_render_draw_icon8x8:
    stp x29, x30, [sp, #-96]!
    mov x29, sp
    stp x19, x20, [sp, #16]
    stp x21, x22, [sp, #32]
    stp x23, x24, [sp, #48]
    stp x25, x26, [sp, #64]
    stp x27, x28, [sp, #80]

    mov x19, x0
    mov w20, w1
    mov w21, w2
    mov w22, w3
    mov w24, w5

    adrp x23, k_ui_icons@PAGE
    add x23, x23, k_ui_icons@PAGEOFF
    add x23, x23, w4, uxtw #3

    mov w25, #0                         // row = 0..7
.Lico_row:
    ldrb w26, [x23, w25, uxtw]
    cbz w26, .Lico_next_row
    mov w27, #0                         // col = 0..7
    mov w28, #0x80
.Lico_col:
    tst w26, w28
    b.eq .Lico_next_col
    mov x0, x19
    madd w1, w27, w22, w20
    madd w2, w25, w22, w21
    mov w3, w22
    mov w4, w22
    mov w5, w24
    bl _render_fill_rect
.Lico_next_col:
    lsr w28, w28, #1
    add w27, w27, #1
    cmp w27, #8
    b.lt .Lico_col
.Lico_next_row:
    add w25, w25, #1
    cmp w25, #8
    b.lt .Lico_row

    ldp x27, x28, [sp, #80]
    ldp x25, x26, [sp, #64]
    ldp x23, x24, [sp, #48]
    ldp x21, x22, [sp, #32]
    ldp x19, x20, [sp, #16]
    ldp x29, x30, [sp], #96
    ret

// ---------------------------------------------------------------------------
// int _render_draw_text(void *fb [x0], int x [w1], int y [w2],
//                       int scale [w3], const char *str [x4], uint32_t col [w5])
// Returns final cur_x in w0.
// ---------------------------------------------------------------------------
_render_draw_text:
    stp x29, x30, [sp, #-96]!
    mov x29, sp
    stp x19, x20, [sp, #16]
    stp x21, x22, [sp, #32]
    stp x23, x24, [sp, #48]
    stp x25, x26, [sp, #64]
    stp x27, x28, [sp, #80]

    mov x19, x0
    mov w20, w1                         // cur_x
    mov w21, w2                         // base_y
    mov w22, w3                         // scale
    mov x23, x4                         // str
    mov w24, w5                         // col
    adrp x26, k_font3x5@PAGE
    add x26, x26, k_font3x5@PAGEOFF

.Ltxt_loop:
    ldrb w6, [x23], #1
    cbz w6, .Ltxt_done
    cmp w6, #' '
    b.eq .Ltxt_advance
    cmp w6, #'0'
    b.lt .Ltxt_sym
    cmp w6, #'9'
    b.gt 1f
    sub w7, w6, #'0'
    b .Ltxt_glyph
1:
    cmp w6, #'A'
    b.lt .Ltxt_sym
    cmp w6, #'Z'
    b.gt 2f
    sub w7, w6, #'A'
    add w7, w7, #10
    b .Ltxt_glyph
2:
    cmp w6, #'a'
    b.lt .Ltxt_advance
    cmp w6, #'z'
    b.gt .Ltxt_advance
    sub w7, w6, #'a'
    add w7, w7, #10
    b .Ltxt_glyph
.Ltxt_sym:
    mov w7, #36
    cmp w6, #'$'
    b.eq .Ltxt_glyph
    mov w7, #37
    cmp w6, #'+'
    b.eq .Ltxt_glyph
    mov w7, #38
    cmp w6, #'-'
    b.eq .Ltxt_glyph
    mov w7, #39
    cmp w6, #':'
    b.eq .Ltxt_glyph
    mov w7, #40
    cmp w6, #'/'
    b.ne .Ltxt_advance

.Ltxt_glyph:
    ldrh w25, [x26, w7, uxtw #1]
    mov w27, #0                         // row = 0..4
.Ltxt_row:
    mov w28, #0                         // col = 0..2
.Ltxt_col:
    mov w6, #3
    mul w7, w27, w6
    add w7, w7, w28
    mov w8, #14
    sub w8, w8, w7
    lsr w9, w25, w8
    tst w9, #1
    b.eq .Ltxt_next_bit
    mov x0, x19
    madd w1, w28, w22, w20
    madd w2, w27, w22, w21
    mov w3, w22
    mov w4, w22
    mov w5, w24
    bl _render_fill_rect
.Ltxt_next_bit:
    add w28, w28, #1
    cmp w28, #3
    b.lt .Ltxt_col
    add w27, w27, #1
    cmp w27, #5
    b.lt .Ltxt_row

.Ltxt_advance:
    lsl w7, w22, #2                     // cur_x += scale * 4
    add w20, w20, w7
    b .Ltxt_loop

.Ltxt_done:
    mov w0, w20
    ldp x27, x28, [sp, #80]
    ldp x25, x26, [sp, #64]
    ldp x23, x24, [sp, #48]
    ldp x21, x22, [sp, #32]
    ldp x19, x20, [sp, #16]
    ldp x29, x30, [sp], #96
    ret

// ---------------------------------------------------------------------------
// int _render_draw_uint(void *fb [x0], int x [w1], int y [w2],
//                       int scale [w3], uint32_t val [w4], uint32_t col [w5])
// Returns final cur_x in w0.
// ---------------------------------------------------------------------------
_render_draw_uint:
    stp x29, x30, [sp, #-32]!
    mov x29, sp

    add x6, sp, #31                     // end of 16B buf in frame [16..31]
    strb wzr, [x6]
    mov w7, #10
.Ldu_loop:
    udiv w8, w4, w7
    msub w9, w8, w7, w4
    add w9, w9, #'0'
    sub x6, x6, #1
    strb w9, [x6]
    mov w4, w8
    cbnz w4, .Ldu_loop

    mov x4, x6
    bl _render_draw_text

    ldp x29, x30, [sp], #32
    ret
