"""Roller lever kit: stem (rod + collars + flange), horizontal-cylinder grip, gold end cap, hinge housing. Run:
blender --background --python blender/gen_lever.py -- <outdir>
Each mesh is normalised to 2x2x2 and stretched in Lua (World.lua, lever block). Exports FFLever.fbx + lever_preview.png."""
import sys, os, math
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import bpy
import gen_kit as K
from gen_kit import box, cone, rb

R = math.radians

def stem():  # real size 1.8 x 5.6 x 1.8, base at y=0
    o = [cone("rod", (0, 0, 0), (0, 5.6, 0), 0.45, 0.45, 28),
         cone("flange", (0, 0, 0), (0, 0.4, 0), 0.9, 0.9, 28),
         cone("flange2", (0, 0.4, 0), (0, 0.7, 0), 0.9, 0.62, 28),
         cone("ring", (0, 2.7, 0), (0, 3.0, 0), 0.66, 0.66, 28),
         cone("top1", (0, 4.7, 0), (0, 5.0, 0), 0.72, 0.72, 28),
         cone("top2", (0, 5.0, 0), (0, 5.3, 0), 0.72, 0.5, 28)]
    return o

def grip():  # real size 4.2 x 1.9 x 1.9, horizontal cylinder (axis = X), centred
    o = [cone("body", (-1.85, 0, 0), (1.85, 0, 0), 0.8, 0.8, 36),
         cone("endL", (-2.1, 0, 0), (-1.85, 0, 0), 0.52, 0.8, 36),
         cone("endR", (1.85, 0, 0), (2.1, 0, 0), 0.8, 0.52, 36)]
    for i, x in enumerate((-1.35, -0.55, 0.55, 1.35)):
        o.append(cone("ridge%d" % i, (x - 0.09, 0, 0), (x + 0.09, 0, 0), 0.95, 0.95, 36))
    return o

def cap():  # real size 0.5 x 1.24 x 1.24, disc + bolt (axis = X, outer face at +X)
    return [cone("disc", (0, 0, 0), (0.34, 0, 0), 0.62, 0.62, 28),
            cone("bolt", (0.34, 0, 0), (0.5, 0, 0), 0.3, 0.14, 6)]

def housing():  # real size 4.6 x 3.4 x 2.7: bracket with two cheek plates and a through pin
    o = [box("base", (0, 0.6, 0), (1.9, 0.6, 1.35)),
         box("baseTop", (0, 1.25, 0), (1.5, 0.12, 1.0)),
         box("cheekL", (-1.35, 2.0, 0), (0.4, 1.4, 1.0)),
         box("cheekR", (1.35, 2.0, 0), (0.4, 1.4, 1.0)),
         cone("pin", (-2.1, 2.4, 0), (2.1, 2.4, 0), 0.4, 0.4, 24),
         cone("pinL", (-2.3, 2.4, 0), (-2.1, 2.4, 0), 0.55, 0.55, 24),
         cone("pinR", (2.1, 2.4, 0), (2.3, 2.4, 0), 0.55, 0.55, 24)]
    return o

BUILD = [("LvStem", stem), ("LvGrip", grip), ("LvCap", cap), ("LvHousing", housing)]
COLS = {"LvStem": (0.78, 0.74, 0.68), "LvGrip": (0.92, 0.2, 0.17), "LvCap": (1.0, 0.8, 0.28), "LvHousing": (0.55, 0.45, 0.4)}
SIZES = {"LvStem": (1.8, 5.6, 1.8), "LvGrip": (4.2, 1.9, 1.9), "LvCap": (0.5, 1.24, 1.24), "LvHousing": (4.6, 3.4, 2.7)}

def main():
    out = K.OUT
    K.clear()
    for nm, fn in BUILD:
        K.make(nm, fn, 1)
    bpy.ops.object.select_all(action="DESELECT")
    for nm, _ in BUILD:
        K.PARTS[nm].select_set(True)
    bpy.ops.export_scene.fbx(filepath=os.path.join(out, "FFLever.fbx"), use_selection=True, axis_forward="-Z", axis_up="Y",
                              apply_scale_options="FBX_SCALE_ALL", mesh_smooth_type="FACE")
    print("exported", [n for n, _ in BUILD])
    # preview: assemble a lever at true size (stem + grip + caps + housing), plus the parts alone
    def place(nm, c, rot=(0, 0, 0)):
        o = K.PARTS[nm]; s = SIZES[nm]
        o.scale = (s[0] / 2, s[2] / 2, s[1] / 2)
        o.location = rb(*c)
        o.rotation_euler = rot
        mat = bpy.data.materials.new(nm + "m"); mat.use_nodes = True
        b = mat.node_tree.nodes.get("Principled BSDF"); col = COLS[nm]
        if b:
            b.inputs["Base Color"].default_value = (col[0], col[1], col[2], 1); b.inputs["Roughness"].default_value = 0.45
        o.data.materials.clear(); o.data.materials.append(mat)
        return o
    place("LvHousing", (0, 1.7, 0))
    place("LvStem", (0, 2.4 + 2.8 - 0.0, 0))
    place("LvGrip", (0, 2.4 + 5.4, 0))
    # second copies for caps (duplicate the mesh object)
    for sx in (-1, 1):
        d = K.PARTS["LvCap"].copy(); d.data = K.PARTS["LvCap"].data.copy(); bpy.context.collection.objects.link(d)
        s = SIZES["LvCap"]
        d.scale = (s[0] / 2, s[2] / 2, s[1] / 2)
        d.location = rb(sx * 2.35, 2.4 + 5.4, 0)
        d.rotation_euler = (0, 0, 0 if sx == 1 else R(180))
        mat = bpy.data.materials.new("capm%d" % sx); mat.use_nodes = True
        b = mat.node_tree.nodes.get("Principled BSDF")
        if b:
            b.inputs["Base Color"].default_value = (1.0, 0.8, 0.28, 1); b.inputs["Roughness"].default_value = 0.4
        d.data.materials.clear(); d.data.materials.append(mat)
    K.PARTS["LvCap"].hide_render = True
    bpy.ops.mesh.primitive_plane_add(size=200, location=(0, 0, -0.01))
    fm = bpy.data.materials.new("floor"); fm.diffuse_color = (0.62, 0.55, 0.40, 1); bpy.context.active_object.data.materials.append(fm)
    bpy.ops.object.light_add(type="SUN", location=(5, -8, 12)); bpy.context.active_object.data.energy = 2.4
    bpy.context.active_object.rotation_euler = (R(50), 0, R(30))
    sc = bpy.context.scene
    sc.render.engine = "BLENDER_EEVEE"; sc.view_settings.view_transform = "Standard"
    sc.render.resolution_x, sc.render.resolution_y = 1000, 1000
    sc.world = bpy.data.worlds.new("w"); sc.world.use_nodes = True
    bg = sc.world.node_tree.nodes.get("Background")
    if bg:
        bg.inputs[0].default_value = (0.62, 0.78, 0.95, 1); bg.inputs[1].default_value = 0.6
    bpy.ops.object.camera_add(location=rb(9, 8.5, -14)); cam = bpy.context.active_object
    cam.data.lens = 40
    cam.rotation_euler = (rb(0, 4.2, 0) - cam.location).to_track_quat("-Z", "Y").to_euler()
    sc.camera = cam
    sc.render.filepath = os.path.join(out, "lever_preview.png")
    bpy.ops.render.render(write_still=True)

if __name__ == "__main__":
    main()
