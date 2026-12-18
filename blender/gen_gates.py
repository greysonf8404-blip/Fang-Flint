"""Gate crests (8 zones) + wall merlon, pennant, corner tower. Run:
blender --background --python blender/gen_gates.py -- <outdir>
Every mesh is normalised to a 2x2x2 box and stretched in Lua (sizes live in World.lua). Exports FFGates.fbx + gates_preview.png."""
import sys, os, math, random
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import bpy
from mathutils import Vector
import gen_kit as K
import gen_world as W
from gen_kit import box, cone, rb
from gen_world import blob, make_flat

R = math.radians

def crest_leaf():
    out = []
    for k in range(-2, 3):
        a = R(-k * 24)
        tip = (math.sin(a) * 5.2, 0.3 + math.cos(a) * 5.2 - abs(k) * 0.5, 0)
        out.append(cone("leaf%d" % k, (k * 0.5, 0, 0), (tip[0] + k * 0.5, tip[1], 0), 0.95, 0.0, 6))
        out.append(box("vein%d" % k, ((tip[0] + k * 0.5) * 0.5, tip[1] * 0.5, 0.5), (0.06, tip[1] * 0.45, 0.04), (0, 0, a)))
    return out

def crest_sun():
    out = [blob("sun", (0, 2.6, 0), (2.5, 2.5, 0.9), 71, 2, 0.04)]
    for k in range(10):
        a = k / 10 * math.pi * 2
        out.append(cone("ray%d" % k, (math.cos(a) * 2.4, 2.6 + math.sin(a) * 2.4, 0), (math.cos(a) * 4.0, 2.6 + math.sin(a) * 4.0, 0), 0.38, 0.0, 4))
    for sx in (-1, 1):
        out.append(cone("horn%d" % sx, (sx * 3.4, 2.6, 0), (sx * 5.2, 5.4, 0), 0.8, 0.0, 6))
    return out

def crest_tar():
    out = []
    for k, (x, r) in enumerate([(-3.3, 1.5), (0, 2.1), (3.3, 1.5)]):
        out.append(blob("bub%d" % k, (x, 1.8 + r * 0.55, 0), (r, r, r * 0.8), 80 + k, 2, 0.06))
        out.append(cone("drip%d" % k, (x + 0.3, 1.2, 0), (x + 0.3, -0.5, 0), 0.4, 0.0, 6))
    out.append(blob("pop", (1.4, 4.6, 0), (0.55, 0.55, 0.5), 90, 1, 0.05))
    return out

def crest_frost():
    out = []
    for k in range(-3, 4):
        h = 5.4 - abs(k) * 0.8
        out.append(cone("shard%d" % k, (k * 1.35, 0, 0), (k * 1.5 + k * 0.15, h, 0), 0.8, 0.0, 5))
    out.append(cone("big", (0, 0, 0.3), (0.3, 6.0, 0.3), 1.1, 0.0, 5))
    return out

def crest_flame():
    out = []
    for k, (x, h, w) in enumerate([(-3.2, 3.8, 1.0), (-1.6, 5.2, 1.3), (0, 6.2, 1.5), (1.6, 5.2, 1.3), (3.2, 3.8, 1.0)]):
        out.append(cone("fl%d" % k, (x, 0, 0), (x + (0.3 if k % 2 else -0.3), h, 0), w, 0.0, 6))
        out.append(cone("fli%d" % k, (x, 0.2, 0.5), (x, h * 0.6, 0.5), w * 0.55, 0.0, 5))
    return out

def crest_gem():
    out = []
    spots = [(0, 0, 0, 6.2, 1.5), (-2.2, 0, 0.3, 4.4, 1.1), (2.2, 0, 0.3, 4.4, 1.1), (-3.6, 0, 0, 2.8, 0.8), (3.6, 0, 0, 2.8, 0.8)]
    for k, (x, y, z, h, w) in enumerate(spots):
        t = -0.25 * x
        out.append(cone("g%d" % k, (x, y, z), (x + t, h, z), w, 0.0, 6))
        out.append(cone("gb%d" % k, (x, y, z), (x, -0.4, z), w, w * 0.6, 6))
    return out

def crest_bones():
    out = []
    for sg in (-1, 1):
        a = R(25 * sg)
        dx, dy = math.sin(a) * 3.2, math.cos(a) * 3.2
        out.append(cone("bone%d" % sg, (-dx, 2.4 - dy * 0.6, 0), (dx, 2.4 + dy * 0.6, 0), 0.4, 0.4, 8))
        for e in (-1, 1):
            out.append(blob("knob%d_%d" % (sg, e), (e * dx, 2.4 + e * dy * 0.6, 0), (0.7, 0.7, 0.7), 100 + sg * 3 + e, 1, 0.05))
    out.append(blob("skull", (0, 3.7, 0.5), (1.9, 1.7, 1.5), 110, 2, 0.05))
    out.append(blob("jaw", (0, 2.4, 0.8), (1.2, 0.7, 1.0), 111, 1, 0.05))
    return out

def crest_heart():
    out = []
    for sx in (-1.25, 1.25):
        out.append(blob("lobe%s" % sx, (sx, 3.6, 0), (1.9, 1.9, 1.2), 120, 2, 0.04))
    out.append(cone("tip", (0, 4.0, 0), (0, 0.2, 0), 3.0, 0.2, 4))
    out.append(cone("vein", (-1.6, 5.4, 0.9), (-2.6, 6.6, 0.9), 0.3, 0.1, 5))
    out.append(cone("vein2", (1.6, 5.4, 0.9), (2.6, 6.6, 0.9), 0.3, 0.1, 5))
    return out

def merlon():
    return [box("m", (0, 0, 0), (1, 0.8, 1)), box("cap", (0, 0.95, 0), (1.12, 0.22, 1.12)),
            box("slot", (0, 0.2, 1.02), (0.28, 0.45, 0.05))]

def pennant():
    out = []
    n = 6
    for i in range(n):
        x = i * 1.0
        out.append(box("p%d" % i, (x, math.sin(i * 0.9) * 0.35, 0), (0.55, 1.6 - i * 0.22, 0.06)))
    return out

def tower():
    out = [cone("shaft", (0, 0, 0), (0, 40, 0), 12, 11, 8), cone("belt", (0, 14, 0), (0, 16, 0), 12.8, 12.8, 8),
           cone("belt2", (0, 30, 0), (0, 32, 0), 12.4, 12.4, 8), cone("deck", (0, 40, 0), (0, 42.5, 0), 13.8, 13.8, 8),
           cone("roof", (0, 42.5, 0), (0, 58, 0), 14.0, 0.0, 8), cone("spire", (0, 58, 0), (0, 64, 0), 0.6, 0.0, 5)]
    for k in range(8):
        a = k / 8 * math.pi * 2
        out.append(box("crn%d" % k, (math.cos(a) * 13.5, 44.2, math.sin(a) * 13.5), (1.3, 1.2, 1.3)))
    for k in range(4):
        a = k * math.pi / 2 + math.pi / 4
        out.append(box("win%d" % k, (math.cos(a) * 11.6, 26, math.sin(a) * 11.6), (1.2, 2.2, 0.5), (0, -a, 0)))
    return out

BUILD = [("WCrestLeaf", crest_leaf, "f"), ("WCrestSun", crest_sun, "f"), ("WCrestTar", crest_tar, "f"), ("WCrestFrost", crest_frost, "f"),
         ("WCrestFlame", crest_flame, "f"), ("WCrestGem", crest_gem, "f"), ("WCrestBones", crest_bones, "f"), ("WCrestHeart", crest_heart, "f"),
         ("WMerlon", merlon, "s"), ("WPennant", pennant, "s"), ("WTower", tower, "f")]
COLS = {"WCrestLeaf": (0.3, 0.7, 0.3), "WCrestSun": (1.0, 0.65, 0.25), "WCrestTar": (0.15, 0.17, 0.2), "WCrestFrost": (0.65, 0.85, 1.0),
        "WCrestFlame": (1.0, 0.45, 0.15), "WCrestGem": (0.7, 0.45, 1.0), "WCrestBones": (0.95, 0.92, 0.85), "WCrestHeart": (1.0, 0.25, 0.35),
        "WMerlon": (0.85, 0.75, 0.6), "WPennant": (0.2, 0.7, 0.75), "WTower": (0.82, 0.55, 0.4)}
SIZES = {"WCrestLeaf": (9.5, 6, 1.4), "WCrestSun": (10.4, 5.4, 2), "WCrestTar": (10.5, 5, 3.4), "WCrestFrost": (10, 6, 2.2), "WCrestFlame": (9, 6.2, 2),
         "WCrestGem": (8.6, 6.2, 2.6), "WCrestBones": (7.4, 5.6, 2.4), "WCrestHeart": (8, 6.6, 2.6), "WMerlon": (9, 7, 9), "WPennant": (7, 4, 0.5), "WTower": (28, 64, 28)}

def main():
    out = K.OUT
    K.clear()
    for nm, fn, mode in BUILD:
        (make_flat if mode == "f" else K.make)(nm, fn) if mode == "f" else K.make(nm, fn, 1)
    for i, (nm, _, _) in enumerate(BUILD):
        K.PARTS[nm].location = (i * 3.0, 0, 0)
    bpy.ops.object.select_all(action="DESELECT")
    for nm, _, _ in BUILD: K.PARTS[nm].select_set(True)
    bpy.ops.export_scene.fbx(filepath=os.path.join(out, "FFGates.fbx"), use_selection=True, axis_forward="-Z", axis_up="Y",
                              apply_scale_options="FBX_SCALE_ALL", mesh_smooth_type="FACE")
    print("exported", [n for n, _, _ in BUILD])
    # preview: crests row (true size), then wall pieces
    x = -34
    for nm, _, _ in BUILD:
        o = K.PARTS[nm]; s = SIZES[nm]
        k = 0.42 if nm == "WTower" else 1.0
        o.scale = (s[0] / 2 * k, s[2] / 2 * k, s[1] / 2 * k)
        o.location = rb(x, s[1] / 2 * k, 0)
        x += s[0] * k * 0.5 + 3.2 + (s[0] * k * 0.5 if nm != "WTower" else 0) * 0
        mat = bpy.data.materials.new(nm + "m"); mat.use_nodes = True
        b = mat.node_tree.nodes.get("Principled BSDF"); c = COLS[nm]
        if b:
            b.inputs["Base Color"].default_value = (c[0], c[1], c[2], 1); b.inputs["Roughness"].default_value = 0.6
        o.data.materials.clear(); o.data.materials.append(mat)
    bpy.ops.mesh.primitive_plane_add(size=400, location=(0, 0, -0.01))
    fm = bpy.data.materials.new("floor"); fm.diffuse_color = (0.62, 0.55, 0.40, 1); bpy.context.active_object.data.materials.append(fm)
    bpy.ops.object.light_add(type="SUN", location=(5, -8, 12)); bpy.context.active_object.data.energy = 2.2
    bpy.context.active_object.rotation_euler = (R(50), 0, R(30))
    sc = bpy.context.scene
    sc.render.engine = "BLENDER_EEVEE"; sc.view_settings.view_transform = "Standard"
    sc.render.resolution_x, sc.render.resolution_y = 2400, 800
    sc.world = bpy.data.worlds.new("w"); sc.world.use_nodes = True
    bg = sc.world.node_tree.nodes.get("Background")
    if bg:
        bg.inputs[0].default_value = (0.62, 0.78, 0.95, 1); bg.inputs[1].default_value = 0.6
    bpy.ops.object.camera_add(location=rb(14, 11, -70)); cam = bpy.context.active_object
    cam.data.lens = 34
    cam.rotation_euler = (rb(14, 8, 0) - cam.location).to_track_quat("-Z", "Y").to_euler()
    sc.camera = cam
    sc.render.filepath = os.path.join(out, "gates_preview.png")
    bpy.ops.render.render(write_still=True)

if __name__ == "__main__":
    main()
