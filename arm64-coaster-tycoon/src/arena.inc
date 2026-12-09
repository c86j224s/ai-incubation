// Shared Arena Memory Layout, Constants, and Darwin ARM64 Helpers

.equ SCREEN_W,      1024
.equ SCREEN_H,      768
.equ SCREEN_PIXELS, 786432
.equ FB_BYTES,      0x300000
.equ ARENA_SIZE,    0x800000
.equ GUEST_COUNT,   256

// 4KB-aligned top-level Arena Offsets (supports single-instruction add ..., lsl #12)
.equ OFF_INPUT,        0x000000
.equ OFF_ENGINE,       0x000100
.equ OFF_TERRAIN_H,    0x001000
.equ OFF_TERRAIN_T,    0x005000
.equ OFF_TERRAIN_PROJ, 0x006000
.equ OFF_TRACK_CTRL,   0x016000
.equ OFF_TRACK_SEGS,   0x018000
.equ OFF_TRAIN,        0x028000
.equ OFF_GUESTS,       0x030000
.equ OFF_CITY,         0x040000
.equ OFF_TRIG_LUT,     0x050000
.equ OFF_SCRATCH,      0x054000
.equ OFF_FB,           0x100000
.equ OFF_ZBUF,         0x400000
.equ OFF_BLOOM_A,      0x710000
.equ OFF_BLOOM_B,      0x740000

// Terrain constants
.equ TERRAIN_STRIDE,   64
.equ TERRAIN_N,        49
.equ TERRAIN_QUADS,    48
.equ TILE_GRASS,       0
.equ TILE_PATH,        1
.equ TILE_WATER,       2
.equ TILE_QUEUE,       3
.equ TILE_STATION,     4

// City grid cell layout (48x48, stride 64, 8B/cell = 32KB at OFF_CITY)
.equ CITY_ZONE,        0
.equ CITY_LVL,         1
.equ CITY_PROX,        2
.equ CITY_NOISE,       3
.equ CITY_GROWTH,      4
.equ CITY_VAR,         6
.equ ZONE_NONE,        0
.equ ZONE_R,           1
.equ ZONE_C,           2
.equ ZONE_I,           3

// Trig LUT sub-offsets (relative to OFF_TRIG_LUT)
.equ LUT_SIN_F,        0x0000
.equ LUT_COS_F,        0x1000
.equ LUT_SIN_FP,       0x2000
.equ LUT_COS_FP,       0x3000

// InputState offsets (relative to OFF_INPUT)
.equ IN_KEYS,          0x00
.equ IN_MX,            0x04
.equ IN_MY,            0x08
.equ IN_MDX,           0x0C
.equ IN_MDY,           0x10
.equ IN_WHEEL,         0x14
.equ IN_MBTN,          0x18
.equ IN_FRAME,         0x1C
.equ IN_DT,            0x20
.equ IN_DT_FP,         0x24
.equ IN_FPS,           0x28

// Key bitmasks
.equ KEY_W,            1
.equ KEY_S,            2
.equ KEY_A,            4
.equ KEY_D,            8
.equ KEY_Q,            16
.equ KEY_E,            32
.equ KEY_0,            64
.equ KEY_1,            128
.equ KEY_2,            256
.equ KEY_3,            512
.equ KEY_SPACE,        1024
.equ KEY_R,            2048
.equ KEY_SHIFT,        4096
.equ KEY_F,            8192
.equ KEY_TAB,          16384
.equ KEY_4,            32768
.equ KEY_5,            65536
.equ KEY_6,            131072

// Mouse button bitmasks
.equ BTN_L,            1
.equ BTN_R,            2
.equ BTN_M,            4
.equ BTN_L_CLICK,      8
.equ BTN_R_CLICK,      16

// EngineState offsets (relative to OFF_ENGINE)
.equ ENG_CAM_TX,       0x00
.equ ENG_CAM_TY,       0x04
.equ ENG_CAM_TZ,       0x08
.equ ENG_CAM_YAW,      0x0C
.equ ENG_CAM_PITCH,    0x10
.equ ENG_CAM_DIST,     0x14
.equ ENG_CAM_PX,       0x18
.equ ENG_CAM_PY,       0x1C
.equ ENG_CAM_PZ,       0x20
.equ ENG_FOCAL,        0x24
.equ ENG_VIEW_MAT,     0x28
.equ ENG_SUN_X,        0x68
.equ ENG_SUN_Y,        0x6C
.equ ENG_SUN_Z,        0x70
.equ ENG_TOOL,         0x74
.equ ENG_RAY_VALID,    0x78
.equ ENG_RAY_X,        0x7C
.equ ENG_RAY_Y,        0x80
.equ ENG_RAY_Z,        0x84
.equ ENG_RNG,          0x88
.equ ENG_TICKS,        0x8C
.equ ENG_NCTRL,        0x90
.equ ENG_NSEGS,        0x94
.equ ENG_TRACK_LEN,    0x98
.equ ENG_G_RIDING,     0x9C
.equ ENG_G_QUEUED,     0xA0
.equ ENG_RIDES,        0xA4
.equ ENG_TRIS,         0xA8
.equ ENG_PAUSED,       0xAC
.equ ENG_CAM_R,        0xB0
.equ ENG_CAM_U,        0xBC
.equ ENG_CAM_F,        0xC8
.equ ENG_STATION,      0xD4
.equ ENG_QUEUE_X,      0xE0
.equ ENG_QUEUE_Z,      0xE4
.equ ENG_TRACK_LEN_F,  0xE8
.equ ENG_STATION_SEG,  0xEC
.equ ENG_PREV_SPACE,   0xF0
.equ ENG_RIDE_MODE,    0xF4
.equ ENG_PREV_F,       0xF8
.equ ENG_PREV_TAB,     0xFC
.equ ENG_RIDE_LYAW,    0x100
.equ ENG_RIDE_LPITCH,  0x104
.equ ENG_SAVED_CAM,    0x108
.equ ENG_CITY_MONEY,   0x120
.equ ENG_CITY_POP,     0x124
.equ ENG_CITY_THRILL,  0x128
.equ ENG_CITY_NAUSEA,  0x12C
.equ ENG_CITY_HAPPY,   0x130
.equ ENG_CITY_NEARMISS,0x134
.equ ENG_CITY_TIMER,   0x138
.equ ENG_UI_HOVER,     0x13C

// Helper macros for Darwin GAS syntax
.macro ADD_PAGE dst, base, page_off
    add \dst, \base, #(\page_off >> 12), lsl #12
.endm

.macro LOAD_F32 sreg, wtmp, imm32
    movz \wtmp, #(\imm32 & 0xFFFF)
    movk \wtmp, #((\imm32 >> 16) & 0xFFFF), lsl #16
    fmov \sreg, \wtmp
.endm

.macro LOAD_U32 wreg, imm32
    movz \wreg, #(\imm32 & 0xFFFF)
    movk \wreg, #((\imm32 >> 16) & 0xFFFF), lsl #16
.endm
