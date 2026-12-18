"""World prop kit (trees, rocks, crystals...). Run:
blender --background --python blender/gen_world.py -- <outdir>
Faceted, chunky low-poly props. Every mesh is normalised to a 2x2x2 box (like gen_kit.py) and stretched to size in Lua.
Exports FFWorld.fbx (all parts spaced along X) + world_preview.png."""
import sys, os, math, random
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import bpy
from mathutils import Vector
import gen_kit as K
from gen_kit import box, pyr, cone, ell, rb

R = math.radians

def flat(obj):
    bpy.context.view_layer.objects.active = obj
    obj.select_set(True)
    bpy.ops.object.shade_flat()

def blob(name, c, r, seed, sub=2, jit=0.18, flatten_bottom=0.0):
    """faceted lumpy ico-sphere (rock / leaf clump)."""
    bpy.ops.mesh.primitive_ico_sphere_add(subdivisions=sub, radius=1, location=rb(*c))
    o = bpy.context.active_object
    o.name = name
    rnd = random.Random(seed)
    for v in o.data.vertices:
        f = 1 + rnd.uniform(-jit, jit)
        v.co *= f
        if flatten_bottom and v.co.z < -0.3:
            v.co.z = -0.3 - (-0.3 - v.co.z) * (1 - flatten_bottom)
    o.scale = (r[0], r[2], r[1])
    bpy.ops.object.transform_apply(scale=True)
    return o

def prism(name, base, tip, r, sides=6, topr=0.0, seg_tip=None):
    return cone(name, base, tip, r, topr, sides)

def make_flat(name, builder):
    objs = builder()
    bpy.ops.object.select_all(action="DESELECT")
    for o in objs:
        o.select_set(True)
    bpy.context.view_layer.objects.active = objs[0]
    bpy.ops.object.join()
    o = bpy.context.active_object
    o.name = name
    flat(o)
    K.fit_to_unit(o)
    K.PARTS[name] = o
    return o

def make_smooth(name, builder):
    return K.make(name, builder, 1)

# ---------------------------------------------------------------- trees
def tree_trunk():
    return [cone("t0", (0, 0, 0), (0, 1.6, 0), 0.62, 0.42, 8), cone("t1", (0, 1.4, 0), (0.12, 3.0, 0.05), 0.44, 0.3, 8),
            cone("r1", (0, 0.1, 0), (0.9, -0.1, 0.2), 0.22, 0.05, 5), cone("r2", (0, 0.1, 0), (-0.8, -0.1, -0.5), 0.22, 0.05, 5),
            cone("r3", (0, 0.1, 0), (0.1, -0.1, 0.95), 0.2, 0.05, 5), cone("b1", (0.05, 2.4, 0), (0.9, 3.2, 0.1), 0.16, 0.08, 6)]

def tree_leaves():
    out = []
    spots = [(0, 0, 0, 1.5), (1.1, -0.2, 0.3, 1.0), (-1.0, -0.1, -0.2, 1.05), (0.1, 0.9, 0.2, 0.95), (0.2, -0.15, -1.1, 0.9), (-0.2, 0.2, 1.1, 0.9)]
    for i, (x, y, z, s) in enumerate(spots):
        out.append(blob("l%d" % i, (x, y, z), (s, s * 0.82, s), 10 + i, 2, 0.14))
    return out

# ---------------------------------------------------------------- rocks
def rock(seed):
    def b():
        out = [blob("a", (0, 0.2, 0), (1.2, 0.85, 1.0), seed, 2, 0.22, 0.6)]
        out.append(blob("b", (0.7, 0.0, 0.45), (0.6, 0.45, 0.55), seed + 1, 1, 0.25, 0.6))
        if seed % 2:
            out.append(blob("c", (-0.8, 0.0, -0.3), (0.5, 0.4, 0.5), seed + 2, 1, 0.25, 0.6))
        return out
    return b

# ---------------------------------------------------------------- mushroom
def mush_stem():
    return [cone("s", (0, 0, 0), (0, 1.5, 0), 0.5, 0.38, 10), cone("s2", (0, 0, 0), (0, 0.35, 0), 0.7, 0.5, 10)]

def mush_cap():
    o = ell("cap", (0, 0.3, 0), (1.3, 0.9, 1.3), 22, 12)
    u = ell("under", (0, 0.0, 0), (1.2, 0.35, 1.2), 22, 8)
    return [o, u]

# ---------------------------------------------------------------- cactus
def cactus():
    p = [cone("main", (0, 0, 0), (0, 3.2, 0), 0.5, 0.45, 10), ell("top", (0, 3.2, 0), (0.45, 0.45, 0.45), 14, 8)]
    for sx in (-1, 1):
        p += [cone("armh%d" % sx, (sx * 0.4, 1.6, 0), (sx * 1.3, 1.6, 0), 0.26, 0.26, 8),
              cone("armv%d" % sx, (sx * 1.3, 1.5, 0), (sx * 1.3, 2.5 + (0.3 if sx > 0 else 0), 0), 0.26, 0.24, 8),
              ell("armt%d" % sx, (sx * 1.3, 2.5 + (0.3 if sx > 0 else 0), 0), (0.25, 0.25, 0.25), 10, 6)]
    for i in range(8):
        a = i * math.tau / 8
        p.append(box("rib%d" % i, (math.cos(a) * 0.5, 1.6, math.sin(a) * 0.5), (0.03, 1.5, 0.03)))
    return p

# ---------------------------------------------------------------- crystals
def crystals(seed, n=7, tall=1.0):
    def b():
        rnd = random.Random(seed)
        out = []
        for i in range(n):
            ang = i * math.tau / n + rnd.uniform(-0.3, 0.3)
            d = 0.0 if i == 0 else rnd.uniform(0.5, 1.0)
            h = (2.6 if i == 0 else rnd.uniform(1.0, 2.0)) * tall
            r = 0.3 if i == 0 else rnd.uniform(0.2, 0.32)
            x, z = math.cos(ang) * d, math.sin(ang) * d
            tx, tz = x + math.cos(ang) * 0.4 * (i > 0), z + math.sin(ang) * 0.4 * (i > 0)
            out.append(cone("c%d" % i, (x, 0, z), (tx, h * 0.72, tz), r, r * 0.9, 6))
            out.append(cone("t%d" % i, (tx, h * 0.72, tz), (tx + rnd.uniform(-0.05, 0.05), h, tz), r * 0.9, 0.0, 6))
        return out
    return b

# ---------------------------------------------------------------- torch
def torch_pole():
    return [cone("p", (0, 0, 0), (0, 3.4, 0), 0.22, 0.17, 8), cone("p2", (0, 0, 0), (0, 0.5, 0), 0.34, 0.24, 8),
            cone("w1", (0, 2.2, 0), (0, 2.5, 0), 0.3, 0.3, 8)]

def torch_bowl():
    return [cone("bowl", (0, 0, 0), (0, 0.9, 0), 0.45, 0.85, 10), cone("rim", (0, 0.85, 0), (0, 1.0, 0), 0.9, 0.9, 10),
            cone("coals", (0, 0.9, 0), (0, 1.0, 0), 0.7, 0.7, 10)]

# ---------------------------------------------------------------- totem segment (carved block with eye sockets)
def totem_seg():
    p = [box("body", (0, 0, 0), (1.0, 1.0, 1.0)), box("capb", (0, 1.0, 0), (1.12, 0.12, 1.12)), box("capt", (0, -1.0, 0), (1.12, 0.12, 1.12)),
         box("brow", (0, 0.5, -1.12), (0.9, 0.14, 0.2)), box("browL", (-0.45, 0.2, -1.1), (0.3, 0.28, 0.16)), box("browR", (0.45, 0.2, -1.1), (0.3, 0.28, 0.16)),
         box("nose", (0, -0.15, -1.2), (0.2, 0.32, 0.25)), box("teeth", (0, -0.6, -1.1), (0.7, 0.2, 0.18))]
    return p

# ---------------------------------------------------------------- bone arch
def bone_arch():
    p = []
    pts = []
    steps = 14
    for i in range(steps + 1):
        a = math.pi * i / steps
        pts.append((math.cos(a) * 3.0, math.sin(a) * 3.4, 0))
    for i in range(steps):
        a, b = pts[i], pts[i + 1]
        r = 0.42 * (1 - 0.25 * abs(i - steps / 2) / (steps / 2))
        p.append(cone("seg%d" % i, a, b, r, r, 8))
    for sx in (-1, 1):
        p.append(ell("knob%d" % sx, (sx * 3.0, 0.0, 0), (0.7, 0.55, 0.7), 14, 8))
        p.append(ell("knobT%d" % sx, (sx * 3.0, 0.0, 0.2), (0.5, 0.4, 0.5), 10, 6))
    return p

# ---------------------------------------------------------------- pillar (carved column)
def pillar():
    p = [cone("base", (0, 0, 0), (0, 0.5, 0), 1.0, 0.9, 8), cone("base2", (0, 0.5, 0), (0, 0.75, 0), 0.95, 0.8, 8),
         cone("shaft", (0, 0.75, 0), (0, 4.2, 0), 0.7, 0.62, 8),
         cone("collar1", (0, 1.8, 0), (0, 2.0, 0), 0.82, 0.82, 8), cone("collar2", (0, 3.0, 0), (0, 3.2, 0), 0.78, 0.78, 8),
         cone("cap1", (0, 4.2, 0), (0, 4.5, 0), 0.9, 0.95, 8), cone("cap2", (0, 4.5, 0), (0, 4.85, 0), 1.0, 1.0, 8)]
    for i in range(8):
        a = i * math.tau / 8 + math.pi / 8
        p.append(box("flute%d" % i, (math.cos(a) * 0.68, 2.4, math.sin(a) * 0.68), (0.07, 1.6, 0.07)))
    return p

# ---------------------------------------------------------------- ice shard
def ice():
    return crystals(77, 5, 1.2)()

BUILD = [
    ("WTreeTrunk", tree_trunk, "s"), ("WLeaves", tree_leaves, "f"),
    ("WRock1", rock(1), "f"), ("WRock2", rock(2), "f"), ("WRock3", rock(5), "f"),
    ("WMushStem", mush_stem, "s"), ("WMushCap", mush_cap, "s"), ("WCactus", cactus, "s"),
    ("WCrystals", crystals(3, 7), "f"), ("WIce", ice, "f"),
    ("WTorchPole", torch_pole, "s"), ("WTorchBowl", torch_bowl, "s"),
    ("WTotemSeg", totem_seg, "s"), ("WBoneArch", bone_arch, "s"), ("WPillar", pillar, "s"),
]

def main():
    out = K.OUT
    K.clear()
    for nm, fn, mode in BUILD:
        (make_flat if mode == "f" else make_smooth)(nm, fn)
    bpy.ops.object.select_all(action="DESELECT")
    for i, (nm, _, _) in enumerate(BUILD):
        o = K.PARTS[nm]; o.location = (i * 3.0, 0, 0); o.select_set(True)
    bpy.ops.export_scene.fbx(filepath=os.path.join(out, "FFWorld.fbx"), use_selection=True, axis_forward="-Z", axis_up="Y",
                              apply_scale_options="FBX_SCALE_ALL", mesh_smooth_type="FACE")
    print("exported", [n for n, _, _ in BUILD])
    # preview
    cols = {"WTreeTrunk": (0.46, 0.32, 0.2), "WLeaves": (0.35, 0.7, 0.3), "WRock1": (0.5, 0.48, 0.45), "WRock2": (0.48, 0.45, 0.42), "WRock3": (0.55, 0.5, 0.45),
            "WMushStem": (0.95, 0.92, 0.84), "WMushCap": (0.85, 0.25, 0.22), "WCactus": (0.3, 0.62, 0.32), "WCrystals": (0.6, 0.35, 0.9),
            "WIce": (0.6, 0.85, 1.0), "WTorchPole": (0.38, 0.25, 0.16), "WTorchBowl": (0.8, 0.58, 0.27), "WTotemSeg": (0.7, 0.45, 0.3),
            "WBoneArch": (0.93, 0.9, 0.8), "WPillar": (0.8, 0.72, 0.6)}
    sizes = {"WTreeTrunk": (1.6, 5, 1.6), "WLeaves": (6, 5, 6), "WRock1": (4, 2.5, 3.5), "WRock2": (4, 3, 3.5), "WRock3": (3.5, 2.5, 3),
             "WMushStem": (1.5, 2.2, 1.5), "WMushCap": (3.6, 2.2, 3.6), "WCactus": (3.4, 6, 1.4), "WCrystals": (3.5, 5, 3.5), "WIce": (3, 5, 3),
             "WTorchPole": (0.8, 7, 0.8), "WTorchBowl": (2.2, 1.6, 2.2), "WTotemSeg": (4, 4, 4), "WBoneArch": (9, 8, 1.6), "WPillar": (2.6, 9, 2.6)}
    pos = {}
    xs = [-18, -12, -7, -3, 1, 5.5, 8, 11, 15, 19, 23, 26, 29, 33, 38]
    for i, (nm, _, _) in enumerate(BUILD):
        o = K.PARTS[nm]
        s = sizes[nm]
        o.hide_render = False; o.hide_viewport = False
        o.location = rb(-24 + i * 3.6, s[1] / 2, 0)
        o.scale = (s[0] / 2, s[2] / 2, s[1] / 2)
        mat = bpy.data.materials.new(nm + "m"); mat.use_nodes = True
        b = mat.node_tree.nodes.get("Principled BSDF")
        if b:
            c = cols[nm]; b.inputs["Base Color"].default_value = (c[0], c[1], c[2], 1); b.inputs["Roughness"].default_value = 0.6
        o.data.materials.clear(); o.data.materials.append(mat)
    # trunk + leaves overlap in preview: lift leaves onto the trunk
    K.PARTS["WLeaves"].location = rb(-24 + 0 * 3.6, 7.2, 0)
    K.PARTS["WTreeTrunk"].location = rb(-24, 2.5, 0)
    bpy.ops.mesh.primitive_plane_add(size=300, location=(0, 0, 0))
    fm = bpy.data.materials.new("floor"); fm.diffuse_color = (0.62, 0.55, 0.40, 1); bpy.context.active_object.data.materials.append(fm)
    bpy.ops.object.light_add(type="SUN", location=(5, -8, 12)); bpy.context.active_object.data.energy = 2.0
    bpy.context.active_object.rotation_euler = (R(50), 0, R(30))
    bpy.ops.object.camera_add(location=rb(15, 9, -48)); cam = bpy.context.active_object
    cam.data.lens = 30
    cam.rotation_euler = (rb(15, 4, 0) - cam.location).to_track_quat("-Z", "Y").to_euler()
    sc = bpy.context.scene; sc.camera = cam
    sc.render.engine = "BLENDER_EEVEE"; sc.view_settings.view_transform = "Standard"
    sc.render.resolution_x, sc.render.resolution_y = 2000, 800
    sc.world = bpy.data.worlds.new("w"); sc.world.use_nodes = True
    bg = sc.world.node_tree.nodes.get("Background")
    if bg:
        bg.inputs[0].default_value = (0.62, 0.78, 0.95, 1); bg.inputs[1].default_value = 0.6
    sc.render.filepath = os.path.join(out, "world_preview.png")
    bpy.ops.render.render(write_still=True)
    cam.location = rb(-12, 8, -26)
    cam.rotation_euler = (rb(-12, 4, 0) - cam.location).to_track_quat("-Z", "Y").to_euler()
    sc.render.filepath = os.path.join(out, "world_preview2.png")
    bpy.ops.render.render(write_still=True)

if __name__ == "__main__":
    main()
