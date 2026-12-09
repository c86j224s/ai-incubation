.include "arena.inc"

.section __TEXT,__const
.p2align 2
k_cam_tx:       .float 24.0
k_cam_ty:       .float 2.0
k_cam_tz:       .float 24.0
k_cam_yaw:      .float 0.785398         // 45 deg
k_cam_pitch:    .float 0.58             // ~33 deg down
k_cam_dist:     .float 38.0
k_focal:        .float 780.0
k_sun_x:        .float 0.480000
k_sun_y:        .float 0.420000
k_sun_z:        .float 0.770195

k_pan_speed:    .float 18.0
k_pan_fast:     .float 36.0
k_yaw_speed:    .float 1.6
k_mouse_sens:   .float 0.006
k_wheel_sens:   .float 2.5
k_pitch_min:    .float 0.18
k_pitch_max:    .float 1.35
k_dist_min:     .float 8.0
k_dist_max:     .float 75.0
k_bound_min:    .float 2.0
k_bound_max:    .float 46.0
k_eps_xz:       .float 0.0001

// Terrain sculpting constants
k_h_base:       .float 1.0
k_ne_cx:        .float 38.0
k_ne_cz:        .float 12.0
k_ne_r2:        .float 130.0
k_ne_amp:       .float 8.2
k_nw_cx:        .float 10.0
k_nw_cz:        .float 38.0
k_nw_r2:        .float 100.0
k_nw_amp:       .float 5.6
k_se_cx:        .float 37.0
k_se_cz:        .float 37.0
k_se_r2:        .float 90.0
k_se_amp:       .float 4.6
k_pond_cx:      .float 11.0
k_pond_cz:      .float 12.0
k_pond_r2:      .float 28.0
k_queue_x:      .float 24.5
k_queue_z:      .float 21.5
k_brush_r:      .float 4.0
k_brush_r2:     .float 16.0
k_brush_str:    .float 6.0
k_brush_hmin:   .float 0.2
k_brush_hmax:   .float 16.0
k_node_lift:    .float 3.5
k_ride_pick_r2: .float 42.25
k_lyaw_lim:     .float -1.45, 1.45, -0.65, 0.65
k_ride_centers:
    .float 14.2, 24.8                   // mode 2: Ferris Wheel
    .float 35.2, 23.8                   // mode 3: Carousel
    .float 23.5, 11.8                   // mode 4: Viking Ship
    .float 32.8, 32.0                   // mode 5: Drop Tower

.text
.p2align 2

// ---------------------------------------------------------------------------
// void _reset_camera(void *arena [x0])
// ---------------------------------------------------------------------------
_reset_camera:
    add x1, x0, #OFF_ENGINE
    adrp x2, k_cam_tx@PAGE
    add x2, x2, k_cam_tx@PAGEOFF
    ldr s0, [x2, #0]
    str s0, [x1, #ENG_CAM_TX]
    ldr s0, [x2, #4]
    str s0, [x1, #ENG_CAM_TY]
    ldr s0, [x2, #8]
    str s0, [x1, #ENG_CAM_TZ]
    ldr s0, [x2, #12]
    str s0, [x1, #ENG_CAM_YAW]
    ldr s0, [x2, #16]
    str s0, [x1, #ENG_CAM_PITCH]
    ldr s0, [x2, #20]
    str s0, [x1, #ENG_CAM_DIST]
    ldr s0, [x2, #24]
    str s0, [x1, #ENG_FOCAL]
    ldr s0, [x2, #28]
    str s0, [x1, #ENG_SUN_X]
    ldr s0, [x2, #32]
    str s0, [x1, #ENG_SUN_Y]
    ldr s0, [x2, #36]
    str s0, [x1, #ENG_SUN_Z]
    str wzr, [x1, #ENG_RIDE_MODE]
    str wzr, [x1, #ENG_PREV_F]
    str wzr, [x1, #ENG_PREV_TAB]
    str wzr, [x1, #ENG_RIDE_LYAW]
    str wzr, [x1, #ENG_RIDE_LPITCH]
    mov w2, #-1
    str w2, [x1, #ENG_UI_HOVER]
    ret

// ---------------------------------------------------------------------------
// void _init_terrain(void *arena [x0])
// Generates 49x49 heightmap at OFF_TERRAIN_H and tile types at OFF_TERRAIN_T
// ---------------------------------------------------------------------------
.global _init_terrain
_init_terrain:
    stp x29, x30, [sp, #-16]!
    mov x29, sp

    ADD_PAGE x1, x0, OFF_TERRAIN_H
    ADD_PAGE x2, x0, OFF_TERRAIN_T
    adrp x3, k_h_base@PAGE
    add x3, x3, k_h_base@PAGEOFF
    ldr s16, [x3, #0]                   // 1.0 base
    fmov s17, wzr                       // 0.0

    mov w4, #0                          // iz = 0..48
.Lterr_z:
    mov w5, #0                          // ix = 0..48
.Lterr_x:
    scvtf s0, w5                        // x
    scvtf s1, w4                        // z
    fmov s2, s16                        // h = 1.0

    // NE mountain hill
    ldr s3, [x3, #4]
    ldr s4, [x3, #8]
    ldr s5, [x3, #12]
    ldr s6, [x3, #16]
    fsub s7, s0, s3
    fsub s18, s1, s4
    fmul s7, s7, s7
    fmadd s7, s18, s18, s7
    fdiv s7, s7, s5
    fsub s7, s16, s7
    fmax s7, s7, s17
    fmul s7, s7, s7
    fmadd s2, s7, s6, s2

    // NW hill
    ldr s3, [x3, #20]
    ldr s4, [x3, #24]
    ldr s5, [x3, #28]
    ldr s6, [x3, #32]
    fsub s7, s0, s3
    fsub s18, s1, s4
    fmul s7, s7, s7
    fmadd s7, s18, s18, s7
    fdiv s7, s7, s5
    fsub s7, s16, s7
    fmax s7, s7, s17
    fmul s7, s7, s7
    fmadd s2, s7, s6, s2

    // SE hill
    ldr s3, [x3, #36]
    ldr s4, [x3, #40]
    ldr s5, [x3, #44]
    ldr s6, [x3, #48]
    fsub s7, s0, s3
    fsub s18, s1, s4
    fmul s7, s7, s7
    fmadd s7, s18, s18, s7
    fdiv s7, s7, s5
    fsub s7, s16, s7
    fmax s7, s7, s17
    fmul s7, s7, s7
    fmadd s2, s7, s6, s2

    // Central plaza & ride pad flattening
    mov w6, #TILE_GRASS
    cmp w5, #17
    b.lt .Lchk_pad_car
    cmp w5, #31
    b.gt .Lchk_pad_car
    cmp w4, #17
    b.lt .Lchk_pad_car
    cmp w4, #31
    b.gt .Lchk_pad_car
    fmov s2, s16                        // flat 1.0 in central park
    b .Lchk_pond

.Lchk_pad_car:
    // Carousel pad: ix in [31..38], iz in [21..27]
    cmp w5, #31
    b.lt .Lchk_pad_vik
    cmp w5, #38
    b.gt .Lchk_pad_vik
    cmp w4, #21
    b.lt .Lchk_pad_vik
    cmp w4, #27
    b.gt .Lchk_pad_vik
    fmov s2, s16
    b .Lchk_pond

.Lchk_pad_vik:
    // Viking Ship pad: ix in [20..27], iz in [9..17]
    cmp w5, #20
    b.lt .Lchk_pad_drop
    cmp w5, #27
    b.gt .Lchk_pad_drop
    cmp w4, #9
    b.lt .Lchk_pad_drop
    cmp w4, #17
    b.gt .Lchk_pad_drop
    fmov s2, s16
    b .Lchk_pond

.Lchk_pad_drop:
    // Gyro Drop pad: ix in [30..35], iz in [29..35]
    cmp w5, #30
    b.lt .Lchk_pond
    cmp w5, #35
    b.gt .Lchk_pond
    cmp w4, #29
    b.lt .Lchk_pond
    cmp w4, #35
    b.gt .Lchk_pond
    fmov s2, s16

.Lchk_pond:
    // SW pond centered at (11, 12)
    ldr s3, [x3, #52]
    ldr s4, [x3, #56]
    ldr s5, [x3, #60]
    fsub s7, s0, s3
    fsub s18, s1, s4
    fmul s7, s7, s7
    fmadd s7, s18, s18, s7
    fcmp s7, s5
    b.ge .Lchk_paths
    fmov s2, s17                        // pond height = 0.0
    mov w6, #TILE_WATER
    b .Lstore_cell

.Lchk_paths:
    // West promenade to Ferris wheel: iz == 24..25, ix in [15..18]
    cmp w4, #24
    b.lt .Lchk_east_ave
    cmp w4, #25
    b.gt .Lchk_east_ave
    cmp w5, #15
    b.lt .Lchk_east_ave
    cmp w5, #18
    b.le .Lset_path

.Lchk_east_ave:
    // East Carousel avenue: iz == 23..24, ix in [30..33]
    cmp w4, #23
    b.lt .Lchk_south_ave
    cmp w4, #24
    b.gt .Lchk_south_ave
    cmp w5, #30
    b.lt .Lchk_south_ave
    cmp w5, #33
    b.le .Lset_path

.Lchk_south_ave:
    // South Viking avenue: ix == 23..24, iz in [14..18]
    cmp w5, #23
    b.lt .Lchk_drop_ave
    cmp w5, #24
    b.gt .Lchk_drop_ave
    cmp w4, #14
    b.lt .Lchk_drop_ave
    cmp w4, #18
    b.le .Lset_path

.Lchk_drop_ave:
    // NE Gyro Drop avenue: ix in [30..31], iz in [29..31]
    cmp w5, #30
    b.lt .Lchk_main_plaza
    cmp w5, #31
    b.gt .Lchk_main_plaza
    cmp w4, #29
    b.lt .Lchk_main_plaza
    cmp w4, #31
    b.le .Lset_path

.Lchk_main_plaza:
    // Park path loop: ix in [18..30], iz in [18..30]
    cmp w5, #18
    b.lt .Lstore_cell
    cmp w5, #30
    b.gt .Lstore_cell
    cmp w4, #18
    b.lt .Lstore_cell
    cmp w4, #30
    b.gt .Lstore_cell

    // Station pad: 22..26 x 18..19
    cmp w4, #19
    b.gt .Lchk_queue
    cmp w5, #22
    b.lt .Lchk_ring
    cmp w5, #26
    b.gt .Lchk_ring
    mov w6, #TILE_STATION
    b .Lstore_cell

.Lchk_queue:
    // Queue line: ix == 24, iz in 20..22
    cmp w5, #24
    b.ne .Lchk_courtyard
    cmp w4, #20
    b.lt .Lchk_courtyard
    cmp w4, #22
    b.gt .Lchk_courtyard
    mov w6, #TILE_QUEUE
    b .Lstore_cell

.Lchk_courtyard:
    // Spacious central courtyard: ix in [21..27], iz in [24..27]
    cmp w5, #21
    b.lt .Lchk_ring
    cmp w5, #27
    b.gt .Lchk_ring
    cmp w4, #24
    b.lt .Lchk_ring
    cmp w4, #27
    b.le .Lset_path

.Lchk_ring:
    // Ring road + central avenues
    cmp w5, #18
    b.eq .Lset_path
    cmp w5, #30
    b.eq .Lset_path
    cmp w4, #18
    b.eq .Lset_path
    cmp w4, #30
    b.eq .Lset_path
    cmp w4, #24
    b.eq .Lset_path
    cmp w5, #24
    b.ne .Lstore_cell
    cmp w4, #23
    b.lt .Lstore_cell
.Lset_path:
    mov w6, #TILE_PATH

.Lstore_cell:
    lsl w7, w4, #6
    add w7, w7, w5
    str s2, [x1, w7, uxtw #2]
    strb w6, [x2, w7, uxtw]

    add w5, w5, #1
    cmp w5, #TERRAIN_N
    b.lt .Lterr_x
    add w4, w4, #1
    cmp w4, #TERRAIN_N
    b.lt .Lterr_z

    ldp x29, x30, [sp], #16
    ret

// ---------------------------------------------------------------------------
// void _asm_init(void *arena [x0])
// ---------------------------------------------------------------------------
.global _asm_init
_asm_init:
    stp x29, x30, [sp, #-32]!
    mov x29, sp
    str x19, [sp, #16]
    mov x19, x0

    add x1, x19, #OFF_ENGINE
    LOAD_U32 w2, 0xCAFEBABE
    str w2, [x1, #ENG_RNG]
    str wzr, [x1, #ENG_TOOL]
    str wzr, [x1, #ENG_PAUSED]
    str wzr, [x1, #ENG_TICKS]

    adrp x2, k_queue_x@PAGE
    add x2, x2, k_queue_x@PAGEOFF
    ldp s0, s1, [x2]
    str s0, [x1, #ENG_QUEUE_X]
    str s1, [x1, #ENG_QUEUE_Z]

    mov x0, x19
    bl _math_init_luts

    mov x0, x19
    bl _reset_camera

    mov x0, x19
    bl _init_terrain

    mov x0, x19
    bl _physics_init

    mov x0, x19
    bl _guests_init

    mov x0, x19
    bl _city_init

    mov x0, x19
    bl _math_build_camera

    ldr x19, [sp, #16]
    ldp x29, x30, [sp], #32
    ret

// ---------------------------------------------------------------------------
// void _apply_terrain_brush(void *arena [x0], float hx [s0], float hz [s1], float delta [s2])
// Raises/lowers grass terrain vertices in radius 4.0 and updates coaster track
// ---------------------------------------------------------------------------
_apply_terrain_brush:
    stp x29, x30, [sp, #-48]!
    mov x29, sp
    stp x19, x20, [sp, #16]
    stp x21, x22, [sp, #32]

    mov x19, x0
    ADD_PAGE x20, x19, OFF_TERRAIN_H
    ADD_PAGE x21, x19, OFF_TERRAIN_T

    adrp x1, k_brush_r@PAGE
    add x1, x1, k_brush_r@PAGEOFF
    ldr s3, [x1, #0]                    // 4.0
    ldr s4, [x1, #4]                    // 16.0
    ldr s5, [x1, #12]                   // 0.2
    ldr s6, [x1, #16]                   // 16.0
    fmov s7, #1.0

    fsub s16, s0, s3
    fcvtms w2, s16
    cmp w2, #1
    mov w3, #1
    csel w2, w3, w2, lt                 // ix_min

    fadd s16, s0, s3
    fcvtps w3, s16
    cmp w3, #47
    mov w4, #47
    csel w3, w4, w3, gt                 // ix_max

    fsub s16, s1, s3
    fcvtms w4, s16
    cmp w4, #1
    mov w5, #1
    csel w4, w5, w4, lt                 // iz_min

    fadd s16, s1, s3
    fcvtps w5, s16
    cmp w5, #47
    mov w6, #47
    csel w5, w6, w5, gt                 // iz_max

    mov w6, w4                          // iz
.Lbr_z:
    cmp w6, w5
    b.gt .Lbr_rebuild
    mov w7, w2                          // ix
.Lbr_x:
    cmp w7, w3
    b.gt .Lbr_next_z

    lsl w8, w6, #6
    add w8, w8, w7
    ldrb w9, [x21, w8, uxtw]
    cbnz w9, .Lbr_next_x                // only sculpt grass tiles

    scvtf s16, w7
    fsub s16, s16, s0                   // dx
    scvtf s17, w6
    fsub s17, s17, s1                   // dz
    fmul s18, s16, s16
    fmadd s18, s17, s17, s18            // d2
    fcmp s18, s4
    b.ge .Lbr_next_x

    fdiv s18, s18, s4
    fsub s18, s7, s18                   // falloff = 1 - d2/16
    ldr s19, [x20, w8, uxtw #2]
    fmadd s19, s2, s18, s19
    fmax s19, s19, s5
    fmin s19, s19, s6
    str s19, [x20, w8, uxtw #2]

.Lbr_next_x:
    add w7, w7, #1
    b .Lbr_x
.Lbr_next_z:
    add w6, w6, #1
    b .Lbr_z

.Lbr_rebuild:
    mov x0, x19
    bl _physics_rebuild_track

    ldp x21, x22, [sp, #32]
    ldp x19, x20, [sp, #16]
    ldp x29, x30, [sp], #48
    ret

// ---------------------------------------------------------------------------
// void _asm_tick(void *arena [x0])
// ---------------------------------------------------------------------------
.global _asm_tick
_asm_tick:
    stp x29, x30, [sp, #-48]!
    mov x29, sp
    stp x19, x20, [sp, #16]
    stp x21, x22, [sp, #32]

    mov x19, x0
    add x20, x19, #OFF_ENGINE

    // Increment sim ticks
    ldr w1, [x20, #ENG_TICKS]
    add w1, w1, #1
    str w1, [x20, #ENG_TICKS]

    // Hit-test bottom Icon UI dock: [168, 856) x [696, 760), 12 buttons at x=180+i*56, y=704, 48x48
    mov w21, #0                         // ui_captured = 0
    mov w22, #-1                        // ui_hover = -1
    ldr w3, [x19, #IN_MX]
    ldr w4, [x19, #IN_MY]
    cmp w3, #168
    b.lt .Lui_store_hover
    cmp w3, #856
    b.ge .Lui_store_hover
    cmp w4, #696
    b.lt .Lui_store_hover
    cmp w4, #760
    b.ge .Lui_store_hover
    mov w21, #1
    cmp w3, #180
    b.lt .Lui_store_hover
    cmp w4, #704
    b.lt .Lui_store_hover
    cmp w4, #752
    b.ge .Lui_store_hover
    sub w5, w3, #180
    mov w6, #56
    udiv w7, w5, w6
    cmp w7, #12
    b.ge .Lui_store_hover
    msub w8, w7, w6, w5
    cmp w8, #48
    csel w22, w7, w22, lt
.Lui_store_hover:
    str w22, [x20, #ENG_UI_HOVER]

    // Read input state
    ldr w2, [x19, #IN_KEYS]             // keys
    ldr s0, [x19, #IN_DT]               // dt

    // Pause toggle on SPACE rising edge
    tst w2, #KEY_SPACE
    cset w1, ne
    ldr w4, [x20, #ENG_PREV_SPACE]
    str w1, [x20, #ENG_PREV_SPACE]
    cbz w1, 14f
    cbnz w4, 14f
    ldr w5, [x20, #ENG_PAUSED]
    eor w5, w5, #1
    str w5, [x20, #ENG_PAUSED]
14:
    // R key resets camera, terrain, physics, and guests
    tst w2, #KEY_R
    b.eq 15f
.Ldo_reset:
    mov x0, x19
    bl _reset_camera
    mov x0, x19
    bl _init_terrain
    mov x0, x19
    bl _physics_init
    mov x0, x19
    bl _guests_init
    mov x0, x19
    bl _city_init
    str w22, [x20, #ENG_UI_HOVER]
    ldr w2, [x19, #IN_KEYS]
    ldr s0, [x19, #IN_DT]
    b .Lbranch_cam_mode
15:
    // Rising-edge KEY_F: Board nearest ride / Disembark back to Free Cam
    tst w2, #KEY_F
    cset w1, ne
    ldr w4, [x20, #ENG_PREV_F]
    str w1, [x20, #ENG_PREV_F]
    cbz w1, .Lchk_tab
    cbnz w4, .Lchk_tab

.Ltoggle_board_ride:
    ldr w4, [x20, #ENG_RIDE_MODE]
    cbz w4, .Lboard_ride
    // Disembark -> restore saved camera
    str wzr, [x20, #ENG_RIDE_MODE]
    add x1, x20, #ENG_SAVED_CAM
    ldp s1, s2, [x1, #0]
    stp s1, s2, [x20, #ENG_CAM_TX]
    ldp s1, s2, [x1, #8]
    stp s1, s2, [x20, #ENG_CAM_TZ]
    ldp s1, s2, [x1, #16]
    stp s1, s2, [x20, #ENG_CAM_PITCH]
    b .Lbranch_cam_mode

.Lboard_ride:
    // Save Free Cam (24B) -> ENG_SAVED_CAM
    add x1, x20, #ENG_SAVED_CAM
    ldp s1, s2, [x20, #ENG_CAM_TX]
    stp s1, s2, [x1, #0]
    ldp s1, s2, [x20, #ENG_CAM_TZ]
    stp s1, s2, [x1, #8]
    ldp s1, s2, [x20, #ENG_CAM_PITCH]
    stp s1, s2, [x1, #16]
    str wzr, [x20, #ENG_RIDE_LYAW]
    str wzr, [x20, #ENG_RIDE_LPITCH]

    ldr w5, [x20, #ENG_RAY_VALID]
    cbz w5, 16f
    ldr s1, [x20, #ENG_RAY_X]
    ldr s2, [x20, #ENG_RAY_Z]
    b 17f
16:
    ldr s1, [x20, #ENG_CAM_TX]
    ldr s2, [x20, #ENG_CAM_TZ]
17:
    adrp x3, k_ride_pick_r2@PAGE
    add x3, x3, k_ride_pick_r2@PAGEOFF
    ldr s3, [x3]                        // best_d2 = 42.25
    mov w4, #1                          // default mode 1 (Coaster)
    adrp x5, k_ride_centers@PAGE
    add x5, x5, k_ride_centers@PAGEOFF
    mov w6, #0
18:
    add x7, x5, w6, uxtw #3
    ldp s4, s5, [x7]
    fsub s4, s1, s4
    fsub s5, s2, s5
    fmul s6, s4, s4
    fmadd s6, s5, s5, s6
    fcmp s6, s3
    b.ge 19f
    fmov s3, s6
    add w4, w6, #2
19:
    add w6, w6, #1
    cmp w6, #4
    b.lt 18b
    str w4, [x20, #ENG_RIDE_MODE]
    b .Lbranch_cam_mode

.Lchk_tab:
    // Rising-edge KEY_TAB: Enter Coaster (if Free) or cycle rides 1..5
    tst w2, #KEY_TAB
    cset w1, ne
    ldr w4, [x20, #ENG_PREV_TAB]
    str w1, [x20, #ENG_PREV_TAB]
    cbz w1, .Lui_dock_click
    cbnz w4, .Lui_dock_click

.Lcycle_next_ride:
    ldr w4, [x20, #ENG_RIDE_MODE]
    cbnz w4, 20f
    add x1, x20, #ENG_SAVED_CAM
    ldp s1, s2, [x20, #ENG_CAM_TX]
    stp s1, s2, [x1, #0]
    ldp s1, s2, [x20, #ENG_CAM_TZ]
    stp s1, s2, [x1, #8]
    ldp s1, s2, [x20, #ENG_CAM_PITCH]
    stp s1, s2, [x1, #16]
    mov w4, #1
    b 21f
20:
    add w4, w4, #1
    cmp w4, #5
    mov w5, #1
    csel w4, w5, w4, gt
21:
    str w4, [x20, #ENG_RIDE_MODE]
    str wzr, [x20, #ENG_RIDE_LYAW]
    str wzr, [x20, #ENG_RIDE_LPITCH]
    b .Lbranch_cam_mode

.Lui_dock_click:
    cmp w22, #0
    b.lt .Lbranch_cam_mode
    ldr w5, [x19, #IN_MBTN]
    tst w5, #BTN_L_CLICK
    b.eq .Lbranch_cam_mode
    cmp w22, #7
    b.gt .Lui_action_btn
    str w22, [x20, #ENG_TOOL]
    ldr w4, [x20, #ENG_RIDE_MODE]
    cbz w4, .Lbranch_cam_mode
    str wzr, [x20, #ENG_RIDE_MODE]
    add x1, x20, #ENG_SAVED_CAM
    ldp s1, s2, [x1, #0]
    stp s1, s2, [x20, #ENG_CAM_TX]
    ldp s1, s2, [x1, #8]
    stp s1, s2, [x20, #ENG_CAM_TZ]
    ldp s1, s2, [x1, #16]
    stp s1, s2, [x20, #ENG_CAM_PITCH]
    b .Lbranch_cam_mode
.Lui_action_btn:
    cmp w22, #8
    b.eq .Ltoggle_board_ride
    cmp w22, #9
    b.eq .Lcycle_next_ride
    cmp w22, #10
    b.ne .Lui_chk_reset
    ldr w5, [x20, #ENG_PAUSED]
    eor w5, w5, #1
    str w5, [x20, #ENG_PAUSED]
    b .Lbranch_cam_mode
.Lui_chk_reset:
    cmp w22, #11
    b.eq .Ldo_reset

.Lbranch_cam_mode:
    ldr w4, [x20, #ENG_RIDE_MODE]
    cbnz w4, .Ltick_ride_cam

    // --- Free Camera Mode ---
    // Camera pan speed (Shift = fast)
    adrp x3, k_pan_speed@PAGE
    add x3, x3, k_pan_speed@PAGEOFF
    ldr s1, [x3]
    ldr s2, [x3, #4]
    tst w2, #KEY_SHIFT
    fcsel s1, s2, s1, ne
    fmul s1, s1, s0                     // pan_step = speed * dt

    // Horizontal forward (fx, fz) normalized
    ldr s3, [x20, #ENG_CAM_F]
    ldr s4, [x20, #ENG_CAM_F + 8]
    fmul s5, s3, s3
    fmadd s5, s4, s4, s5
    ldr s6, [x3, #36]                   // k_eps_xz
    fadd s5, s5, s6
    fsqrt s5, s5
    fdiv s3, s3, s5                     // fwd_x
    fdiv s4, s4, s5                     // fwd_z

    // Horizontal right (rx, rz)
    ldr s5, [x20, #ENG_CAM_R]
    ldr s6, [x20, #ENG_CAM_R + 8]

    ldr s7, [x20, #ENG_CAM_TX]
    ldr s16, [x20, #ENG_CAM_TZ]

    tst w2, #KEY_W
    b.eq 1f
    fmadd s7, s3, s1, s7
    fmadd s16, s4, s1, s16
1:
    tst w2, #KEY_S
    b.eq 2f
    fmsub s7, s3, s1, s7
    fmsub s16, s4, s1, s16
2:
    tst w2, #KEY_D
    b.eq 3f
    fmadd s7, s5, s1, s7
    fmadd s16, s6, s1, s16
3:
    tst w2, #KEY_A
    b.eq 4f
    fmsub s7, s5, s1, s7
    fmsub s16, s6, s1, s16
4:
    // Clamp target XZ to [2.0, 46.0]
    ldr s17, [x3, #28]                  // 2.0
    ldr s18, [x3, #32]                  // 46.0
    fmax s7, s7, s17
    fmin s7, s7, s18
    fmax s16, s16, s17
    fmin s16, s16, s18
    str s7, [x20, #ENG_CAM_TX]
    str s16, [x20, #ENG_CAM_TZ]

    // Q/E yaw orbit
    ldr s7, [x20, #ENG_CAM_YAW]
    ldr s16, [x20, #ENG_CAM_PITCH]
    ldr s17, [x3, #8]                   // k_yaw_speed
    fmul s17, s17, s0

    tst w2, #KEY_Q
    b.eq 5f
    fsub s7, s7, s17
5:
    tst w2, #KEY_E
    b.eq 6f
    fadd s7, s7, s17
6:
    // Mouse drag orbit: RMB always, or LMB when tool == 0 (skipped if UI captured)
    cbnz w21, .Lskip_orbit
    ldr w4, [x19, #IN_MBTN]
    tst w4, #BTN_R
    b.ne .Ldo_orbit
    tst w4, #BTN_L
    b.eq .Lskip_orbit
    ldr w5, [x20, #ENG_TOOL]
    cbnz w5, .Lskip_orbit
.Ldo_orbit:
    ldr w5, [x19, #IN_MDX]
    ldr w6, [x19, #IN_MDY]
    scvtf s18, w5
    scvtf s19, w6
    ldr s20, [x3, #12]                  // k_mouse_sens
    fmadd s7, s18, s20, s7              // yaw += mdx * sens
    fmadd s16, s19, s20, s16            // pitch += mdy * sens
.Lskip_orbit:
    // Clamp pitch [0.18, 1.35]
    ldr s18, [x3, #20]
    ldr s19, [x3, #24]
    fmax s16, s16, s18
    fmin s16, s16, s19
    str s7, [x20, #ENG_CAM_YAW]
    str s16, [x20, #ENG_CAM_PITCH]

    // Wheel zoom
    ldr w5, [x19, #IN_WHEEL]
    cbz w5, .Lskip_zoom
    ldr s18, [x20, #ENG_CAM_DIST]
    scvtf s19, w5
    ldr s20, [x3, #16]                  // k_wheel_sens
    fmsub s18, s19, s20, s18           // dist -= wheel * sens
    ldr s21, [x3, #24]                  // wait! dist_min/max are at #28? Let's load exact offsets!
    adrp x4, k_dist_min@PAGE
    add x4, x4, k_dist_min@PAGEOFF
    ldp s21, s22, [x4]
    fmax s18, s18, s21
    fmin s18, s18, s22
    str s18, [x20, #ENG_CAM_DIST]
.Lskip_zoom:

    // Tool switching (0..3)
    tst w2, #KEY_0
    b.eq 10f
    str wzr, [x20, #ENG_TOOL]
10:
    tst w2, #KEY_1
    b.eq 11f
    mov w1, #1
    str w1, [x20, #ENG_TOOL]
11:
    tst w2, #KEY_2
    b.eq 12f
    mov w1, #2
    str w1, [x20, #ENG_TOOL]
12:
    tst w2, #KEY_3
    b.eq 13f
    mov w1, #3
    str w1, [x20, #ENG_TOOL]
13:
    tst w2, #KEY_4
    b.eq 40f
    mov w1, #4
    str w1, [x20, #ENG_TOOL]
40:
    tst w2, #KEY_5
    b.eq 41f
    mov w1, #5
    str w1, [x20, #ENG_TOOL]
41:
    tst w2, #KEY_6
    b.eq 42f
    mov w1, #6
    str w1, [x20, #ENG_TOOL]
42:
    mov x0, x19
    bl _math_build_camera

    // Raycast mouse cursor onto terrain (skipped if UI captured)
    cbz w21, 7f
    str wzr, [x20, #ENG_RAY_VALID]
    b .Lskip_tools
7:
    mov x0, x19
    ldr w1, [x19, #IN_MX]
    ldr w2, [x19, #IN_MY]
    bl _math_raycast_terrain
    cbz w0, .Lskip_tools

    // Tool interactions
    ldr w1, [x20, #ENG_TOOL]
    ldr w2, [x19, #IN_MBTN]
    cmp w1, #1
    b.ne .Lchk_t2
    tst w2, #BTN_L
    b.eq .Lskip_tools
    ldr s0, [x20, #ENG_RAY_X]
    ldr s1, [x20, #ENG_RAY_Z]
    adrp x3, k_brush_str@PAGE
    add x3, x3, k_brush_str@PAGEOFF
    ldr s2, [x3]
    ldr s3, [x19, #IN_DT]
    fmul s2, s2, s3
    mov x0, x19
    bl _apply_terrain_brush
    b .Lskip_tools

.Lchk_t2:
    cmp w1, #2
    b.ne .Lchk_t3
    tst w2, #BTN_L
    b.eq .Lskip_tools
    ldr s0, [x20, #ENG_RAY_X]
    ldr s1, [x20, #ENG_RAY_Z]
    adrp x3, k_brush_str@PAGE
    add x3, x3, k_brush_str@PAGEOFF
    ldr s2, [x3]
    ldr s3, [x19, #IN_DT]
    fmul s2, s2, s3
    fneg s2, s2
    mov x0, x19
    bl _apply_terrain_brush
    b .Lskip_tools

.Lchk_t3:
    cmp w1, #3
    b.ne .Lchk_t456
    tst w2, #BTN_L_CLICK
    b.eq .Lskip_tools
    ldr w3, [x20, #ENG_NCTRL]
    cmp w3, #64
    b.ge .Lskip_tools
    ldr w6, [x20, #ENG_CITY_MONEY]
    cmp w6, #250
    b.lt .Lskip_tools
    sub w6, w6, #250
    str w6, [x20, #ENG_CITY_MONEY]
    ADD_PAGE x4, x19, OFF_TRACK_CTRL
    lsl w5, w3, #6
    add x4, x4, w5, uxtw
    ldr s0, [x20, #ENG_RAY_X]
    ldr s1, [x20, #ENG_RAY_Y]
    ldr s2, [x20, #ENG_RAY_Z]
    adrp x5, k_node_lift@PAGE
    add x5, x5, k_node_lift@PAGEOFF
    ldr s3, [x5]
    fadd s1, s1, s3
    str s0, [x4, #0]
    str s1, [x4, #4]
    str s2, [x4, #8]
    str wzr, [x4, #12]
    str wzr, [x4, #16]
    add w3, w3, #1
    str w3, [x20, #ENG_NCTRL]
    mov x0, x19
    bl _physics_rebuild_track
    mov x0, x19
    bl _city_recompute_transit
    b .Lskip_tools

.Lchk_t456:
    cmp w1, #4
    b.lt .Lskip_tools
    cmp w1, #6
    b.gt .Lchk_t7
    tst w2, #BTN_M
    b.eq 43f
    mov w3, #0                          // bulldoze on middle click
    b 44f
43:
    tst w2, #BTN_L
    b.eq .Lskip_tools
    sub w3, w1, #3                      // zone 1=R, 2=C, 3=I
    ldr w5, [x19, #IN_KEYS]
    tst w5, #KEY_SHIFT
    csel w3, wzr, w3, ne                // Shift+LMB = bulldoze
44:
    ldr s0, [x20, #ENG_RAY_X]
    ldr s1, [x20, #ENG_RAY_Z]
    fcvtzs w1, s0
    fcvtzs w2, s1
    mov x0, x19
    bl _city_zone_tile
    b .Lskip_tools

.Lchk_t7:
    cmp w1, #7
    b.ne .Lskip_tools
    tst w2, #BTN_L
    b.eq .Lskip_tools
    mov w3, #0
    b 44b

.Ltick_ride_cam:
    // Rider Head-Look: Q/E yaw, LMB/RMB drag yaw+pitch, W recenter
    ldr s1, [x20, #ENG_RIDE_LYAW]
    ldr s2, [x20, #ENG_RIDE_LPITCH]
    adrp x3, k_pan_speed@PAGE
    add x3, x3, k_pan_speed@PAGEOFF
    ldr s3, [x3, #8]                    // k_yaw_speed = 1.6
    fmul s3, s3, s0

    tst w2, #KEY_Q
    b.eq 30f
    fsub s1, s1, s3
30:
    tst w2, #KEY_E
    b.eq 31f
    fadd s1, s1, s3
31:
    cbnz w21, 32f
    ldr w4, [x19, #IN_MBTN]
    tst w4, #3
    b.eq 32f
    ldr w5, [x19, #IN_MDX]
    ldr w6, [x19, #IN_MDY]
    scvtf s4, w5
    scvtf s5, w6
    ldr s6, [x3, #12]                   // k_mouse_sens = 0.006
    fmadd s1, s4, s6, s1
    fmadd s2, s5, s6, s2
32:
    tst w2, #KEY_W
    b.eq 33f
    fmov s1, wzr
    fmov s2, wzr
33:
    adrp x3, k_lyaw_lim@PAGE
    add x3, x3, k_lyaw_lim@PAGEOFF
    ldp s4, s5, [x3, #0]                // -1.45, 1.45
    fmax s1, s1, s4
    fmin s1, s1, s5
    ldp s4, s5, [x3, #8]                // -0.65, 0.65
    fmax s2, s2, s4
    fmin s2, s2, s5
    str s1, [x20, #ENG_RIDE_LYAW]
    str s2, [x20, #ENG_RIDE_LPITCH]

    str wzr, [x20, #ENG_RAY_VALID]
    mov x0, x19
    bl _math_build_ride_camera

.Lskip_tools:
    ldr w1, [x20, #ENG_PAUSED]
    cbnz w1, 8f
    mov x0, x19
    bl _physics_tick
    mov x0, x19
    bl _guests_tick
    mov x0, x19
    bl _city_tick
8:
    ldp x21, x22, [sp, #32]
    ldp x19, x20, [sp, #16]
    ldp x29, x30, [sp], #48
    ret

// ---------------------------------------------------------------------------
// void _asm_render(void *arena [x0])
// ---------------------------------------------------------------------------
.global _asm_render
_asm_render:
    stp x29, x30, [sp, #-32]!
    mov x29, sp
    str x19, [sp, #16]
    mov x19, x0

    mov x0, x19
    bl _render_clear_buffers

    mov x0, x19
    bl _render_terrain

    mov x0, x19
    bl _render_shadows

    mov x0, x19
    bl _render_water

    mov x0, x19
    bl _render_track

    mov x0, x19
    bl _render_train

    mov x0, x19
    bl _render_scenery

    mov x0, x19
    bl _render_city

    mov x0, x19
    bl _render_guests

    mov x0, x19
    bl _render_postprocess

    mov x0, x19
    bl _render_hud_and_cursor

    ldr x19, [sp, #16]
    ldp x29, x30, [sp], #32
    ret
