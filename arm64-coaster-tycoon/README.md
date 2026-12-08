# ARM64 Assembly 3D Theme Park & Coaster Tycoon (macOS)

Pure Apple Silicon (ARM64) assembly software-rendered 3D theme park & roller coaster simulation on macOS, hosted by a minimal SDL2 window/framebuffer wrapper (`src/platform_sdl.c`).

## Architecture
- **No `libc` calls in assembly**: All 3D math, physics, guest SoA simulation, rasterization, lighting, shadows, water shader, and post-processing run in Apple Clang Darwin ARM64 `.s` files with NEON SIMD.
- **Minimal SDL2 Host (`src/platform_sdl.c`)**: Window creation (`SDL_WINDOW_RESIZABLE | SDL_WINDOW_ALLOW_HIGHDPI`), logical 4:3 aspect scaling (`1024x768`), logical mouse coordinate mapping, input polling, single 8 MB 64B-aligned arena allocation, and `SDL_UpdateTexture` blitting.
- **3D Rendering & FX (`src/render3d.s`)**:
  - Perspective 3D software rasterizer with 32-bit Z-buffer and NEON scanline fills.
  - 3-stop atmospheric sky gradient, animated cloud wisps, projected sun disc & Mie halo.
  - Hemisphere sky/ground ambient + directional sunlight + Blinn-Phong specular highlights.
  - Real-time projected ground shadows without double-darkening.
  - Animated reflective/Fresnel/caustic water shader with shoreline foam and sun glints.
  - Screen-space post-processing: 4-tap depth SSAO, reciprocal-depth distance fog, 2-stage separable bloom, and vignette.
- **Simulation Core**:
  - `src/physics.s`: 16.16 fixed-point Catmull-Rom coaster track spline and train energy physics.
  - `src/guests.s`: 256 SoA guests navigating paths, queueing, and riding the coaster.
  - `assets/park_assets.blend` & `tools/gen_assets.py` -> `src/assets_data.s`: Blender-generated 3D meshes and procedural textures.

## Build & Run
Requires Xcode Command Line Tools (`clang`) and SDL2 (`sdl2-config`, e.g. via Homebrew).

```sh
make
./coaster_tycoon
```

To regenerate meshes/textures from Blender:
```sh
make assets
```

## Controls
| Input | Action |
|---|---|
| `W` `A` `S` `D` (`Shift`) | Pan camera (hold `Shift` for faster speed) |
| `Q` `E` / Right-drag | Rotate camera yaw / orbit |
| Mouse Wheel | Zoom in / out |
| `0` | Free camera mode (left-drag orbits) |
| `1` / `2` | Terrain raise / lower brush (left-click hold) |
| `3` | Add coaster track control node (left-click) |
| `F` | Board nearest ride (or coaster) in 1st-person POV / Disembark |
| `TAB` | Cycle 1st-person POV across all 5 rides (Coaster, Ferris Wheel, Carousel, Viking Ship, Drop Tower) |
| Mouse drag / `Q` `E` / `W` (while riding) | Look around seat / recenter view forward |
| `Space` / `R` | Pause simulation / Reset park & camera |
| `Esc` | Quit |
