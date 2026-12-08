SDL_CONFIG := $(shell which sdl2-config 2>/dev/null || echo /opt/homebrew/bin/sdl2-config)
SDL_CFLAGS := $(shell $(SDL_CONFIG) --cflags)
SDL_LIBS   := $(shell $(SDL_CONFIG) --libs)

CC      := clang
CFLAGS  := -g -O2 -Wall -Wextra -arch arm64 $(SDL_CFLAGS)
ASFLAGS := -g -arch arm64 -Isrc

TARGET  := coaster_tycoon
C_SRCS  := src/platform_sdl.c
S_SRCS  := src/main.s src/math3d.s src/render3d.s src/physics.s src/guests.s src/city.s src/assets_data.s

C_OBJS  := $(patsubst src/%.c,build/%.o,$(C_SRCS))
S_OBJS  := $(patsubst src/%.s,build/%.o,$(S_SRCS))
OBJS    := $(C_OBJS) $(S_OBJS)

.PHONY: all clean run assets

all: $(TARGET)

assets:
	blender --background --python tools/gen_assets.py

build:
	mkdir -p build

build/%.o: src/%.c | build
	$(CC) $(CFLAGS) -c $< -o $@

build/%.o: src/%.s src/arena.inc | build
	$(CC) $(ASFLAGS) -c $< -o $@

$(TARGET): $(OBJS)
	$(CC) -g -arch arm64 $(OBJS) $(SDL_LIBS) -o $@

run: $(TARGET)
	./$(TARGET)

clean:
	rm -rf build $(TARGET)
