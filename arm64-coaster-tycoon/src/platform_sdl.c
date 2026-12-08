#include <SDL.h>
#include <stdint.h>
#include <stdlib.h>
#include <string.h>
#include <stdio.h>

extern void asm_init(void *arena);
extern void asm_tick(void *arena);
extern void asm_render(void *arena);

#define SCREEN_W   1024
#define SCREEN_H   768
#define ARENA_SIZE 0x800000
#define OFF_FB     0x100000

typedef struct {
    uint32_t keys, mx, my;
    int32_t  mdx, mdy, wheel;
    uint32_t mbtn, frame;
    float    dt;
    uint32_t dt_fp16, fps;
} InputState;

static uint32_t poll_keys(const uint8_t *k) {
    uint32_t m = 0;
    if (k[SDL_SCANCODE_W] || k[SDL_SCANCODE_UP])    m |= 1;
    if (k[SDL_SCANCODE_S] || k[SDL_SCANCODE_DOWN])  m |= 2;
    if (k[SDL_SCANCODE_A] || k[SDL_SCANCODE_LEFT])  m |= 4;
    if (k[SDL_SCANCODE_D] || k[SDL_SCANCODE_RIGHT]) m |= 8;
    if (k[SDL_SCANCODE_Q]) m |= 16;
    if (k[SDL_SCANCODE_E]) m |= 32;
    if (k[SDL_SCANCODE_0]) m |= 64;
    if (k[SDL_SCANCODE_1]) m |= 128;
    if (k[SDL_SCANCODE_2]) m |= 256;
    if (k[SDL_SCANCODE_3]) m |= 512;
    if (k[SDL_SCANCODE_SPACE]) m |= 1024;
    if (k[SDL_SCANCODE_R]) m |= 2048;
    if (k[SDL_SCANCODE_LSHIFT] || k[SDL_SCANCODE_RSHIFT]) m |= 4096;
    if (k[SDL_SCANCODE_F]) m |= 8192;
    if (k[SDL_SCANCODE_TAB]) m |= 16384;
    if (k[SDL_SCANCODE_4]) m |= 32768;
    if (k[SDL_SCANCODE_5]) m |= 65536;
    if (k[SDL_SCANCODE_6]) m |= 131072;
    return m;
}

int main(void) {
    void *arena = NULL;
    if (posix_memalign(&arena, 64, ARENA_SIZE) != 0 || !arena) return 1;
    memset(arena, 0, ARENA_SIZE);

    if (SDL_Init(SDL_INIT_VIDEO) != 0) return 1;
    SDL_SetHint(SDL_HINT_RENDER_SCALE_QUALITY, "1");
    SDL_Window *win = SDL_CreateWindow("ARM64 Coaster Tycoon",
        SDL_WINDOWPOS_CENTERED, SDL_WINDOWPOS_CENTERED, SCREEN_W, SCREEN_H,
        SDL_WINDOW_RESIZABLE | SDL_WINDOW_ALLOW_HIGHDPI);
    SDL_Renderer *ren = SDL_CreateRenderer(win, -1, SDL_RENDERER_ACCELERATED);
    if (!ren) ren = SDL_CreateRenderer(win, -1, SDL_RENDERER_SOFTWARE);
    if (ren) SDL_RenderSetLogicalSize(ren, SCREEN_W, SCREEN_H);
    SDL_Texture *tex = SDL_CreateTexture(ren, SDL_PIXELFORMAT_ARGB8888,
        SDL_TEXTUREACCESS_STREAMING, SCREEN_W, SCREEN_H);
    if (!win || !ren || !tex) return 1;

    asm_init(arena);

    const char *env_max = getenv("COASTER_MAX_FRAMES");
    uint32_t max_frames = env_max ? (uint32_t)atoi(env_max) : 0;
    static const char *const k_modes[6] = {
        "FREE CAM [F:Ride]", "RIDING: COASTER [F:Exit TAB:Next]",
        "RIDING: FERRIS WHEEL [F:Exit TAB:Next]", "RIDING: CAROUSEL [F:Exit TAB:Next]",
        "RIDING: VIKING SHIP [F:Exit TAB:Next]", "RIDING: DROP TOWER [F:Exit TAB:Next]"
    };

    InputState *in = (InputState *)arena;
    uint64_t freq = SDL_GetPerformanceFrequency();
    uint64_t t_prev = SDL_GetPerformanceCounter(), t_fps = t_prev, t_start = t_prev;
    uint32_t prev_btn = 0, prev_mode = 99, fps_frames = 0, total_frames = 0;
    int prev_mx = SCREEN_W / 2, prev_my = SCREEN_H / 2, running = 1;

    while (running) {
        int32_t wheel = 0;
        SDL_Event ev;
        while (SDL_PollEvent(&ev)) {
            if (ev.type == SDL_QUIT) running = 0;
            else if (ev.type == SDL_KEYDOWN && ev.key.keysym.sym == SDLK_ESCAPE) running = 0;
            else if (ev.type == SDL_MOUSEWHEEL) wheel += ev.wheel.y;
        }

        int mx, my; float flx, fly;
        uint32_t sdl_b = SDL_GetMouseState(&mx, &my);
        SDL_RenderWindowToLogical(ren, mx, my, &flx, &fly);
        int lx = (int)flx, ly = (int)fly;
        if (lx < 0) lx = 0; else if (lx >= SCREEN_W) lx = SCREEN_W - 1;
        if (ly < 0) ly = 0; else if (ly >= SCREEN_H) ly = SCREEN_H - 1;
        uint32_t cur_b = ((sdl_b & SDL_BUTTON(SDL_BUTTON_LEFT)) ? 1 : 0) |
                         ((sdl_b & SDL_BUTTON(SDL_BUTTON_RIGHT)) ? 2 : 0) |
                         ((sdl_b & SDL_BUTTON(SDL_BUTTON_MIDDLE)) ? 4 : 0);
        uint32_t clicks = ((cur_b & ~prev_btn) & 1 ? 8 : 0) |
                          ((cur_b & ~prev_btn) & 2 ? 16 : 0);
        prev_btn = cur_b;

        uint64_t t_now = SDL_GetPerformanceCounter();
        float dt = (float)((double)(t_now - t_prev) / (double)freq);
        t_prev = t_now;
        if (dt < 0.001f) dt = 0.001f;
        if (dt > 0.05f)  dt = 0.05f;

        in->keys = poll_keys(SDL_GetKeyboardState(NULL));
        in->mx = (uint32_t)lx; in->my = (uint32_t)ly;
        in->mdx = lx - prev_mx; in->mdy = ly - prev_my;
        prev_mx = lx; prev_my = ly;
        in->wheel = wheel; in->mbtn = cur_b | clicks;
        in->frame = total_frames; in->dt = dt;
        in->dt_fp16 = (uint32_t)(dt * 65536.0f);

        asm_tick(arena);
        asm_render(arena);

        SDL_UpdateTexture(tex, NULL, (uint8_t *)arena + OFF_FB, SCREEN_W * 4);
        SDL_RenderClear(ren); SDL_RenderCopy(ren, tex, NULL, NULL); SDL_RenderPresent(ren);
        fps_frames++; total_frames++;
        uint32_t ride_mode = *(uint32_t *)((uint8_t *)arena + 0x1F4);
        double elapsed_fps = (double)(t_now - t_fps) / (double)freq;
        if (elapsed_fps >= 0.5 || ride_mode != prev_mode) {
            if (elapsed_fps >= 0.5) { in->fps = (uint32_t)((double)fps_frames / elapsed_fps + 0.5); fps_frames = 0; t_fps = t_now; }
            prev_mode = ride_mode;
            uint32_t *eu = (uint32_t *)((uint8_t *)arena + 0x100);
            char title[160];
            snprintf(title, sizeof(title),
                "Coasterpolis | %u FPS | $%d | Pop %u | Thrill %u | Nausea %u | Happy %u | %s",
                in->fps, (int32_t)eu[0x120/4], eu[0x124/4], eu[0x128/4], eu[0x12C/4], eu[0x130/4],
                k_modes[ride_mode <= 5 ? ride_mode : 0]);
            SDL_SetWindowTitle(win, title);
        }
        if (max_frames && total_frames >= max_frames) running = 0;
    }

    double total_sec = (double)(SDL_GetPerformanceCounter() - t_start) / (double)freq;
    if (max_frames) printf("FRAMES=%u AVG_FPS=%.1f\n", total_frames, total_frames / (total_sec > 0 ? total_sec : 1e-6));

    SDL_DestroyTexture(tex); SDL_DestroyRenderer(ren); SDL_DestroyWindow(win);
    SDL_Quit();
    free(arena);
    return 0;
}
