"""Landmark kit: sauropod statue, volcano, floating island (top + rock), skull. Run:
blender --background --python blender/gen_landmarks.py -- <outdir>
Parts are modelled at true Roblox-stud size; each is normalised to a 2x2x2 box on export and stretched back in Lua.
Prints BBOX lines (size + centre in modelled coords) that World.lua uses for placement. Exports FFLandmarks.fbx + preview PNGs."""
import sys, os, math, random
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import bpy
from mathutils import Vector
import gen_kit as K
import gen_world as W
from gen_kit import box, cone, rb
from gen_world import blob, make_flat

R = math.radians
BB = {}

def record(name, objs):
    pts = []
    for o in objs:
        pts += [o.matrix_world @ Vector(c) for c in o.bound_box]
    mn = Vector((min(p.x for p in pts), min(p.y for p in pts), min(p.z for p in pts)))
    mx = Vector((max(p.x for p in pts), max(p.y for p in pts), max(p.z for p in pts)))
    # blender (x, y, z) -> roblox (x, z, -y)
    s = mx - mn; c = (mn + mx) / 2
    BB[name] = ((round(s.x, 1), round(s.z, 1), round(s.y, 1)), (round(c.x, 1), round(c.z, 1), round(-c.y, 1)))

def wrap(name, builder):
    def b():
        objs = builder()
        record(name, objs)
        return objs
    return b

def sauro():
    col = []
    col.append(blob("body", (0, 46, 0), (22, 20, 34), 3, 2, 0.06))
    col.append(blob("hip", (0, 42, 22), (20, 18, 16), 4, 2, 0.06))
    col.append(cone("neck0", (0, 52, -16), (0, 92, -48), 13, 8, 12))
    col.append(cone("neck1", (0, 92, -48), (0, 120, -50), 8.5, 6.5, 12))
    col.append(blob("head", (0, 124, -57), (8, 6.5, 11), 5, 2, 0.05))
    col.append(blob("snout", (0, 121, -66), (5.5, 4.2, 7), 6, 1, 0.05))
    for sx in (-4.6, 4.6):
        col.append(blob("eye%s" % sx, (sx, 127, -62), (2.4, 2.4, 2.4), 7, 1, 0.0))
    col.append(cone("tail1", (0, 40, 22), (0, 24, 62), 12, 7.5, 12))
    col.append(cone("tail2", (0, 24, 62), (0, 11, 102), 7.5, 1.5, 12))
    for lx in (-16, 16):
        for lz in (-16, 16):
            col.append(cone("leg", (lx, 4, lz), (lx, 40, lz), 9.5, 8.2, 12))
            col.append(blob("foot", (lx, 3, lz + (-3 if lz < 0 else 3)), (9.5, 3.5, 10.5), 8, 1, 0.05))
    return col

def skull():
    col = []
    col.append(blob("cranium", (0, 0, 0), (7.6, 4.8, 5.8), 11, 2, 0.05))
    col.append(blob("snout", (0, -2.2, 6.8), (4.4, 2.7, 4.2), 12, 2, 0.05))
    col.append(blob("brow", (0, 2.0, 5.0), (7.2, 1.0, 1.7), 13, 1, 0.05))
    for sx in (-6.2, 6.2):
        col.append(blob("cheek", (sx, -1.6, 3.6), (1.8, 1.6, 2.6), 14, 1, 0.05))
        col.append(cone("horn", (sx * 0.85, 3.0, -1.0), (sx * 1.75, 12.0, -3.0), 1.9, 0.0, 6))
    col.append(box("jaw", (0, -4.4, 6.6), (3.6, 0.9, 4.2)))
    for t in range(-3, 4):
        col.append(cone("tooth", (t * 1.1, -3.5, 10.4), (t * 1.1, -6.2, 10.4), 0.65, 0.0, 4))
    return col

def volcano():
    col = []
    col.append(cone("cone", (0, 0, 0), (0, 178, 0), 168, 34, 14))
    rnd = random.Random(21)
    for k in range(18):
        a = k / 18 * math.pi * 2 + rnd.uniform(-0.1, 0.1)
        r0 = rnd.uniform(110, 150)
        col.append(cone("ridge", (math.cos(a) * r0, 6, math.sin(a) * r0), (math.cos(a) * 42, 172, math.sin(a) * 42), rnd.uniform(7, 11), 3.0, 4))
    for k in range(10):
        a = k / 10 * math.pi * 2 + 0.2
        col.append(blob("boulder", (math.cos(a) * 172, 5, math.sin(a) * 172), (18, 12, 18), 30 + k, 1, 0.2))
    for ring in range(6):
        y = 18 + ring * 27
        rr = 168 - (y / 178) * 134 + 2
        n = 10 + (5 - ring) * 2
        for k in range(n):
            a = k / n * math.pi * 2 + ring * 0.37 + rnd.uniform(-0.12, 0.12)
            sz = rnd.uniform(13, 21) * (1 - ring * 0.08)
            col.append(blob("slab", (math.cos(a) * rr, y, math.sin(a) * rr), (sz, sz * 0.6, sz), 100 + ring * 40 + k, 1, 0.22))
    for k in range(8):
        a = k / 8 * math.pi * 2
        col.append(blob("lip", (math.cos(a) * 36, 178, math.sin(a) * 36), (9, 6, 9), 60 + k, 1, 0.2))
    return col

def island_top():
    return [cone("puck", (0, 0, 0), (0, 4, 0), 17, 16, 10), blob("tuft", (6, 3.6, 4), (4, 1.6, 4), 41, 1, 0.1), blob("tuft2", (-7, 3.6, -3), (3.4, 1.4, 3.4), 42, 1, 0.1),
            cone("rim", (0, -0.6, 0), (0, 0.8, 0), 17.8, 17.4, 10)]

def island_rock():
    return [cone("r0", (0, 0, 0), (0, -6, 0), 15.5, 12.5, 9), cone("r1", (0, -6, 0), (0, -12, 0), 12.5, 8.5, 9), cone("r2", (0, -12, 0), (0, -18, 0), 8.5, 5, 9),
            cone("r3", (0, -18, 0), (0, -24, 0), 5, 0.6, 8), blob("c1", (8, -5, 4), (5, 3, 5), 51, 1, 0.2), blob("c2", (-7, -9, -4), (4, 3, 4), 52, 1, 0.2)]

BUILD = [("WSauro", sauro), ("WSkull", skull), ("WVolcano", volcano), ("WIslandTop", island_top), ("WIslandRock", island_rock)]
COLS = {"WSauro": (0.45, 0.7, 0.4), "WSkull": (0.93, 0.9, 0.8), "WVolcano": (0.32, 0.25, 0.27), "WIslandTop": (0.3, 0.7, 0.3), "WIslandRock": (0.55, 0.4, 0.32)}

def main():
    out = K.OUT
    K.clear()
    for nm, fn in BUILD:
        make_flat(nm, wrap(nm, fn))
    for nm in BB:
        print("BBOX", nm, BB[nm][0], BB[nm][1])
    # preview first (true scale, before the unit-box export positions)
    def mat(o, c):
        m = bpy.data.materials.new(o.name + "m"); m.use_nodes = True
        b = m.node_tree.nodes.get("Principled BSDF")
        if b:
            b.inputs["Base Color"].default_value = (c[0], c[1], c[2], 1); b.inputs["Roughness"].default_value = 0.7
        o.data.materials.clear(); o.data.materials.append(m)
    bpy.ops.mesh.primitive_plane_add(size=2000, location=(0, 0, -0.01))
    fm = bpy.data.materials.new("floor"); fm.diffuse_color = (0.62, 0.55, 0.40, 1); bpy.context.active_object.data.materials.append(fm)
    bpy.ops.object.light_add(type="SUN", location=(5, -8, 12)); bpy.context.active_object.data.energy = 2.2
    bpy.context.active_object.rotation_euler = (R(50), 0, R(30))
    sc = bpy.context.scene
    sc.render.engine = "BLENDER_EEVEE"; sc.view_settings.view_transform = "Standard"
    sc.render.resolution_x, sc.render.resolution_y = 1100, 800
    sc.world = bpy.data.worlds.new("w"); sc.world.use_nodes = True
    bg = sc.world.node_tree.nodes.get("Background")
    if bg:
        bg.inputs[0].default_value = (0.62, 0.78, 0.95, 1); bg.inputs[1].default_value = 0.6
    bpy.ops.object.camera_add(); cam = bpy.context.active_object; cam.data.clip_end = 5000
    sc.camera = cam
    shots = {"WSauro": ((0, 0, 0), rb(150, 90, -230), rb(0, 62, 20)),
             "WSkull": ((0, 0, 0), rb(18, 6, 34), rb(0, 0, 3)),
             "WVolcano": ((0, 0, 0), rb(300, 190, -460), rb(0, 80, 0)),
             "WIslandTop": ((0, 0, 0), rb(40, 18, -52), rb(0, 0, 0))}
    for nm in ("WSauro", "WSkull", "WVolcano"):
        for o in bpy.data.objects:
            if o.name in K.PARTS: o.hide_render = True
        o = K.PARTS[nm]; o.hide_render = False
        size, center = BB[nm]
        o.location = rb(center[0], center[1], center[2]); o.scale = (size[0] / 2, size[2] / 2, size[1] / 2)
        mat(o, COLS[nm])
        cam.location = shots[nm][1]
        cam.rotation_euler = (shots[nm][2] - cam.location).to_track_quat("-Z", "Y").to_euler()
        sc.render.filepath = os.path.join(out, "lm_%s.png" % nm)
        bpy.ops.render.render(write_still=True)
    for o in bpy.data.objects:
        if o.name in K.PARTS: o.hide_render = True
    for nm, dy in (("WIslandTop", 0), ("WIslandRock", 0)):
        o = K.PARTS[nm]; o.hide_render = False
        size, center = BB[nm]
        o.location = rb(center[0], center[1], center[2]); o.scale = (size[0] / 2, size[2] / 2, size[1] / 2)
        mat(o, COLS[nm])
    cam.location = rb(60, 20, -70)
    cam.rotation_euler = (rb(0, -8, 0) - cam.location).to_track_quat("-Z", "Y").to_euler()
    sc.render.filepath = os.path.join(out, "lm_island.png")
    bpy.ops.render.render(write_still=True)
    # export: unit boxes spaced along X
    for i, (nm, _) in enumerate(BUILD):
        o = K.PARTS[nm]; o.hide_render = False; o.hide_viewport = False
        o.location = (i * 3.0, 0, 0); o.scale = (1, 1, 1); o.select_set(True)
    bpy.ops.object.select_all(action="DESELECT")
    for nm, _ in BUILD: K.PARTS[nm].select_set(True)
    bpy.ops.export_scene.fbx(filepath=os.path.join(out, "FFLandmarks.fbx"), use_selection=True, axis_forward="-Z", axis_up="Y",
                              apply_scale_options="FBX_SCALE_ALL", mesh_smooth_type="FACE")
    print("exported", [n for n, _ in BUILD])

main()
