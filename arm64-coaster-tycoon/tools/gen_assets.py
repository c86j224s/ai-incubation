import os
import math
import bpy
import bmesh
from mathutils import Vector, Matrix, Euler, noise

OUT_BLEND = "assets/park_assets.blend"
OUT_ASM   = "src/assets_data.s"
TEX_SIZE  = 64

TEX_NAMES = [
    "_tex_grass",
    "_tex_path",
    "_tex_water",
    "_tex_queue",
    "_tex_rock",
    "_tex_snow",
    "_tex_roof",
    "_tex_wood",
]


def clamp_u8(v):
    iv = int(round(v))
    return 0 if iv < 0 else (255 if iv > 255 else iv)


def pack_argb(r, g, b):
    return (0xFF << 24) | (clamp_u8(r) << 16) | (clamp_u8(g) << 8) | clamp_u8(b)


def tile_noise(u, v, scale, seed_z, octaves=3):
    # Periodic 4D-like torus sampling in 3D noise for seamless 64x64 tiling
    ang_u = u * 2.0 * math.pi
    ang_v = v * 2.0 * math.pi
    r1 = scale / (2.0 * math.pi)
    p = Vector((
        r1 * math.cos(ang_u),
        r1 * math.sin(ang_u),
        r1 * math.cos(ang_v) + seed_z + 0.5 * r1 * math.sin(ang_v),
    ))
    return noise.fractal(p, 0.8, 2.0, octaves)


def generate_textures():
    textures = []
    for tex_id, name in enumerate(TEX_NAMES):
        pixels = [0] * (TEX_SIZE * TEX_SIZE)
        for y in range(TEX_SIZE):
            v = y / float(TEX_SIZE)
            for x in range(TEX_SIZE):
                u = x / float(TEX_SIZE)
                if tex_id == 0:  # Grass turf
                    n1 = tile_noise(u, v, 5.0, 1.3, 3)
                    n2 = tile_noise(u * 2.0, v * 2.0, 8.0, 4.7, 2)
                    stripe = 0.04 if ((x // 16 + y // 16) & 1) == 0 else -0.02
                    speck = 1.0 + 0.16 * n1 + 0.08 * n2 + stripe
                    r = 56 * speck
                    g = 148 * speck
                    b = 52 * speck
                elif tex_id == 1:  # Cobblestone path
                    row = y // 16
                    sx = (x + (row & 1) * 16) % TEX_SIZE
                    cx = sx % 32
                    cy = y % 16
                    edge = min(cx, 31 - cx, cy, 15 - cy)
                    stone_id = ((sx // 32) * 7 + row * 13) & 15
                    n = tile_noise(u, v, 6.0, 9.1, 2)
                    if edge <= 1:
                        r, g, b = 128, 114, 92
                    else:
                        bevel = 1.05 if edge == 2 else (1.0 + 0.08 * n + (stone_id - 7) * 0.012)
                        r = 208 * bevel
                        g = 188 * bevel
                        b = 148 * bevel
                elif tex_id == 2:  # Sparkling turquoise water
                    n1 = tile_noise(u, v, 4.0, 2.5, 3)
                    n2 = tile_noise(u + 0.3, v + 0.1, 6.0, 7.2, 2)
                    caustic = max(0.0, 1.0 - abs(n1 + 0.4 * n2) * 3.8)
                    caustic = caustic * caustic
                    r = 34 + 120 * caustic + 10 * n1
                    g = 128 + 105 * caustic + 18 * n1
                    b = 205 + 48 * caustic + 14 * n2
                elif tex_id == 3:  # Terracotta/cream brick queue
                    row = y // 8
                    sx = (x + (row & 1) * 12) % TEX_SIZE
                    cx = sx % 24
                    cy = y % 8
                    n = tile_noise(u, v, 5.0, 11.4, 2)
                    if cx == 0 or cy == 0:
                        r, g, b = 135, 92, 62
                    else:
                        stripe = 1.08 if ((row & 3) == 0) else 0.96
                        r = (218 + 14 * n) * stripe
                        g = (128 + 12 * n) * stripe
                        b = (58 + 8 * n) * stripe
                elif tex_id == 4:  # Alpine cliff rock
                    n1 = tile_noise(u, v, 4.5, 15.2, 4)
                    strata = math.sin(v * 6.0 * math.pi + n1 * 2.5) * 0.12
                    v_fac = 1.0 + 0.25 * n1 + strata
                    r = 122 * v_fac
                    g = 116 * v_fac
                    b = 110 * v_fac
                elif tex_id == 5:  # Crisp alpine snow
                    n1 = tile_noise(u, v, 4.0, 21.8, 3)
                    shade = 0.92 + 0.10 * n1
                    r = 228 * shade
                    g = 236 * shade
                    b = 248 * min(1.03, shade + 0.03)
                elif tex_id == 6:  # Scalloped red roof shingles
                    row = y // 12
                    sx = (x + (row & 1) * 8) % TEX_SIZE
                    cx = sx % 16
                    cy = y % 12
                    n = tile_noise(u, v, 5.0, 28.0, 2)
                    if cy == 11 or cx == 0:
                        r, g, b = 115, 28, 28
                    else:
                        grad = 0.88 + 0.22 * (1.0 - cy / 12.0) + 0.08 * n
                        r = 208 * grad
                        g = 56 * grad
                        b = 50 * grad
                else:  # Warm wooden planks (tex_id == 7)
                    plank = y // 16
                    py = y % 16
                    grain = tile_noise(u * 0.5, v * 3.0, 6.0, 33.0 + plank * 1.7, 2)
                    if py == 0 or (x == 3 and (py == 4 or py == 12)):
                        r, g, b = 96, 66, 40
                    else:
                        tint = 0.94 + 0.14 * grain + ((plank & 1) * 0.05)
                        r = 166 * tint
                        g = 116 * tint
                        b = 72 * tint
                pixels[y * TEX_SIZE + x] = pack_argb(r, g, b)
        textures.append((name, pixels))
    return textures


def create_blender_images(textures):
    imgs = {}
    for idx, (name, pixels) in enumerate(textures):
        img = bpy.data.images.new(name=name, width=TEX_SIZE, height=TEX_SIZE, alpha=True)
        buf = [0.0] * (TEX_SIZE * TEX_SIZE * 4)
        for i, argb in enumerate(pixels):
            r = ((argb >> 16) & 0xFF) / 255.0
            g = ((argb >> 8) & 0xFF) / 255.0
            b = (argb & 0xFF) / 255.0
            k = i * 4
            buf[k + 0] = r
            buf[k + 1] = g
            buf[k + 2] = b
            buf[k + 3] = 1.0
        img.pixels.foreach_set(buf)
        img.pack()
        imgs[idx] = img
    return imgs


def make_material(name, color_argb, tex_id=0xFFFF, flags=0, imgs=None):
    mat = bpy.data.materials.new(name=name)
    mat.use_nodes = True
    r = ((color_argb >> 16) & 0xFF) / 255.0
    g = ((color_argb >> 8) & 0xFF) / 255.0
    b = (color_argb & 0xFF) / 255.0
    bsdf = mat.node_tree.nodes.get("Principled BSDF")
    if bsdf:
        bsdf.inputs["Base Color"].default_value = (r, g, b, 1.0)
        bsdf.inputs["Roughness"].default_value = 0.65
        if tex_id != 0xFFFF and imgs and tex_id in imgs:
            tex_node = mat.node_tree.nodes.new("ShaderNodeTexImage")
            tex_node.image = imgs[tex_id]
            mat.node_tree.links.new(tex_node.outputs["Color"], bsdf.inputs["Base Color"])
    mat["color_hex"] = f"0x{int(color_argb):08X}"
    mat["tex_id"] = int(tex_id)
    mat["flags"] = int(flags)
    return mat


def add_box(bm, cx, cy, cz, sx, sy, sz, mat_idx=0, rot_euler=(0.0, 0.0, 0.0), uv_scale=1.0):
    m = Matrix.Translation((cx, cy, cz)) @ Euler(rot_euler, 'XYZ').to_matrix().to_4x4() @ Matrix.Diagonal((sx * 2.0, sy * 2.0, sz * 2.0, 1.0))
    ret = bmesh.ops.create_cube(bm, size=1.0, matrix=m)
    verts = ret["verts"]
    vset = set(verts)
    faces = [f for f in bm.faces if all(v in vset for v in f.verts)]
    uv_layer = bm.loops.layers.uv.verify()
    for f in faces:
        f.material_index = mat_idx
        for li, loop in enumerate(f.loops):
            u = (0.0 if li in (0, 3) else 1.0) * uv_scale
            v = (0.0 if li in (0, 1) else 1.0) * uv_scale
            loop[uv_layer].uv = (u, v)
    return faces


def add_prism(bm, cx, cy, cz, r1, r2, depth, segs, mat_idx=0, rot_euler=(0.0, 0.0, 0.0), uv_scale=1.0):
    m = Matrix.Translation((cx, cy, cz)) @ Euler(rot_euler, 'XYZ').to_matrix().to_4x4()
    ret = bmesh.ops.create_cone(
        bm,
        cap_ends=True,
        cap_tris=False,
        segments=segs,
        radius1=r1,
        radius2=r2,
        depth=depth,
        matrix=m,
    )
    vset = set(ret["verts"])
    faces = [f for f in bm.faces if all(v in vset for v in f.verts)]
    uv_layer = bm.loops.layers.uv.verify()
    for f in faces:
        f.material_index = mat_idx
        for li, loop in enumerate(f.loops):
            co = loop.vert.co
            loop[uv_layer].uv = ((co.x + co.y) * 0.5 * uv_scale, co.z * 0.5 * uv_scale)
    return faces


def add_icosphere(bm, cx, cy, cz, radius, subdiv, mat_idx=0, scale=(1.0, 1.0, 1.0)):
    m = Matrix.Translation((cx, cy, cz)) @ Matrix.Diagonal((scale[0], scale[1], scale[2], 1.0))
    ret = bmesh.ops.create_icosphere(bm, subdivisions=subdiv, radius=radius, matrix=m)
    vset = set(ret["verts"])
    faces = [f for f in bm.faces if all(v in vset for v in f.verts)]
    uv_layer = bm.loops.layers.uv.verify()
    for f in faces:
        f.material_index = mat_idx
        for loop in f.loops:
            loop[uv_layer].uv = (0.5, 0.5)
    return faces


def add_extruded_loft(bm, sections, mat_idx=0):
    # sections: list of rings of (x, y, z), each ring must have same vertex count N
    n = len(sections[0])
    rings = []
    for ring in sections:
        rings.append([bm.verts.new(p) for p in ring])
    uv_layer = bm.loops.layers.uv.verify()
    faces = []
    for r in range(len(rings) - 1):
        r0 = rings[r]
        r1 = rings[r + 1]
        for i in range(n):
            j = (i + 1) % n
            f = bm.faces.new((r0[i], r0[j], r1[j], r1[i]))
            f.material_index = mat_idx
            for li, loop in enumerate(f.loops):
                loop[uv_layer].uv = (i / float(n), (r + (1 if li >= 2 else 0)) / float(len(rings) - 1))
            faces.append(f)
    # Caps
    f_back = bm.faces.new(list(reversed(rings[0])))
    f_back.material_index = mat_idx
    f_front = bm.faces.new(rings[-1])
    f_front.material_index = mat_idx
    faces.extend([f_back, f_front])
    bmesh.ops.recalc_face_normals(bm, faces=faces)
    return faces


def build_coaster_car(name, is_lead, mats, preview_loc):
    bm = bmesh.new()
    # Materials: 0=body(flags=2), 1=dark_chassis, 2=seat, 3=chrome, 4=windshield, 5=headlight
    # 4 bogie wheels
    for wx in (-0.36, 0.36):
        for wy in (-0.32, 0.32):
            add_prism(bm, wx, wy, 0.09, 0.09, 0.09, 0.08, 8, mat_idx=1, rot_euler=(0.0, math.pi * 0.5, 0.0))
    # Undercarriage spine
    add_box(bm, 0.0, 0.0, 0.11, 0.34, 0.48, 0.05, mat_idx=1)

    if is_lead:
        # Sculpted aerodynamic locomotive hull
        sections = [
            [(-0.34, -0.52, 0.14), (0.34, -0.52, 0.14), (0.38, -0.52, 0.36), (0.28, -0.52, 0.44), (-0.28, -0.52, 0.44), (-0.38, -0.52, 0.36)],
            [(-0.36,  0.14, 0.14), (0.36,  0.14, 0.14), (0.40,  0.14, 0.38), (0.30,  0.14, 0.46), (-0.30,  0.14, 0.46), (-0.40,  0.14, 0.38)],
            [(-0.30,  0.46, 0.14), (0.30,  0.46, 0.14), (0.33,  0.46, 0.32), (0.22,  0.46, 0.38), (-0.22,  0.46, 0.38), (-0.33,  0.46, 0.32)],
            [(-0.14,  0.70, 0.15), (0.14,  0.70, 0.15), (0.16,  0.70, 0.24), (0.10,  0.70, 0.28), (-0.10,  0.70, 0.28), (-0.16,  0.70, 0.24)],
        ]
        add_extruded_loft(bm, sections, mat_idx=0)
        # Angled windshield & twin headlights
        add_box(bm, 0.0, 0.22, 0.47, 0.25, 0.08, 0.05, mat_idx=4, rot_euler=(0.45, 0.0, 0.0))
        add_box(bm, -0.17, 0.62, 0.25, 0.06, 0.05, 0.05, mat_idx=5)
        add_box(bm,  0.17, 0.62, 0.25, 0.06, 0.05, 0.05, mat_idx=5)
    else:
        sections = [
            [(-0.34, -0.50, 0.14), (0.34, -0.50, 0.14), (0.38, -0.50, 0.36), (0.28, -0.50, 0.44), (-0.28, -0.50, 0.44), (-0.38, -0.50, 0.36)],
            [(-0.35,  0.00, 0.14), (0.35,  0.00, 0.14), (0.39,  0.00, 0.38), (0.29,  0.00, 0.45), (-0.29,  0.00, 0.45), (-0.39,  0.00, 0.38)],
            [(-0.34,  0.50, 0.14), (0.34,  0.50, 0.14), (0.38,  0.50, 0.36), (0.28,  0.50, 0.44), (-0.28,  0.50, 0.44), (-0.38,  0.50, 0.36)],
        ]
        add_extruded_loft(bm, sections, mat_idx=0)

    # Seat backrests & chrome lap bar
    add_box(bm, 0.0, -0.34, 0.48, 0.27, 0.05, 0.10, mat_idx=2)
    add_box(bm, 0.0, -0.02, 0.48, 0.27, 0.05, 0.09, mat_idx=2)
    add_box(bm, 0.0,  0.14, 0.49, 0.28, 0.03, 0.03, mat_idx=3)

    return finalize_bm_obj(name, bm, mats, preview_loc)


def build_station(mats, preview_loc):
    bm = bmesh.new()
    # mats: 0=wood(tex7), 1=roof(tex6), 2=cream_trim, 3=dark_steel
    # Timber platform deck (resting at z=0..0.95, wide 4.8 x 2.7)
    add_box(bm, 0.0, -0.1, 0.48, 2.35, 1.35, 0.48, mat_idx=0, uv_scale=2.0)
    # 4 corner timber posts
    for px in (-2.05, 2.05):
        for py in (-1.25, 1.05):
            add_box(bm, px, py, 1.65, 0.13, 0.13, 0.72, mat_idx=0, uv_scale=1.0)
    # Two pitched roof slopes (gable along X axis)
    add_box(bm, 0.0, -0.82, 2.68, 2.55, 0.96, 0.09, mat_idx=1, rot_euler=(0.48, 0.0, 0.0), uv_scale=2.5)
    add_box(bm, 0.0,  0.62, 2.68, 2.55, 0.96, 0.09, mat_idx=1, rot_euler=(-0.48, 0.0, 0.0), uv_scale=2.5)
    # Ridge cap & gable end trim
    add_box(bm, 0.0, -0.10, 3.12, 2.58, 0.14, 0.08, mat_idx=2)
    add_box(bm, 0.0,  1.15, 2.20, 1.40, 0.08, 0.16, mat_idx=2)
    return finalize_bm_obj("_mesh_station", bm, mats, preview_loc)


def build_pine(mats, preview_loc):
    bm = bmesh.new()
    # mats: 0=trunk(wood), 1=pine_dark, 2=pine_mid, 3=pine_bright
    add_prism(bm, 0.0, 0.0, 0.45, 0.20, 0.13, 0.90, 6, mat_idx=0)
    add_prism(bm, 0.0, 0.0, 1.25, 1.05, 0.15, 1.15, 7, mat_idx=1, rot_euler=(0.0, 0.0, 0.1))
    add_prism(bm, 0.0, 0.0, 1.95, 0.82, 0.12, 1.05, 7, mat_idx=2, rot_euler=(0.0, 0.0, 0.5))
    add_prism(bm, 0.0, 0.0, 2.60, 0.56, 0.03, 0.95, 7, mat_idx=3, rot_euler=(0.0, 0.0, 0.9))
    return finalize_bm_obj("_mesh_pine", bm, mats, preview_loc)


def build_oak(mats, preview_loc):
    bm = bmesh.new()
    # mats: 0=trunk(wood), 1=leaf_mid, 2=leaf_bright, 3=leaf_dark
    add_prism(bm, 0.0, 0.0, 0.65, 0.22, 0.14, 1.30, 6, mat_idx=0)
    add_icosphere(bm,  0.00,  0.00, 1.90, 0.85, 1, mat_idx=1, scale=(1.1, 1.1, 0.95))
    add_icosphere(bm, -0.45,  0.25, 1.70, 0.60, 1, mat_idx=3)
    add_icosphere(bm,  0.42, -0.22, 2.15, 0.58, 1, mat_idx=2)
    return finalize_bm_obj("_mesh_oak", bm, mats, preview_loc)


def build_kiosk(mats, preview_loc):
    bm = bmesh.new()
    # mats: 0=wood(tex7), 1=cream, 2=roof(tex6), 3=gold, 4=dark_win
    add_box(bm, 0.0, 0.0, 0.48, 0.80, 0.80, 0.48, mat_idx=0, uv_scale=1.0)
    add_box(bm, 0.0, -0.10, 1.30, 0.74, 0.64, 0.36, mat_idx=1)
    add_box(bm, 0.0,  0.55, 1.28, 0.52, 0.06, 0.22, mat_idx=4)
    # Slanted awning + peaked roof + gold topper
    add_box(bm, 0.0,  0.88, 1.56, 0.86, 0.38, 0.06, mat_idx=2, rot_euler=(-0.38, 0.0, 0.0), uv_scale=1.5)
    add_prism(bm, 0.0, 0.0, 2.02, 1.10, 0.08, 0.72, 4, mat_idx=2, rot_euler=(0.0, 0.0, math.pi * 0.25), uv_scale=1.5)
    add_prism(bm, 0.0, 0.0, 2.52, 0.18, 0.02, 0.34, 6, mat_idx=3)
    return finalize_bm_obj("_mesh_kiosk", bm, mats, preview_loc)


def build_arch(mats, preview_loc):
    bm = bmesh.new()
    # mats: 0=wood/stone(tex7), 1=roof_red(tex6), 2=cream, 3=gold
    for sx in (-1.45, 1.45):
        add_box(bm, sx, 0.0, 1.15, 0.28, 0.28, 1.15, mat_idx=0, uv_scale=1.0)
        add_box(bm, sx, 0.0, 2.38, 0.36, 0.36, 0.12, mat_idx=2)
    add_box(bm, 0.0, 0.0, 2.55, 1.80, 0.26, 0.22, mat_idx=1, uv_scale=2.0)
    add_box(bm, 0.0, 0.0, 2.86, 1.10, 0.20, 0.12, mat_idx=2)
    for px in (-1.45, 0.0, 1.45):
        pz = 3.12 if px == 0.0 else 2.75
        add_prism(bm, px, 0.0, pz, 0.14, 0.02, 0.36, 5, mat_idx=3)
    return finalize_bm_obj("_mesh_arch", bm, mats, preview_loc)


def build_ferris_base(mats, preview_loc):
    bm = bmesh.new()
    # mats: 0=steel_blue, 1=concrete, 2=gold_hub
    for sy in (-0.95, 0.95):
        add_box(bm,  0.0, sy, 0.18, 2.10, 0.24, 0.18, mat_idx=1)
        add_box(bm, -0.95, sy, 2.40, 0.14, 0.14, 2.35, mat_idx=0, rot_euler=(0.0,  0.40, 0.0))
        add_box(bm,  0.95, sy, 2.40, 0.14, 0.14, 2.35, mat_idx=0, rot_euler=(0.0, -0.40, 0.0))
    add_prism(bm, 0.0, 0.0, 4.55, 0.30, 0.30, 2.35, 8, mat_idx=2, rot_euler=(math.pi * 0.5, 0.0, 0.0))
    return finalize_bm_obj("_mesh_ferris_base", bm, mats, preview_loc)


def build_ferris_wheel(mats, preview_loc):
    bm = bmesh.new()
    # Centered at (0, 0, 0) in Blender XZ plane, axle along Y!
    # mats: 0=white_rim, 1=gold_inner, 2..6=gondola colors
    n_spokes = 10
    r_outer = 3.70
    r_inner = 2.00
    for i in range(n_spokes):
        a0 = 2.0 * math.pi * i / n_spokes
        a1 = 2.0 * math.pi * (i + 1) / n_spokes
        am = 0.5 * (a0 + a1)
        chord_o = r_outer * math.sin(math.pi / n_spokes)
        chord_i = r_inner * math.sin(math.pi / n_spokes)
        for sy in (-0.42, 0.42):
            # Outer & inner rim segments
            add_box(bm, r_outer * math.cos(am), sy, r_outer * math.sin(am), 0.08, 0.08, chord_o * 1.03, mat_idx=0, rot_euler=(0.0, -am, 0.0))
            add_box(bm, r_inner * math.cos(am), sy, r_inner * math.sin(am), 0.06, 0.06, chord_i * 1.03, mat_idx=1, rot_euler=(0.0, -am, 0.0))
            # Radial spoke
            add_box(bm, 0.5 * r_outer * math.cos(a0), sy, 0.5 * r_outer * math.sin(a0), 0.5 * r_outer, 0.05, 0.05, mat_idx=0, rot_euler=(0.0, -a0, 0.0))
        # Passenger gondola cabin at radius r_outer + 0.12
        gx = (r_outer + 0.10) * math.cos(a0)
        gz = (r_outer + 0.10) * math.sin(a0)
        gmat = 2 + (i % 5)
        add_box(bm, gx, 0.0, gz, 0.34, 0.36, 0.32, mat_idx=gmat)
    return finalize_bm_obj("_mesh_ferris_wheel", bm, mats, preview_loc)


def add_pivoted_box(bm, px, py, pz, ox, oy, oz, sx, sy, sz, mat_idx=0, rx=0.0, ry=0.0, rz=0.0):
    m = (
        Matrix.Translation((px, py, pz))
        @ Euler((rx, ry, rz), 'XYZ').to_matrix().to_4x4()
        @ Matrix.Translation((ox, oy, oz))
        @ Matrix.Diagonal((sx * 2.0, sy * 2.0, sz * 2.0, 1.0))
    )
    ret = bmesh.ops.create_cube(bm, size=1.0, matrix=m)
    vset = set(ret["verts"])
    faces = [f for f in bm.faces if all(v in vset for v in f.verts)]
    uv_layer = bm.loops.layers.uv.verify()
    for f in faces:
        f.material_index = mat_idx
        for loop in f.loops:
            loop[uv_layer].uv = (0.5, 0.5)
    return faces


def build_guest(name, stride_rad, mats, preview_loc):
    bm = bmesh.new()
    # mats: 0=shirt(flags=2), 1=skin, 2=pants, 3=hair
    # Two separated legs pivoting from hips (z = 0.28)
    add_pivoted_box(bm, -0.056, 0.0, 0.28,  0.0, 0.0, -0.14, 0.036, 0.042, 0.14, mat_idx=2, rx=stride_rad)
    add_pivoted_box(bm,  0.056, 0.0, 0.28,  0.0, 0.0, -0.14, 0.036, 0.042, 0.14, mat_idx=2, rx=-stride_rad)

    # Tapered humanoid torso (waist z=0.27 -> shoulders z=0.52)
    torso_sections = [
        [(-0.080, -0.045, 0.27), (0.080, -0.045, 0.27), (0.080, 0.045, 0.27), (-0.080, 0.045, 0.27)],
        [(-0.110, -0.056, 0.52), (0.110, -0.056, 0.52), (0.110, 0.056, 0.52), (-0.110, 0.056, 0.52)],
    ]
    add_extruded_loft(bm, torso_sections, mat_idx=0)

    # Two separated swinging arms pivoting from shoulders (z = 0.50) with outward splay
    arm_rx = stride_rad * 0.9
    add_pivoted_box(bm, -0.138, 0.0, 0.50,  0.0, 0.0, -0.115, 0.028, 0.032, 0.115, mat_idx=1, rx=-arm_rx, ry=0.14)
    add_pivoted_box(bm,  0.138, 0.0, 0.50,  0.0, 0.0, -0.115, 0.028, 0.032, 0.115, mat_idx=1, rx=arm_rx,  ry=-0.14)

    # Faceted head + hair cap (top + back of head)
    add_prism(bm, 0.0, 0.0, 0.615, 0.076, 0.072, 0.15, 6, mat_idx=1)
    add_box(bm, 0.0, -0.012, 0.688, 0.078, 0.082, 0.032, mat_idx=3)
    add_box(bm, 0.0, -0.062, 0.625, 0.074, 0.022, 0.054, mat_idx=3)

    return finalize_bm_obj(name, bm, mats, preview_loc)


def build_carousel_base(mats, preview_loc):
    bm = bmesh.new()
    # mats: 0=wood(tex7), 1=cream, 2=roof(tex6), 3=gold
    # Stepped octagonal deck & ornate center column
    add_prism(bm, 0.0, 0.0, 0.14, 2.50, 2.40, 0.28, 8, mat_idx=0, uv_scale=2.0)
    add_prism(bm, 0.0, 0.0, 0.34, 2.25, 2.20, 0.12, 8, mat_idx=1)
    add_prism(bm, 0.0, 0.0, 1.65, 0.34, 0.28, 2.55, 8, mat_idx=3)
    # 8 outer brass posts
    for i in range(8):
        ang = 2.0 * math.pi * i / 8.0
        px = 2.05 * math.cos(ang)
        py = 2.05 * math.sin(ang)
        add_prism(bm, px, py, 1.60, 0.045, 0.045, 2.45, 6, mat_idx=3)
    # Cream canopy trim ring + red-shingled tent cone + gold finial
    add_prism(bm, 0.0, 0.0, 2.86, 2.48, 2.38, 0.22, 8, mat_idx=1)
    add_prism(bm, 0.0, 0.0, 3.55, 2.42, 0.10, 1.25, 8, mat_idx=2, uv_scale=2.5)
    add_prism(bm, 0.0, 0.0, 4.35, 0.16, 0.02, 0.42, 6, mat_idx=3)
    return finalize_bm_obj("_mesh_carousel_base", bm, mats, preview_loc)


def build_carousel_horses(mats, preview_loc):
    bm = bmesh.new()
    # mats: 0=gold_pole, 1=white_horse, 2=gold_horse, 3=pink_horse, 4=blue_horse, 5=saddle_red
    r_ring = 1.48
    for i in range(6):
        ang = 2.0 * math.pi * i / 6.0
        hx = r_ring * math.cos(ang)
        hy = r_ring * math.sin(ang)
        hz = 1.10 + (0.18 if (i & 1) == 0 else -0.10)
        tangent_z = ang + math.pi * 0.5
        hmat = 1 + (i % 4)
        # Brass pole
        add_prism(bm, hx, hy, 1.60, 0.035, 0.035, 2.40, 6, mat_idx=0)
        # Horse body (facing along tangent_z)
        dx = math.cos(tangent_z)
        dy = math.sin(tangent_z)
        add_box(bm, hx, hy, hz, 0.13, 0.34, 0.12, mat_idx=hmat, rot_euler=(0.0, 0.0, tangent_z - math.pi * 0.5))
        # Saddle
        add_box(bm, hx, hy, hz + 0.12, 0.14, 0.12, 0.04, mat_idx=5, rot_euler=(0.0, 0.0, tangent_z - math.pi * 0.5))
        # Neck & head forward
        add_box(bm, hx + 0.28 * dx, hy + 0.28 * dy, hz + 0.20, 0.08, 0.09, 0.16, mat_idx=hmat, rot_euler=(-0.35, 0.0, tangent_z - math.pi * 0.5))
        add_box(bm, hx + 0.38 * dx, hy + 0.38 * dy, hz + 0.32, 0.07, 0.13, 0.07, mat_idx=hmat, rot_euler=(0.20, 0.0, tangent_z - math.pi * 0.5))
        # Fore & hind legs
        add_box(bm, hx + 0.22 * dx, hy + 0.22 * dy, hz - 0.20, 0.05, 0.05, 0.14, mat_idx=hmat, rot_euler=(-0.35, 0.0, tangent_z - math.pi * 0.5))
        add_box(bm, hx - 0.24 * dx, hy - 0.24 * dy, hz - 0.20, 0.05, 0.05, 0.14, mat_idx=hmat, rot_euler=( 0.30, 0.0, tangent_z - math.pi * 0.5))
    return finalize_bm_obj("_mesh_carousel_horses", bm, mats, preview_loc)


def build_viking_base(mats, preview_loc):
    bm = bmesh.new()
    # mats: 0=steel_blue, 1=concrete, 2=wood(tex7), 3=gold_hub
    add_box(bm, 0.0, 0.0, 0.16, 2.40, 1.55, 0.16, mat_idx=1)
    add_box(bm, 0.0, 0.0, 0.36, 1.70, 1.15, 0.08, mat_idx=2, uv_scale=2.0)
    for sy in (-1.20, 1.20):
        add_box(bm, -0.92, sy, 2.22, 0.13, 0.13, 2.18, mat_idx=0, rot_euler=(0.0,  0.40, 0.0))
        add_box(bm,  0.92, sy, 2.22, 0.13, 0.13, 2.18, mat_idx=0, rot_euler=(0.0, -0.40, 0.0))
    add_prism(bm, 0.0, 0.0, 4.20, 0.22, 0.22, 2.70, 8, mat_idx=3, rot_euler=(math.pi * 0.5, 0.0, 0.0))
    return finalize_bm_obj("_mesh_viking_base", bm, mats, preview_loc)


def build_viking_ship(mats, preview_loc):
    bm = bmesh.new()
    # Centered at pivot (0, 0, 0), axle along Y, ship hangs at z = -3.35 .. -2.55
    # mats: 0=wood(tex7), 1=steel_blue, 2=gold, 3=roof_red(tex6), 4=seat_dark
    for sy in (-0.82, 0.82):
        add_box(bm, -0.45, sy, -1.65, 0.07, 0.07, 1.68, mat_idx=1, rot_euler=(0.0, -0.26, 0.0))
        add_box(bm,  0.45, sy, -1.65, 0.07, 0.07, 1.68, mat_idx=1, rot_euler=(0.0,  0.26, 0.0))
    # Main wooden longship hull (3 segments curving upward at ends)
    add_box(bm,  0.00, 0.0, -3.28, 1.25, 0.72, 0.32, mat_idx=0, uv_scale=2.0)
    add_box(bm, -1.58, 0.0, -3.02, 0.58, 0.54, 0.28, mat_idx=0, rot_euler=(0.0,  0.45, 0.0), uv_scale=1.5)
    add_box(bm,  1.58, 0.0, -3.02, 0.58, 0.54, 0.28, mat_idx=0, rot_euler=(0.0, -0.45, 0.0), uv_scale=1.5)
    # Upturned dragon prow & stern spires
    add_box(bm, -2.18, 0.0, -2.42, 0.14, 0.16, 0.45, mat_idx=2, rot_euler=(0.0,  0.25, 0.0))
    add_box(bm,  2.18, 0.0, -2.42, 0.14, 0.16, 0.45, mat_idx=2, rot_euler=(0.0, -0.25, 0.0))
    # Dark interior passenger seats & red shields along rails
    add_box(bm, 0.0, 0.0, -2.92, 1.15, 0.54, 0.10, mat_idx=4)
    for sx in (-0.85, 0.0, 0.85):
        for sy in (-0.76, 0.76):
            add_prism(bm, sx, sy, -3.15, 0.22, 0.22, 0.06, 6, mat_idx=3, rot_euler=(math.pi * 0.5, 0.0, 0.0))
    return finalize_bm_obj("_mesh_viking_ship", bm, mats, preview_loc)


def build_tower_mast(mats, preview_loc):
    bm = bmesh.new()
    # mats: 0=concrete, 1=steel_blue, 2=roof_red(tex6), 3=cream, 4=gold
    add_prism(bm, 0.0, 0.0, 0.20, 2.05, 1.85, 0.40, 8, mat_idx=0)
    # Alternating steel & red tower column sections
    for k in range(5):
        z0 = 1.40 + k * 2.00
        mat = 1 if (k & 1) == 0 else 2
        add_prism(bm, 0.0, 0.0, z0, 0.52, 0.46, 2.00, 8, mat_idx=mat)
    # Top observation crown + beacon spire
    add_prism(bm, 0.0, 0.0, 10.55, 1.35, 1.15, 0.45, 8, mat_idx=3)
    add_prism(bm, 0.0, 0.0, 11.15, 0.85, 0.15, 0.80, 8, mat_idx=2, uv_scale=2.0)
    add_prism(bm, 0.0, 0.0, 11.85, 0.14, 0.02, 0.75, 6, mat_idx=4)
    return finalize_bm_obj("_mesh_tower_mast", bm, mats, preview_loc)


def build_tower_ring(mats, preview_loc):
    bm = bmesh.new()
    # Centered at (0, 0, 0): circular gondola ring + 8 colorful outward passenger seats
    # mats: 0=steel_blue, 1=gold, 2=gond_gold, 3=gond_blue, 4=seat_dark
    add_prism(bm, 0.0, 0.0, 0.0, 1.25, 1.25, 0.34, 8, mat_idx=0)
    add_prism(bm, 0.0, 0.0, 0.22, 1.32, 1.20, 0.12, 8, mat_idx=1)
    for i in range(8):
        ang = 2.0 * math.pi * i / 8.0
        sx = 1.42 * math.cos(ang)
        sy = 1.42 * math.sin(ang)
        smat = 2 if (i & 1) == 0 else 3
        add_box(bm, sx, sy, -0.05, 0.22, 0.22, 0.24, mat_idx=smat, rot_euler=(0.0, 0.0, ang))
        add_box(bm, 1.25 * math.cos(ang), 1.25 * math.sin(ang), 0.25, 0.14, 0.18, 0.16, mat_idx=4, rot_euler=(0.0, 0.0, ang))
    return finalize_bm_obj("_mesh_tower_ring", bm, mats, preview_loc)


def finalize_bm_obj(name, bm, mats, preview_loc):
    bmesh.ops.recalc_face_normals(bm, faces=bm.faces)
    mesh = bpy.data.meshes.new(name)
    bm.to_mesh(mesh)
    bm.free()
    obj = bpy.data.objects.new(name, mesh)
    for m in mats:
        obj.data.materials.append(m)
    obj.location = preview_loc
    bpy.context.collection.objects.link(obj)
    return obj


def export_mesh_asm(obj):
    # Triangulate safely on a temporary bmesh copy
    bm = bmesh.new()
    bm.from_mesh(obj.data)
    uv_layer = bm.loops.layers.uv.verify()
    bmesh.ops.triangulate(bm, faces=bm.faces)
    bm.normal_update()

    # Engine vertex coordinates: (bx, bz, by)
    verts = [(v.co.x, v.co.z, v.co.y) for v in bm.verts]
    tris = []
    mats = obj.data.materials
    for f in bm.faces:
        if len(f.verts) != 3:
            continue
        i0, i1, i2 = f.verts[0].index, f.verts[1].index, f.verts[2].index
        u0, v0 = f.loops[0][uv_layer].uv
        u1, v1 = f.loops[1][uv_layer].uv
        u2, v2 = f.loops[2][uv_layer].uv

        # Check outward winding against converted Blender face normal en = (bn.x, bn.z, bn.y)
        p0 = Vector(verts[i0])
        p1 = Vector(verts[i1])
        p2 = Vector(verts[i2])
        en = Vector((f.normal.x, f.normal.z, f.normal.y))
        if (p1 - p0).cross(p2 - p0).dot(en) < 0.0:
            i1, i2 = i2, i1
            u1, u2 = u2, u1
            v1, v2 = v2, v1

        mat = mats[f.material_index] if f.material_index < len(mats) else None
        color = int(mat.get("color_hex", "0xFFFFFFFF"), 16) if mat else 0xFFFFFFFF
        tex_id = int(mat.get("tex_id", 0xFFFF)) if mat else 0xFFFF
        flags = int(mat.get("flags", 0)) if mat else 0

        tris.append((
            i0, i1, i2, tex_id, color,
            u0 * TEX_SIZE, v0 * TEX_SIZE,
            u1 * TEX_SIZE, v1 * TEX_SIZE,
            u2 * TEX_SIZE, v2 * TEX_SIZE,
            flags,
        ))
    bm.free()
    return verts, tris


def main():
    os.makedirs("assets", exist_ok=True)
    os.makedirs("src", exist_ok=True)

    # Clear default scene
    bpy.ops.wm.read_factory_settings(use_empty=True)

    textures = generate_textures()
    imgs = create_blender_images(textures)

    # Materials
    m_body_ov  = make_material("CoasterBody", 0xFFE63030, flags=2)
    m_chassis  = make_material("Chassis", 0xFF282E38)
    m_seat     = make_material("Seat", 0xFF1F242D)
    m_chrome   = make_material("Chrome", 0xFFD2DAE4)
    m_glass    = make_material("Windshield", 0xFF66D8F8)
    m_glow     = make_material("Headlight", 0xFFFFEA55)
    m_wood     = make_material("WoodPlank", 0xFFA67448, tex_id=7, imgs=imgs)
    m_roof     = make_material("RedShingle", 0xFFD03832, tex_id=6, imgs=imgs)
    m_cream    = make_material("CreamTrim", 0xFFF4ECDA)
    m_gold     = make_material("GoldTrim", 0xFFF2BE38)
    m_darkwin  = make_material("DarkWindow", 0xFF222832)
    m_pine1    = make_material("PineDark", 0xFF216434)
    m_pine2    = make_material("PineMid", 0xFF2C7B3E)
    m_pine3    = make_material("PineBright", 0xFF39944A)
    m_leaf1    = make_material("LeafMid", 0xFF42A842)
    m_leaf2    = make_material("LeafBright", 0xFF5AC250)
    m_leaf3    = make_material("LeafDark", 0xFF2F8436)
    m_steel_bl = make_material("SteelBlue", 0xFF4B6484)
    m_concrete = make_material("Concrete", 0xFF98A0AA)
    m_white    = make_material("RimWhite", 0xFFEDF2F8)
    m_gond0    = make_material("GondRed", 0xFFE63B3B)
    m_gond1    = make_material("GondBlue", 0xFF3B82F6)
    m_gond2    = make_material("GondGold", 0xFFF59E0B)
    m_gond3    = make_material("GondGreen", 0xFF10B981)
    m_gond4    = make_material("GondPink", 0xFFEC4899)
    m_shirt_ov = make_material("GuestShirt", 0xFFE63B3B, flags=2)
    m_skin     = make_material("GuestSkin", 0xFFF2C49B)
    m_pants    = make_material("GuestPants", 0xFF2B3B58)
    m_hair     = make_material("GuestHair", 0xFF3A271D)

    objs = [
        build_coaster_car("_mesh_coaster_lead", True,  [m_body_ov, m_chassis, m_seat, m_chrome, m_glass, m_glow], (0.0, 0.0, 0.0)),
        build_coaster_car("_mesh_coaster_car",  False, [m_body_ov, m_chassis, m_seat, m_chrome], (2.5, 0.0, 0.0)),
        build_station([m_wood, m_roof, m_cream, m_chassis], (7.0, 0.0, 0.0)),
        build_pine([m_wood, m_pine1, m_pine2, m_pine3], (13.0, 0.0, 0.0)),
        build_oak([m_wood, m_leaf1, m_leaf2, m_leaf3], (16.5, 0.0, 0.0)),
        build_kiosk([m_wood, m_cream, m_roof, m_gold, m_darkwin], (20.5, 0.0, 0.0)),
        build_arch([m_wood, m_roof, m_cream, m_gold], (25.0, 0.0, 0.0)),
        build_ferris_base([m_steel_bl, m_concrete, m_gold], (32.0, 0.0, 0.0)),
        build_ferris_wheel([m_white, m_gold, m_gond0, m_gond1, m_gond2, m_gond3, m_gond4], (32.0, 0.0, 4.55)),
        build_guest("_mesh_guest_idle",   0.0,  [m_shirt_ov, m_skin, m_pants, m_hair], (38.0, 0.0, 0.0)),
        build_guest("_mesh_guest_walk_a", 0.44, [m_shirt_ov, m_skin, m_pants, m_hair], (39.5, 0.0, 0.0)),
        build_guest("_mesh_guest_walk_b",-0.44, [m_shirt_ov, m_skin, m_pants, m_hair], (41.0, 0.0, 0.0)),
        build_carousel_base([m_wood, m_cream, m_roof, m_gold], (46.0, 0.0, 0.0)),
        build_carousel_horses([m_gold, m_white, m_gond2, m_gond4, m_gond1, m_gond0], (46.0, 0.0, 0.0)),
        build_viking_base([m_steel_bl, m_concrete, m_wood, m_gold], (53.0, 0.0, 0.0)),
        build_viking_ship([m_wood, m_steel_bl, m_gold, m_roof, m_seat], (53.0, 0.0, 4.20)),
        build_tower_mast([m_concrete, m_steel_bl, m_roof, m_cream, m_gold], (60.0, 0.0, 0.0)),
        build_tower_ring([m_steel_bl, m_gold, m_gond2, m_gond1, m_seat], (60.0, 0.0, 4.00)),
    ]

    bpy.ops.wm.save_as_mainfile(filepath=os.path.abspath(OUT_BLEND))

    # Emit pure ARM64 GAS assembly constants into src/assets_data.s
    with open(OUT_ASM, "w") as f:
        f.write("// Auto-generated by tools/gen_assets.py using Blender 5.3.0\n")
        f.write(".section __DATA,__const\n")
        f.write(".p2align 3\n")
        f.write(".global _tex_table\n")
        f.write("_tex_table:\n")
        for name in TEX_NAMES:
            f.write(f"    .quad {name}\n")
        f.write("\n.section __TEXT,__const\n\n")

        for name, pixels in textures:
            f.write(".p2align 4\n")
            f.write(f".global {name}\n")
            f.write(f"{name}:\n")
            for row in range(0, len(pixels), 8):
                vals = ", ".join(f"0x{p:08X}" for p in pixels[row:row + 8])
                f.write(f"    .long {vals}\n")
            f.write("\n")

        for obj in objs:
            mname = obj.name
            verts, tris = export_mesh_asm(obj)
            print(f"Exported {mname}: {len(verts)} verts, {len(tris)} tris")
            f.write(".section __DATA,__const\n")
            f.write(".p2align 3\n")
            f.write(f".global {mname}\n")
            f.write(f"{mname}:\n")
            f.write(f"    .long {len(verts)}, {len(tris)}\n")
            f.write(f"    .quad {mname}_verts\n")
            f.write(f"    .quad {mname}_tris\n\n")

            f.write(".section __TEXT,__const\n")
            f.write(".p2align 4\n")
            f.write(f"{mname}_verts:\n")
            for x, y, z in verts:
                f.write(f"    .float {x:.6f}, {y:.6f}, {z:.6f}, 0.0\n")
            f.write("\n")

            f.write(".p2align 2\n")
            f.write(f"{mname}_tris:\n")
            for i0, i1, i2, tid, col, u0, v0, u1, v1, u2, v2, flg in tris:
                f.write(f"    .short {i0}, {i1}, {i2}, {tid}\n")
                f.write(f"    .long 0x{col:08X}\n")
                f.write(f"    .float {u0:.4f}, {v0:.4f}, {u1:.4f}, {v1:.4f}, {u2:.4f}, {v2:.4f}\n")
                f.write(f"    .long {flg}\n")
            f.write("\n")

    print("Saved", OUT_BLEND, "and", OUT_ASM)


if __name__ == "__main__":
    main()
