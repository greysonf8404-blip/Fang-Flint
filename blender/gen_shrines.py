"""Shrine centrepieces: brazier, rib cradle, sky spire+ring, obsidian spikes. Run:
blender --background --python blender/gen_shrines.py -- <outdir>
Normalised to 2x2x2 each; sizes set in World.lua. Exports FFShrines.fbx + shrines_preview.png."""
import sys, os, math, random
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import bpy
import gen_kit as K
from gen_kit import box, cone, rb
from gen_world import blob, make_flat

R = math.radians

def brazier():
    out = [cone("bowl", (0, 1.6, 0), (0, 2.6, 0), 3.4, 3.2, 12), cone("belly", (0, 0.9, 0), (0, 1.7, 0), 2.1, 3.4, 12),
           cone("lip", (0, 2.5, 0), (0, 2.9, 0), 3.7, 3.7, 12), cone("stem", (0, 0.2, 0), (0, 1.0, 0), 0.9, 1.6, 8)]
    for k in range(4):
        a = k * math.pi / 2 + math.pi / 4
        out.append(cone("leg%d" % k, (math.cos(a) * 3.2, 0.0, math.sin(a) * 3.2), (math.cos(a) * 1.6, 1.4, math.sin(a) * 1.6), 0.5, 0.35, 6))
        out.append(blob("foot%d" % k, (math.cos(a) * 3.3, 0.15, math.sin(a) * 3.3), (0.7, 0.35, 0.7), 140 + k, 1, 0.1))
    return out

def ribs():
    out = [cone("base", (0, 0, 0), (0, 0.5, 0), 3.6, 3.2, 10)]
    for k in range(6):
        a = k * math.pi / 3
        x0, z0 = math.cos(a) * 3.3, math.sin(a) * 3.3
        x1, z1 = math.cos(a) * 1.0, math.sin(a) * 1.0
        out.append(cone("rib%d" % k, (x0, 0.3, z0), (math.cos(a) * 3.6, 2.6, math.sin(a) * 3.6), 0.34, 0.28, 6))
        out.append(cone("ribu%d" % k, (math.cos(a) * 3.6, 2.6, math.sin(a) * 3.6), (x1, 5.2, z1), 0.28, 0.12, 6))
    out.append(blob("knuckle", (0, 0.5, 0), (3.6, 0.5, 3.6), 150, 1, 0.1))
    return out

def spire():
    out = [cone("shaft", (0, 0, 0), (0, 5.6, 0), 1.5, 0.5, 8), cone("foot", (0, 0, 0), (0, 0.8, 0), 2.4, 1.6, 8)]
    n = 10
    for k in range(n):
        a = k / n * math.pi * 2
        out.append(blob("seg%d" % k, (math.cos(a) * 4.6, 7.2, math.sin(a) * 4.6), (1.05, 0.55, 1.05), 160 + k, 1, 0.1))
    for k in range(4):
        a = k * math.pi / 2
        out.append(cone("strut%d" % k, (0, 5.0, 0), (math.cos(a) * 4.2, 7.0, math.sin(a) * 4.2), 0.22, 0.18, 5))
    return out

def spikes():
    out = []
    rnd = random.Random(5)
    for k in range(7):
        a = k / 7 * math.pi * 2
        h = 5.0 + (k % 3) * 0.9
        for flip, r in ((0, 3.8), (1, 4.4)):
            aa = a + flip * math.pi / 7
            out.append(cone("sp%d_%d" % (k, flip), (math.cos(aa) * r, 0, math.sin(aa) * r), (math.cos(aa) * (r - 0.5), h - flip * 1.2, math.sin(aa) * (r - 0.5)), 0.85, 0.0, 5))
    return out

BUILD = [("WShrineBrazier", brazier, (6.8, 3.0, 6.8), (0.35, 0.28, 0.25)), ("WShrineRibs", ribs, (7.4, 5.6, 7.4), (0.93, 0.88, 0.7)),
         ("WShrineSpire", spire, (10.4, 8.2, 10.4), (0.6, 0.72, 0.92)), ("WShrineSpikes", spikes, (9.6, 6.6, 9.6), (0.18, 0.15, 0.2))]

def main():
    out = K.OUT
    K.clear()
    for nm, fn, _, _ in BUILD:
        make_flat(nm, fn)
    for i, (nm, _, _, _) in enumerate(BUILD):
        K.PARTS[nm].location = (i * 3.0, 0, 0)
    bpy.ops.object.select_all(action="DESELECT")
    for nm, _, _, _ in BUILD: K.PARTS[nm].select_set(True)
    bpy.ops.export_scene.fbx(filepath=os.path.join(out, "FFShrines.fbx"), use_selection=True, axis_forward="-Z", axis_up="Y",
                              apply_scale_options="FBX_SCALE_ALL", mesh_smooth_type="FACE")
    print("exported", [n for n, _, _, _ in BUILD])
    for i, (nm, _, s, c) in enumerate(BUILD):
        o = K.PARTS[nm]
        o.scale = (s[0] / 2, s[2] / 2, s[1] / 2)
        o.location = rb(-12 + i * 8.5, s[1] / 2, 0)
        mat = bpy.data.materials.new(nm + "m"); mat.use_nodes = True
        b = mat.node_tree.nodes.get("Principled BSDF")
        if b:
            b.inputs["Base Color"].default_value = (c[0], c[1], c[2], 1); b.inputs["Roughness"].default_value = 0.6
        o.data.materials.clear(); o.data.materials.append(mat)
    bpy.ops.mesh.primitive_plane_add(size=200, location=(0, 0, -0.01))
    fm = bpy.data.materials.new("floor"); fm.diffuse_color = (0.62, 0.55, 0.40, 1); bpy.context.active_object.data.materials.append(fm)
    bpy.ops.object.light_add(type="SUN", location=(5, -8, 12)); bpy.context.active_object.data.energy = 2.2
    bpy.context.active_object.rotation_euler = (R(50), 0, R(30))
    sc = bpy.context.scene
    sc.render.engine = "BLENDER_EEVEE"; sc.view_settings.view_transform = "Standard"
    sc.render.resolution_x, sc.render.resolution_y = 1800, 700
    sc.world = bpy.data.worlds.new("w"); sc.world.use_nodes = True
    bg = sc.world.node_tree.nodes.get("Background")
    if bg:
        bg.inputs[0].default_value = (0.62, 0.78, 0.95, 1); bg.inputs[1].default_value = 0.6
    bpy.ops.object.camera_add(location=rb(1.5, 9, -26)); cam = bpy.context.active_object
    cam.data.lens = 30
    cam.rotation_euler = (rb(1.5, 3, 0) - cam.location).to_track_quat("-Z", "Y").to_euler()
    sc.camera = cam
    sc.render.filepath = os.path.join(out, "shrines_preview.png")
    bpy.ops.render.render(write_still=True)

if __name__ == "__main__":
    main()
