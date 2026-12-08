.include "arena.inc"

.section __TEXT,__const
.p2align 4
k_city_hmax:    .float 3.2
k_city_zmax:    .float 4.5
k_city_nm_d:    .float 3.0
k_city_half:    .float 0.5
k_city_thrill:  .float 3.0
k_city_lvl2_h:  .float 3.5
k_city_lvl3_h:  .float 6.4

.text
.p2align 2

// ---------------------------------------------------------------------------
// Internal: _city_seed_rect(arena [x0], x0 [w1], z0 [w2], x1 [w3], z1 [w4], zone [w5], lvl [w6])
// ---------------------------------------------------------------------------
_city_seed_rect:
    ADD_PAGE x7, x0, OFF_TERRAIN_T
    ADD_PAGE x8, x0, OFF_TERRAIN_H
    ADD_PAGE x9, x0, OFF_CITY
    adrp x10, k_city_hmax@PAGE
    add x10, x10, k_city_hmax@PAGEOFF
    ldr s0, [x10]                       // 3.2

    mov w10, w2                         // z = z0
.Lcsr_z:
    cmp w10, w4
    b.gt .Lcsr_done
    mov w11, w1                         // x = x0
.Lcsr_x:
    cmp w11, w3
    b.gt .Lcsr_next_z

    lsl w12, w10, #6
    add w12, w12, w11                   // tidx = z*64 + x
    ldrb w13, [x7, w12, uxtw]
    cbnz w13, .Lcsr_next_x

    ldr s1, [x8, w12, uxtw #2]
    fcmp s1, s0
    b.gt .Lcsr_next_x

    add x14, x9, w12, uxtw #3           // &city[tidx]
    strb w5, [x14, #CITY_ZONE]
    strb w6, [x14, #CITY_LVL]
    mov w15, #200
    strh w15, [x14, #CITY_GROWTH]

    mov w15, #7
    mul w15, w11, w15
    mov w16, #13
    madd w15, w10, w16, w15
    and w15, w15, #3
    strb w15, [x14, #CITY_VAR]

.Lcsr_next_x:
    add w11, w11, #1
    b .Lcsr_x
.Lcsr_next_z:
    add w10, w10, #1
    b .Lcsr_z
.Lcsr_done:
    ret

// ---------------------------------------------------------------------------
// void _city_init(void *arena [x0])
// Initializes 48x48 city grid, starter R/C/I blocks, budget, and transit stats
// ---------------------------------------------------------------------------
.global _city_init
_city_init:
    stp x29, x30, [sp, #-32]!
    mov x29, sp
    stp x19, x20, [sp, #16]

    mov x19, x0
    add x20, x19, #OFF_ENGINE

    // Zero OFF_CITY (32KB = 2048 x 16B)
    ADD_PAGE x1, x19, OFF_CITY
    mov w2, #2048
1:
    stp xzr, xzr, [x1], #16
    subs w2, w2, #1
    b.ne 1b

    mov w1, #5000
    str w1, [x20, #ENG_CITY_MONEY]
    mov w1, #72
    str w1, [x20, #ENG_CITY_HAPPY]
    str wzr, [x20, #ENG_CITY_POP]
    str wzr, [x20, #ENG_CITY_THRILL]
    str wzr, [x20, #ENG_CITY_NAUSEA]
    str wzr, [x20, #ENG_CITY_NEARMISS]
    str wzr, [x20, #ENG_CITY_TIMER]

    // Residential (R = 1) - clear of coaster tracks, rides, and paths
    mov x0, x19
    mov w1, #18
    mov w2, #11
    mov w3, #20
    mov w4, #14
    mov w5, #ZONE_R
    mov w6, #1
    bl _city_seed_rect

    mov x0, x19
    mov w1, #16
    mov w2, #27
    mov w3, #20
    mov w4, #31
    mov w5, #ZONE_R
    mov w6, #1
    bl _city_seed_rect

    mov x0, x19
    mov w1, #17
    mov w2, #28
    mov w3, #19
    mov w4, #30
    mov w5, #ZONE_R
    mov w6, #2
    bl _city_seed_rect

    mov x0, x19
    mov w1, #12
    mov w2, #17
    mov w3, #14
    mov w4, #20
    mov w5, #ZONE_R
    mov w6, #1
    bl _city_seed_rect

    // Commercial (C = 2)
    mov x0, x19
    mov w1, #25
    mov w2, #23
    mov w3, #29
    mov w4, #27
    mov w5, #ZONE_C
    mov w6, #1
    bl _city_seed_rect

    mov x0, x19
    mov w1, #26
    mov w2, #24
    mov w3, #28
    mov w4, #26
    mov w5, #ZONE_C
    mov w6, #2
    bl _city_seed_rect

    mov x0, x19
    mov w1, #26
    mov w2, #33
    mov w3, #29
    mov w4, #36
    mov w5, #ZONE_C
    mov w6, #1
    bl _city_seed_rect

    // Office / Industrial (I = 3)
    mov x0, x19
    mov w1, #34
    mov w2, #17
    mov w3, #38
    mov w4, #20
    mov w5, #ZONE_I
    mov w6, #1
    bl _city_seed_rect

    mov x0, x19
    mov w1, #35
    mov w2, #18
    mov w3, #37
    mov w4, #19
    mov w5, #ZONE_I
    mov w6, #2
    bl _city_seed_rect

    mov x0, x19
    mov w1, #35
    mov w2, #27
    mov w3, #38
    mov w4, #30
    mov w5, #ZONE_I
    mov w6, #1
    bl _city_seed_rect

    mov x0, x19
    bl _city_recompute_transit

    // Clear any starter-seeded tile falling inside the track clearance corridor
    ADD_PAGE x1, x19, OFF_CITY
    mov w2, #1
.Lci_clr_z:
    mov w3, #1
.Lci_clr_x:
    lsl w4, w2, #6
    add w4, w4, w3
    add x5, x1, w4, uxtw #3
    ldrb w6, [x5, #CITY_VAR]
    tbz w6, #7, 2f
    strb wzr, [x5, #CITY_ZONE]
    strb wzr, [x5, #CITY_LVL]
    strh wzr, [x5, #CITY_GROWTH]
2:
    add w3, w3, #1
    cmp w3, #46
    b.le .Lci_clr_x
    add w2, w2, #1
    cmp w2, #46
    b.le .Lci_clr_z

    // Compute starter population immediately
    mov w1, #29
    str w1, [x20, #ENG_CITY_TIMER]
    mov x0, x19
    bl _city_tick
    // Restore starting budget 5000 after initial tick
    mov w1, #5000
    str w1, [x20, #ENG_CITY_MONEY]

    ldp x19, x20, [sp, #16]
    ldp x29, x30, [sp], #32
    ret

// ---------------------------------------------------------------------------
// void _city_recompute_transit(void *arena [x0])
// Stamps coaster proximity & steep-drop noise onto city grid; updates Thrill, Nausea, NearMiss
// ---------------------------------------------------------------------------
.global _city_recompute_transit
_city_recompute_transit:
    stp x29, x30, [sp, #-80]!
    mov x29, sp
    stp x19, x20, [sp, #16]
    stp x21, x22, [sp, #32]
    stp x23, x24, [sp, #48]
    stp x25, x26, [sp, #64]
    sub sp, sp, #32
    stp x27, x28, [sp, #0]
    stp d8, d9, [sp, #16]

    mov x19, x0
    add x20, x19, #OFF_ENGINE
    ADD_PAGE x21, x19, OFF_CITY
    ADD_PAGE x22, x19, OFF_TERRAIN_H

    // Clear CITY_PROX, CITY_NOISE, and track-overlap bit 0x80 in CITY_VAR
    mov w1, #0
.Lcrt_clr_z:
    lsl w2, w1, #6
    mov w3, #0
.Lcrt_clr_x:
    add w4, w2, w3
    add x5, x21, w4, uxtw #3
    strh wzr, [x5, #CITY_PROX]
    ldrb w6, [x5, #CITY_VAR]
    and w6, w6, #3
    strb w6, [x5, #CITY_VAR]
    add w3, w3, #1
    cmp w3, #48
    b.lt .Lcrt_clr_x
    add w1, w1, #1
    cmp w1, #48
    b.lt .Lcrt_clr_z

    ldr w26, [x20, #ENG_NSEGS]
    cmp w26, #0
    b.gt .Lcrt_scan_prep
    mov w1, #15
    str w1, [x20, #ENG_CITY_THRILL]
    mov w1, #10
    str w1, [x20, #ENG_CITY_NAUSEA]
    str wzr, [x20, #ENG_CITY_NEARMISS]
    b .Lcrt_done

.Lcrt_scan_prep:
    ADD_PAGE x27, x19, OFF_TRACK_SEGS
    fmov s8, wzr                        // max_h
    mov w23, #0                         // steep_cnt
    mov w24, #0                         // nearmiss_cnt
    mov w25, #0                         // max_slope
    mov w28, #0                         // seg idx i

    adrp x9, k_city_nm_d@PAGE
    add x9, x9, k_city_nm_d@PAGEOFF
    ldr s9, [x9]                        // 3.0 near-miss height window

.Lcrt_seg_loop:
    cmp w28, w26
    b.ge .Lcrt_finish_stats

    lsl w0, w28, #6
    add x1, x27, w0, uxtw
    ldr s0, [x1, #0]                    // pos.x
    ldr s1, [x1, #4]                    // pos.y
    ldr s2, [x1, #8]                    // pos.z
    ldr w3, [x1, #0x38]                 // slope_sin_fp

    fmax s8, s8, s1                     // max_h = max(max_h, pos.y)

    cmp w3, #0
    cneg w4, w3, lt                     // abs_slope
    cmp w4, w25
    csel w25, w4, w25, gt               // max_slope

    mov w5, #22000
    cmp w4, w5
    cset w10, gt                        // is_steep
    add w23, w23, w10                   // steep_cnt += is_steep

    fcvtzs w11, s0                      // ix
    cmp w11, #1
    mov w0, #1
    csel w11, w0, w11, lt
    cmp w11, #46
    mov w0, #46
    csel w11, w0, w11, gt

    fcvtzs w12, s2                      // iz
    cmp w12, #1
    mov w0, #1
    csel w12, w0, w12, lt
    cmp w12, #46
    mov w0, #46
    csel w12, w0, w12, gt

    // Check Skyline Near-Miss against level 2..3 buildings within +-2 cells
    mov w13, #-2                        // dz
.Lcrt_nm_dz:
    add w14, w12, w13                   // cz
    cmp w14, #1
    b.lt .Lcrt_nm_next_dz
    cmp w14, #46
    b.gt .Lcrt_nm_next_dz
    mov w15, #-2                        // dx
.Lcrt_nm_dx:
    add w16, w11, w15                   // cx
    cmp w16, #1
    b.lt .Lcrt_nm_next_dx
    cmp w16, #46
    b.gt .Lcrt_nm_next_dx

    lsl w0, w14, #6
    add w0, w0, w16
    add x2, x21, w0, uxtw #3
    ldrb w3, [x2, #CITY_LVL]
    cmp w3, #2
    b.lt .Lcrt_nm_next_dx

    ldr s3, [x22, w0, uxtw #2]          // terrain_h
    adrp x4, k_city_lvl2_h@PAGE
    add x4, x4, k_city_lvl2_h@PAGEOFF
    ldr s4, [x4, #0]                    // 3.5
    ldr s5, [x4, #4]                    // 6.4
    cmp w3, #2
    fcsel s4, s4, s5, eq
    fadd s3, s3, s4                     // top_y
    fsub s3, s1, s3                     // pos.y - top_y
    fabs s3, s3
    fcmp s3, s9                         // < 3.0?
    b.ge .Lcrt_nm_next_dx
    add w24, w24, #1                    // nearmiss_cnt++
    b .Lcrt_stamp

.Lcrt_nm_next_dx:
    add w15, w15, #1
    cmp w15, #2
    b.le .Lcrt_nm_dx
.Lcrt_nm_next_dz:
    add w13, w13, #1
    cmp w13, #2
    b.le .Lcrt_nm_dz

.Lcrt_stamp:
    // Stamp transit proximity (r<=4 => +28) and steep noise (r<=3 => +22)
    mov w13, #-4
.Lcrt_st_dz:
    add w14, w12, w13                   // cz
    cmp w14, #1
    b.lt .Lcrt_st_next_dz
    cmp w14, #46
    b.gt .Lcrt_st_next_dz
    mul w17, w13, w13                   // dz^2
    mov w15, #-4
.Lcrt_st_dx:
    add w16, w11, w15                   // cx
    cmp w16, #1
    b.lt .Lcrt_st_next_dx
    cmp w16, #46
    b.gt .Lcrt_st_next_dx
    madd w0, w15, w15, w17              // dx^2 + dz^2
    cmp w0, #16
    b.gt .Lcrt_st_next_dx

    lsl w1, w14, #6
    add w1, w1, w16
    add x2, x21, w1, uxtw #3
    ldrb w3, [x2, #CITY_PROX]
    add w3, w3, #28
    cmp w3, #255
    mov w4, #255
    csel w3, w4, w3, gt
    strb w3, [x2, #CITY_PROX]

    cbz w10, .Lcrt_st_chk_blk
    cmp w0, #9
    b.gt .Lcrt_st_chk_blk
    ldrb w3, [x2, #CITY_NOISE]
    add w3, w3, #22
    cmp w3, #255
    csel w3, w4, w3, gt
    strb w3, [x2, #CITY_NOISE]

.Lcrt_st_chk_blk:
    // Mark track-clearance block (bit 0x80 in CITY_VAR) if |dx|<=1, |dz|<=1 and track low (pos.y < h + 6.5)
    cmp w0, #2
    b.gt .Lcrt_st_next_dx
    ldr s3, [x22, w1, uxtw #2]
    adrp x4, k_city_lvl3_h@PAGE
    add x4, x4, k_city_lvl3_h@PAGEOFF
    ldr s4, [x4]                        // 6.4
    fadd s3, s3, s4
    fcmp s1, s3
    b.ge .Lcrt_st_next_dx
    ldrb w3, [x2, #CITY_VAR]
    orr w3, w3, #0x80
    strb w3, [x2, #CITY_VAR]

.Lcrt_st_next_dx:
    add w15, w15, #1
    cmp w15, #4
    b.le .Lcrt_st_dx
.Lcrt_st_next_dz:
    add w13, w13, #1
    cmp w13, #4
    b.le .Lcrt_st_dz

    add w28, w28, #2                    // step 2 segments for fast coverage
    b .Lcrt_seg_loop

.Lcrt_finish_stats:
    str w24, [x20, #ENG_CITY_NEARMISS]

    // THRILL = clamp(max_h * 3 + (nsegs >> 4) + min(40, nearmiss_cnt * 2), 15, 100)
    adrp x1, k_city_thrill@PAGE
    add x1, x1, k_city_thrill@PAGEOFF
    ldr s0, [x1]                        // 3.0
    fmul s0, s8, s0
    fcvtns w1, s0
    add w1, w1, w26, lsr #4
    lsl w2, w24, #1
    cmp w2, #40
    mov w3, #40
    csel w2, w3, w2, gt
    add w1, w1, w2
    cmp w1, #15
    mov w3, #15
    csel w1, w3, w1, lt
    cmp w1, #100
    mov w3, #100
    csel w1, w3, w1, gt
    str w1, [x20, #ENG_CITY_THRILL]

    // NAUSEA = clamp((steep_cnt >> 2) + (max_slope >> 12) + (TR_MAX_V_FP >> 16), 10, 100)
    ADD_PAGE x2, x19, OFF_TRAIN
    ldr w3, [x2, #0x1C]                 // TR_MAX_V_FP
    asr w3, w3, #16
    cmp w3, #0
    csel w3, wzr, w3, lt
    add w1, w3, w23, lsr #2
    add w1, w1, w25, lsr #12
    cmp w1, #10
    mov w4, #10
    csel w1, w4, w1, lt
    cmp w1, #100
    mov w4, #100
    csel w1, w4, w1, gt
    str w1, [x20, #ENG_CITY_NAUSEA]

.Lcrt_done:
    ldp d8, d9, [sp, #16]
    ldp x27, x28, [sp, #0]
    add sp, sp, #32
    ldp x25, x26, [sp, #64]
    ldp x23, x24, [sp, #48]
    ldp x21, x22, [sp, #32]
    ldp x19, x20, [sp, #16]
    ldp x29, x30, [sp], #80
    ret

// ---------------------------------------------------------------------------
// void _city_zone_tile(void *arena [x0], int gx [w1], int gz [w2], int zone [w3])
// Zones/bulldozes tile (gx, gz) if walkable flat grass and budget suffices
// ---------------------------------------------------------------------------
.global _city_zone_tile
_city_zone_tile:
    cmp w1, #2
    b.lt .Lczt_done
    cmp w1, #45
    b.gt .Lczt_done
    cmp w2, #2
    b.lt .Lczt_done
    cmp w2, #45
    b.gt .Lczt_done

    lsl w4, w2, #6
    add w4, w4, w1                      // tidx

    ADD_PAGE x5, x0, OFF_TERRAIN_T
    ldrb w6, [x5, w4, uxtw]
    cbnz w6, .Lczt_done                 // only grass tiles

    ADD_PAGE x5, x0, OFF_TERRAIN_H
    ldr s0, [x5, w4, uxtw #2]
    adrp x6, k_city_zmax@PAGE
    add x6, x6, k_city_zmax@PAGEOFF
    ldr s1, [x6]                        // 4.5
    fcmp s0, s1
    b.gt .Lczt_done

    add x6, x0, #OFF_ENGINE
    ADD_PAGE x5, x0, OFF_CITY
    add x5, x5, w4, uxtw #3             // &city[tidx]
    ldrb w8, [x5, #CITY_VAR]
    tbnz w8, #7, .Lczt_done             // track clearance corridor
    ldrb w7, [x5, #CITY_ZONE]

    cbnz w3, .Lczt_place
    // Bulldoze (zone == 0)
    cbz w7, .Lczt_done
    strb wzr, [x5, #CITY_ZONE]
    strb wzr, [x5, #CITY_LVL]
    strh wzr, [x5, #CITY_GROWTH]
    ldr w8, [x6, #ENG_CITY_MONEY]
    add w8, w8, #25
    str w8, [x6, #ENG_CITY_MONEY]
    ret

.Lczt_place:
    cmp w7, w3
    b.eq .Lczt_done
    cmp w3, #ZONE_R
    mov w8, #100
    mov w9, #150
    csel w8, w8, w9, eq                 // cost

    ldr w9, [x6, #ENG_CITY_MONEY]
    cmp w9, w8
    b.lt .Lczt_done
    sub w9, w9, w8
    str w9, [x6, #ENG_CITY_MONEY]

    strb w3, [x5, #CITY_ZONE]
    strb wzr, [x5, #CITY_LVL]
    mov w8, #150
    strh w8, [x5, #CITY_GROWTH]

    mov w8, #7
    mul w8, w1, w8
    mov w9, #13
    madd w8, w2, w9, w8
    and w8, w8, #3
    strb w8, [x5, #CITY_VAR]

.Lczt_done:
    ret

// ---------------------------------------------------------------------------
// void _city_tick(void *arena [x0])
// Runs building growth, commuter economy, and happiness simulation
// ---------------------------------------------------------------------------
.global _city_tick
_city_tick:
    stp x29, x30, [sp, #-64]!
    mov x29, sp
    stp x19, x20, [sp, #16]
    stp x21, x22, [sp, #32]
    stp x23, x24, [sp, #48]

    mov x19, x0
    add x20, x19, #OFF_ENGINE
    ldr w1, [x20, #ENG_CITY_TIMER]
    add w1, w1, #1
    str w1, [x20, #ENG_CITY_TIMER]

    // Economy & growth step every 30 ticks
    mov w2, #30
    udiv w3, w1, w2
    msub w3, w3, w2, w1
    cbnz w3, .Lct_chk_transit

    ADD_PAGE x21, x19, OFF_CITY
    ldr w22, [x20, #ENG_CITY_HAPPY]
    ldr w23, [x20, #ENG_CITY_THRILL]
    ldr w24, [x20, #ENG_CITY_NAUSEA]

    mov w4, #0                          // pop
    mov w5, #0                          // c_rev
    mov w6, #0                          // i_rev
    mov w7, #0                          // noise_bad
    mov w8, #0                          // covered_cells

    mov w9, #1                          // z = 1..46
.Lct_z:
    mov w10, #1                         // x = 1..46
.Lct_x:
    lsl w11, w9, #6
    add w11, w11, w10
    add x12, x21, w11, uxtw #3

    ldrb w13, [x12, #CITY_ZONE]
    cbz w13, .Lct_next_x

    ldrb w14, [x12, #CITY_LVL]
    ldrb w15, [x12, #CITY_PROX]
    ldrb w16, [x12, #CITY_NOISE]
    ldrh w17, [x12, #CITY_GROWTH]

    // Skip upgrading if cell overlaps track clearance corridor (CITY_VAR bit 7)
    ldrb w0, [x12, #CITY_VAR]
    tbnz w0, #7, .Lct_tally

    cbz w15, .Lct_tally
    add w8, w8, #1                      // covered_cells++
    add w0, w15, w22
    lsr w0, w0, #3
    add w0, w0, #12                     // rate = 12 + (prox + happy)/8
    add w17, w17, w0

    cbnz w14, 1f
    cmp w17, #400
    b.lt 4f
    mov w14, #1
    mov w17, #0
    b 4f
1:
    cmp w14, #1
    b.ne 2f
    cmp w15, #40
    b.lt 4f
    cmp w17, #600
    b.lt 4f
    mov w14, #2
    mov w17, #0
    b 4f
2:
    cmp w14, #2
    b.ne 4f
    cmp w15, #80
    b.lt 4f
    cmp w23, #40
    b.lt 4f
    cmp w17, #850
    b.lt 4f
    mov w14, #3
    mov w17, #0
4:
    mov w0, #900
    cmp w17, w0
    csel w17, w0, w17, gt
    strb w14, [x12, #CITY_LVL]
    strh w17, [x12, #CITY_GROWTH]

.Lct_tally:
    cmp w13, #ZONE_R
    b.ne .Lct_chk_c
    // Pop by level: 2, 10, 28, 65
    mov w0, #2
    cmp w14, #1
    mov w2, #10
    csel w0, w2, w0, eq
    cmp w14, #2
    mov w2, #28
    csel w0, w2, w0, eq
    cmp w14, #3
    mov w2, #65
    csel w0, w2, w0, eq
    add w4, w4, w0
    cmp w16, #80
    cinc w7, w7, gt
    b .Lct_next_x

.Lct_chk_c:
    cmp w13, #ZONE_C
    b.ne .Lct_chk_i
    add w0, w14, #1
    add w2, w23, #20                    // 20 + thrill
    mul w0, w0, w2
    add w5, w5, w0, lsr #3
    b .Lct_next_x

.Lct_chk_i:
    sub w0, w24, #55
    cmp w0, #0
    csel w0, wzr, w0, lt
    mov w2, #100
    sub w0, w2, w0                      // prod = 100 - max(0, nausea - 55)
    cmp w0, #25
    mov w2, #25
    csel w0, w2, w0, lt
    add w2, w14, #1
    mul w0, w2, w0
    add w6, w6, w0, lsr #3

.Lct_next_x:
    add w10, w10, #1
    cmp w10, #46
    b.le .Lct_x
    add w9, w9, #1
    cmp w9, #46
    b.le .Lct_z

    str w4, [x20, #ENG_CITY_POP]

    // Money += max(15, (c_rev + i_rev) >> 2)
    add w0, w5, w6
    lsr w0, w0, #2
    cmp w0, #15
    mov w2, #15
    csel w0, w2, w0, lt
    ldr w2, [x20, #ENG_CITY_MONEY]
    add w2, w2, w0
    str w2, [x20, #ENG_CITY_MONEY]

    // Happiness target = 52 + min(30, covered/2) + min(18, thrill/5) - min(35, noise_bad*3) - max(0, (nausea-65)/2)
    lsr w0, w8, #1
    cmp w0, #30
    mov w2, #30
    csel w0, w2, w0, gt
    add w0, w0, #52

    mov w2, #5
    udiv w3, w23, w2
    cmp w3, #18
    mov w2, #18
    csel w3, w2, w3, gt
    add w0, w0, w3

    mov w2, #3
    mul w3, w7, w2
    cmp w3, #35
    mov w2, #35
    csel w3, w2, w3, gt
    sub w0, w0, w3

    sub w3, w24, #65
    cmp w3, #0
    csel w3, wzr, w3, lt
    sub w0, w0, w3, lsr #1

    cmp w0, #15
    mov w2, #15
    csel w0, w2, w0, lt
    cmp w0, #100
    mov w2, #100
    csel w0, w2, w0, gt

    // Nudge happy smoothly toward target
    cmp w22, w0
    b.eq 5f
    b.lt 6f
    sub w22, w22, #1
    b 5f
6:
    add w22, w22, #1
5:
    str w22, [x20, #ENG_CITY_HAPPY]

.Lct_chk_transit:
    ldr w1, [x20, #ENG_CITY_TIMER]
    mov w2, #120
    udiv w3, w1, w2
    msub w3, w3, w2, w1
    cbnz w3, .Lct_done
    mov x0, x19
    bl _city_recompute_transit

.Lct_done:
    ldp x23, x24, [sp, #48]
    ldp x21, x22, [sp, #32]
    ldp x19, x20, [sp, #16]
    ldp x29, x30, [sp], #64
    ret
