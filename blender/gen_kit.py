"""Fang & Flint mesh kit generator.

Run:  blender --background --python blender/gen_kit.py -- <outdir>

Builds one chunky, rounded mesh per rig part (matching the part names in src/Models.lua) and exports each as
an FBX plus a preview render. Every mesh is modelled inside a unit box (x,z in [-1,1], y in [-1,1]); the game
stretches each MeshPart to the Size the old block part had, so the meshes are drop-in replacements.
Forward (the creature's face) is -Z, up is +Y (Roblox convention), converted on export.
"""
import bpy, bmesh, math, sys, os
from mathutils import Vector, Matrix

argv = sys.argv[sys.argv.index("--") + 1:] if "--" in sys.argv else []
OUT = argv[0] if argv else "/tmp/ff_kit"
os.makedirs(OUT, exist_ok=True)

# Blender is Z-up, front -Y. We build in Roblox axes (Y up, front -Z) then rotate on export-free by mapping
# Roblox (x, y, z) -> Blender (x, -z, y).  rb() converts a Roblox-space vector.
ROUND = 0.42  # how round the kit's boxes are (fraction of the shortest half-extent)

def rb(x, y, z):
    return Vector((x, -z, y))

def clear():
    bpy.ops.object.select_all(action="SELECT")
    bpy.ops.object.delete()
    for m in list(bpy.data.meshes):
        bpy.data.meshes.remove(m)

def smooth(obj, subsurf=1, bevel=0.0):
    """dense spheres are already round, so instead of subsurf (which melts cones into eggs) we round the
    hard edges of cones/joins with a small angle-limited bevel."""
    bpy.context.view_layer.objects.active = obj
    obj.select_set(True)
    md = obj.modifiers.new("bev", "BEVEL")
    md.width = 0.09
    md.segments = 3
    md.limit_method = "ANGLE"
    md.angle_limit = math.radians(35)
    try:
        bpy.ops.object.shade_smooth_by_angle(angle=math.radians(40))
    except Exception:
        bpy.ops.object.shade_smooth()

def ell(name, c, r, seg=24, rings=14):
    """ellipsoid centred at Roblox-space c with radii r (rx, ry, rz)."""
    bpy.ops.mesh.primitive_uv_sphere_add(segments=seg, ring_count=rings, radius=1, location=rb(*c))
    o = bpy.context.active_object
    o.name = name
    o.scale = (r[0], r[2], r[1])  # blender (x, y=roblox z, z=roblox y)
    bpy.ops.object.transform_apply(scale=True)
    return o

def box(name, c, r, rot=(0, 0, 0)):
    """box centred at Roblox-space c with half-extents r (rx, ry, rz); optional Roblox-axis euler rot (x, y, z)."""
    bpy.ops.mesh.primitive_cube_add(size=2, location=rb(*c))
    o = bpy.context.active_object
    o.name = name
    o.scale = (r[0], r[2], r[1])
    bpy.ops.object.transform_apply(scale=True)
    # soft "vinyl toy" pillow: a deep, many-segment bevel so no box in the kit keeps hard corners
    sm = min(r) * ROUND
    if sm > 0.01:
        bpy.context.view_layer.objects.active = o
        md = o.modifiers.new("soft", "BEVEL")
        md.width = sm
        md.segments = 6
        md.profile = 0.62
        md.limit_method = "NONE"
        md.affect = "EDGES"
        bpy.ops.object.modifier_apply(modifier=md.name)
    if any(rot):
        o.rotation_euler = (rot[0], rot[2], rot[1])
        bpy.ops.object.transform_apply(rotation=True)
    return o

def pyr(name, base, tip, r, sides=4):
    return cone(name, base, tip, r, 0.0, sides)

def cone(name, base, tip, r0, r1=0.0, seg=20):
    """tapered cylinder from Roblox-space base to tip."""
    b, t = rb(*base), rb(*tip)
    d = t - b
    bpy.ops.mesh.primitive_cone_add(vertices=seg, radius1=r0, radius2=r1, depth=d.length, location=(b + t) / 2)
    o = bpy.context.active_object
    o.name = name
    o.rotation_mode = "QUATERNION"
    o.rotation_quaternion = Vector((0, 0, 1)).rotation_difference(d.normalized())
    bpy.ops.object.transform_apply(rotation=True)
    return o

def join(name, objs, subsurf=1):
    bpy.ops.object.select_all(action="DESELECT")
    for o in objs:
        o.select_set(True)
    bpy.context.view_layer.objects.active = objs[0]
    bpy.ops.object.join()
    o = bpy.context.active_object
    o.name = name
    smooth(o, subsurf)
    return o

def fit_to_unit(obj):
    """Apply modifiers, centre on its bbox and scale so the bbox is exactly 2x2x2 (Blender x, y, z)."""
    bpy.context.view_layer.objects.active = obj
    for md in list(obj.modifiers):
        bpy.ops.object.modifier_apply(modifier=md.name)
    bb = [obj.matrix_world @ Vector(c) for c in obj.bound_box]
    mn = Vector((min(v.x for v in bb), min(v.y for v in bb), min(v.z for v in bb)))
    mx = Vector((max(v.x for v in bb), max(v.y for v in bb), max(v.z for v in bb)))
    ctr, size = (mn + mx) / 2, mx - mn
    obj.data.transform(Matrix.Translation(-ctr))
    obj.data.transform(Matrix.Diagonal((2 / max(size.x, 1e-6), 2 / max(size.y, 1e-6), 2 / max(size.z, 1e-6), 1)))
    obj.location = (0, 0, 0)
    return obj

def export(obj, name):
    bpy.ops.object.select_all(action="DESELECT")
    obj.select_set(True)
    bpy.context.view_layer.objects.active = obj
    bpy.ops.export_scene.fbx(
        filepath=os.path.join(OUT, name + ".fbx"), use_selection=True,
        axis_forward="-Z", axis_up="Y", apply_scale_options="FBX_SCALE_ALL", mesh_smooth_type="FACE",
    )

PARTS = {}

def make(name, builder, subsurf=1):
    objs = builder()
    o = join(name, objs, subsurf) if isinstance(objs, list) else objs
    fit_to_unit(o)
    PARTS[name] = o
    return o

# ------------------------------------------------------------------ beast parts (chunky toy-brick style)
def body():
    return [ell("a", (0, 0, 0), (1.0, 0.88, 1.4)), ell("belly", (0, -0.55, 0), (0.78, 0.5, 1.15)),
            ell("shL", (-0.95, 0.15, -0.7), (0.28, 0.55, 0.5)), ell("shR", (0.95, 0.15, -0.7), (0.28, 0.55, 0.5)),
            ell("hump", (0, 0.65, 0.1), (0.7, 0.35, 0.9))]

def neck():
    return [ell("a", (0, 0, 0), (0.62, 0.98, 0.62)), ell("collar", (0, -0.7, 0), (0.82, 0.3, 0.82))]

def head():
    return [ell("skull", (0, 0.1, 0.3), (0.92, 0.85, 0.85)), ell("snout", (0, -0.12, -0.65), (0.62, 0.45, 0.78)),
            ell("browL", (-0.5, 0.62, -0.15), (0.3, 0.16, 0.5)), ell("browR", (0.5, 0.62, -0.15), (0.3, 0.16, 0.5)),
            ell("nostL", (-0.28, 0.12, -1.38), (0.13, 0.11, 0.11)), ell("nostR", (0.28, 0.12, -1.38), (0.13, 0.11, 0.11)),
            pyr("hornL", (-0.55, 0.8, 0.3), (-0.8, 1.5, 0.75), 0.24, 14), pyr("hornR", (0.55, 0.8, 0.3), (0.8, 1.5, 0.75), 0.24, 14)]

def jaw():
    parts = [ell("a", (0, 0, 0), (0.78, 0.36, 1.0)), ell("chin", (0, -0.15, -0.75), (0.5, 0.26, 0.4))]
    for i, z in enumerate((-0.65, -0.15, 0.35)):
        parts.append(pyr("tL%d" % i, (-0.5, 0.2, z), (-0.5, 0.8, z), 0.12, 12))
        parts.append(pyr("tR%d" % i, (0.5, 0.2, z), (0.5, 0.8, z), 0.12, 12))
    return parts

def tail1():
    return [ell("a", (0, 0, 0), (0.78, 0.68, 1.0)), ell("b", (0, -0.12, 0.85), (0.56, 0.5, 0.75)),
            pyr("fin", (0, 0.55, 0), (0, 1.2, 0.5), 0.25, 14)]

def tail2():
    return [ell("a", (0, 0.1, -0.5), (0.6, 0.55, 0.7)), pyr("tip", (0, 0, 0.1), (0, -0.1, 1.2), 0.5, 16),
            pyr("fin", (0, 0.5, -0.3), (0, 1.0, 0.3), 0.2, 14)]

def leg():
    return [ell("thigh", (0, 0.5, 0.05), (0.58, 0.52, 0.62)), ell("shin", (0, -0.1, 0.0), (0.42, 0.55, 0.44)),
            ell("foot", (0, -0.75, -0.22), (0.52, 0.22, 0.78)),
            pyr("c1", (-0.28, -0.75, -0.95), (-0.28, -0.8, -1.45), 0.13, 12), pyr("c2", (0, -0.75, -0.95), (0, -0.8, -1.45), 0.13, 12),
            pyr("c3", (0.28, -0.75, -0.95), (0.28, -0.8, -1.45), 0.13, 12)]

def spike():
    return [pyr("a", (0, -0.9, 0), (0, 0.95, 0.1), 0.75, 16), ell("base", (0, -0.75, 0), (0.85, 0.3, 0.85))]

def wing():
    # angular bat wing: slab arm + two fanned panels, thin in Y, spans +X
    return [box("arm", (-0.8, 0.0, -0.25), (0.22, 0.09, 0.14)),
            box("p1", (0.3, 0.0, -0.1), (0.7, 0.04, 0.3), (0, math.radians(-12), 0)),
            box("p2", (0.55, 0.0, 0.35), (0.45, 0.04, 0.3), (0, math.radians(12), 0)),
            pyr("f1", (-0.1, 0.0, -0.3), (1.0, 0.0, -0.7), 0.09, 4), pyr("f2", (-0.1, 0.0, -0.3), (1.0, 0.0, 0.6), 0.09, 4)]

# ------------------------------------------------------------------ tribesman parts
def t_torso():
    return [ell("chest", (0, 0.25, 0), (0.98, 0.82, 0.6)), ell("belt", (0, -0.68, 0), (0.86, 0.26, 0.62)),
            ell("shL", (-0.95, 0.65, 0), (0.34, 0.3, 0.46)), ell("shR", (0.95, 0.65, 0), (0.34, 0.3, 0.46)),
            ell("plate", (0, 0.38, -0.52), (0.6, 0.45, 0.14))]

def t_head():
    return [ell("skull", (0, 0, 0), (0.86, 0.84, 0.84)), ell("nose", (0, -0.1, -0.86), (0.15, 0.2, 0.15)),
            ell("brow", (0, 0.3, -0.74), (0.66, 0.12, 0.16)), ell("earL", (-0.88, 0, 0), (0.1, 0.22, 0.17)),
            ell("earR", (0.88, 0, 0), (0.1, 0.22, 0.17))]

def t_hair():
    return [ell("cap", (0, -0.3, 0.05), (0.98, 0.72, 0.98)), pyr("s1", (0, 0.3, 0), (0, 1.2, -0.1), 0.35, 14),
            pyr("s2", (-0.45, 0.2, 0.1), (-0.8, 0.9, 0.15), 0.28, 14), pyr("s3", (0.45, 0.2, 0.1), (0.8, 0.9, 0.15), 0.28, 14),
            ell("tail", (0, -0.2, 0.9), (0.36, 0.52, 0.32))]

def t_arm():
    return [ell("upper", (0, 0.5, 0), (0.44, 0.55, 0.44)), ell("fore", (0, -0.35, 0), (0.38, 0.55, 0.38)),
            ell("wrist", (0, -0.35, 0), (0.48, 0.18, 0.48)), ell("hand", (0, -0.95, 0), (0.34, 0.26, 0.34))]

def t_leg():
    return [ell("a", (0, 0.2, 0), (0.44, 0.74, 0.44)), ell("boot", (0, -0.65, -0.12), (0.5, 0.34, 0.64)), ell("knee", (0, 0.0, -0.4), (0.32, 0.22, 0.16))]

def t_wrap():
    return [box("a", (0, 0.15, 0), (1.0, 0.55, 0.8)), box("flapF", (0, -0.55, -0.7), (0.4, 0.6, 0.1)), box("flapB", (0, -0.5, 0.7), (0.4, 0.55, 0.1))]

def t_tip():
    return [pyr("a", (0, -0.9, 0), (0, 0.95, 0), 0.5, 4), box("barb", (0, -0.4, 0), (0.7, 0.14, 0.2))]


def build_all():
    clear()
    for nm, fn, sub in (
        ("BeastBody", body, 2), ("BeastNeck", neck, 2), ("BeastHead", head, 2), ("BeastJaw", jaw, 2),
        ("BeastTail1", tail1, 2), ("BeastTail2", tail2, 2), ("BeastLeg", leg, 2), ("BeastSpike", spike, 1), ("BeastWing", wing, 1),
        ("TribeTorso", t_torso, 2), ("TribeHead", t_head, 2), ("TribeHair", t_hair, 2), ("TribeArm", t_arm, 2),
        ("TribeLeg", t_leg, 2), ("TribeWrap", t_wrap, 2), ("TribeTip", t_tip, 1),
    ):
        make(nm, fn, sub)
    for name, o in PARTS.items():
        export(o, name)
    # one combined file so a single Studio import yields every MeshPart (spaced out along X)
    bpy.ops.object.select_all(action="DESELECT")
    for i, (name, o) in enumerate(sorted(PARTS.items())):
        o.location = (i * 3.0, 0, 0)
        o.select_set(True)
    bpy.ops.export_scene.fbx(
        filepath=os.path.join(OUT, "FFKit.fbx"), use_selection=True,
        axis_forward="-Z", axis_up="Y", apply_scale_options="FBX_SCALE_ALL", mesh_smooth_type="FACE",
    )
    for o in PARTS.values():
        o.location = (0, 0, 0)
    print("exported", sorted(PARTS))

def preview():
    for o in PARTS.values():
        o.hide_render = True
        o.hide_viewport = True
    """Lay the exported parts out into a rough posed dino + tribesman and render them."""
    # assemble using the same transforms as Models.lua, scaled up for a readable shot
    def put(name, size, pos, rot=(0, 0, 0), color=(0.5, 0.7, 0.3, 1), mirror=False):
        src = PARTS[name]
        o = src.copy()
        o.data = src.data.copy()
        bpy.context.collection.objects.link(o)
        o.hide_render = False
        o.hide_viewport = False
        sx, sy, sz = size
        o.scale = ((-1 if mirror else 1) * sx / 2, sz / 2, sy / 2)  # blender axes: y<-roblox z, z<-roblox y
        o.location = rb(*pos)
        o.rotation_euler = rot
        mat = bpy.data.materials.new(name + "m")
        mat.diffuse_color = color
        mat.use_nodes = True
        bsdf = mat.node_tree.nodes.get("Principled BSDF")
        if bsdf:
            bsdf.inputs["Base Color"].default_value = color
            bsdf.inputs["Roughness"].default_value = 0.55
        o.data.materials.clear()
        o.data.materials.append(mat)
        return o

    g, a = (0.42, 0.62, 0.30, 1), (0.93, 0.82, 0.45, 1)
    # beast at x = -6
    ox = -4
    put("BeastBody", (2.4, 2.0, 3.4), (ox, 1.9, 0.2), color=g)
    put("BeastNeck", (1.1, 1.3, 1.1), (ox, 2.6, -1.3), color=g)
    put("BeastHead", (1.5, 1.3, 2.0), (ox, 3.1, -2.2), color=g)
    put("BeastJaw", (1.2, 0.45, 1.5), (ox, 2.45, -2.35), color=a)
    put("BeastTail1", (1.2, 1.0, 2.4), (ox, 1.9, 2.6), color=g)
    put("BeastTail2", (0.7, 0.65, 2.0), (ox, 1.7, 4.4), color=g)
    for x, z in ((-0.75, -0.7), (0.75, -0.7), (-0.8, 1.1), (0.8, 1.1)):
        put("BeastLeg", (0.9, 1.7, 1.4), (ox + x, 0.85, z), color=g)
    for z, h in ((-0.9, 0.7), (0.2, 0.7), (1.3, 0.7), (2.6, 0.45)):
        put("BeastSpike", (0.5, h, 0.8), (ox, 2.8 + h / 2, z), color=a)
    # eyes
    for sx in (-0.45, 0.45):
        bpy.ops.mesh.primitive_uv_sphere_add(radius=0.15, location=rb(ox + sx, 3.4, -3.05))
        e = bpy.context.active_object
        bpy.ops.object.shade_smooth()
        m = bpy.data.materials.new("eye")
        m.diffuse_color = (1, 1, 0.9, 1)
        e.data.materials.append(m)
    # tribesman at x = 4
    ox, skin, cloth = 5, (0.80, 0.55, 0.38, 1), (0.74, 0.40, 0.20, 1)
    put("TribeLeg", (0.7, 1.5, 0.9), (ox - 0.35, 0.72, 0), color=skin)
    put("TribeLeg", (0.7, 1.5, 0.9), (ox + 0.35, 0.72, 0), color=skin)
    put("TribeWrap", (1.5, 0.8, 1.0), (ox, 1.65, 0), color=cloth)
    put("TribeTorso", (1.7, 1.7, 0.95), (ox, 2.55, 0), color=skin)
    put("TribeArm", (0.6, 1.6, 0.6), (ox - 1.05, 2.4, 0), color=skin)
    put("TribeArm", (0.6, 1.6, 0.6), (ox + 1.05, 2.4, -0.2), rot=(math.radians(-25), 0, 0), color=skin)
    put("TribeHead", (1.1, 1.1, 1.1), (ox, 3.85, 0), color=skin)
    put("TribeHair", (1.25, 0.95, 1.3), (ox, 4.2, 0.1), color=(0.16, 0.11, 0.09, 1))
    bpy.ops.mesh.primitive_cylinder_add(radius=0.09, depth=4.0, location=rb(ox + 1.25, 2.9, -0.9))
    sh = bpy.context.active_object
    ms = bpy.data.materials.new("shaft"); ms.diffuse_color = (0.43, 0.31, 0.2, 1); sh.data.materials.append(ms)
    put("TribeTip", (0.5, 0.8, 0.4), (ox + 1.25, 5.05, -0.9), color=(0.4, 0.4, 0.46, 1))
    # floor + light + camera
    bpy.ops.mesh.primitive_plane_add(size=60, location=(0, 0, 0))
    fm = bpy.data.materials.new("floor"); fm.diffuse_color = (0.62, 0.55, 0.40, 1); bpy.context.active_object.data.materials.append(fm)
    bpy.ops.object.light_add(type="SUN", location=(5, -8, 12)); bpy.context.active_object.data.energy = 2.2
    bpy.context.active_object.rotation_euler = (math.radians(50), 0, math.radians(30))
    bpy.ops.object.camera_add(location=rb(0.5, 7.0, -24)); cam = bpy.context.active_object
    cam.rotation_euler = (math.radians(78), 0, math.radians(180))
    cam.data.lens = 38
    bpy.context.scene.camera = cam
    sc = bpy.context.scene
    sc.render.engine = "BLENDER_EEVEE"
    sc.view_settings.view_transform = "Standard"
    sc.view_settings.look = "None"
    sc.render.resolution_x, sc.render.resolution_y = 1500, 800
    sc.world = bpy.data.worlds.new("w"); sc.world.use_nodes = True
    bg = sc.world.node_tree.nodes.get("Background")
    if bg:
        bg.inputs[0].default_value = (0.62, 0.78, 0.95, 1)
        bg.inputs[1].default_value = 0.6
    sc.render.filepath = os.path.join(OUT, "preview.png")
    bpy.ops.render.render(write_still=True)

if __name__ == "__main__":
    build_all()
    preview()
