"""Species + gear meshes (second upload). Run:
blender --background --python blender/gen_species.py -- <outdir>
Builds archetype variants of Body/Head/Tail2/Leg for Rex, Horn, Armor, Fly, Titan beasts and tribesman gear, exports
FFSpecies.fbx (all parts in one file, spaced along X) and species_preview.png. Same unit-box convention as gen_kit.py."""
import sys, os, math
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import bpy
from mathutils import Vector
import gen_kit as K
from gen_kit import box, pyr, cone, ell, rb

R = math.radians

# ---------------------------------------------------------------- Rex (theropod): hunched, long toothy snout
def rex_body():
    return [ell("a", (0, 0, 0), (0.8, 0.75, 1.3)), ell("chest", (0, 0.25, -0.85), (0.75, 0.8, 0.55)),
            ell("hips", (0, 0.05, 0.9), (0.85, 0.8, 0.6)), ell("belly", (0, -0.75, 0), (0.6, 0.2, 1.1)),
            ell("armL", (-0.82, -0.25, -1.1), (0.12, 0.4, 0.14)), ell("armR", (0.82, -0.25, -1.1), (0.12, 0.4, 0.14))]

def rex_head():
    p = [ell("skull", (0, 0.15, 0.5), (0.8, 0.7, 0.7)), ell("snout", (0, -0.05, -0.65), (0.6, 0.42, 0.9)),
         ell("browL", (-0.45, 0.7, 0.1), (0.28, 0.14, 0.4)), ell("browR", (0.45, 0.7, 0.1), (0.28, 0.14, 0.4)),
         pyr("crest", (0, 0.75, 0.6), (0, 1.5, 1.2), 0.26)]
    for i, z in enumerate((-0.4, -0.85, -1.3)):
        p.append(pyr("tL%d" % i, (-0.5, -0.4, z), (-0.5, -0.85, z), 0.1, 6))
        p.append(pyr("tR%d" % i, (0.5, -0.4, z), (0.5, -0.85, z), 0.1, 6))
    return p

def rex_tail2():
    return [ell("a", (0, 0, -0.75), (0.55, 0.5, 0.5)), ell("b", (0, 0, -0.05), (0.4, 0.38, 0.5)), pyr("tip", (0, 0, 0.5), (0, 0.05, 1.5), 0.35)]

def rex_leg():
    p = [ell("thigh", (0, 0.6, 0.1), (0.5, 0.55, 0.55)), cone("shin", (0, 0.4, 0.15), (0, -0.55, 0.6), 0.3, 0.22, 6),
         ell("foot", (0, -0.85, 0.05), (0.4, 0.15, 0.7))]
    for i, x in enumerate((-0.25, 0, 0.25)):
        p.append(pyr("c%d" % i, (x, -0.85, -0.6), (x, -0.9, -1.1), 0.12, 6))
    return p

# ---------------------------------------------------------------- Horn (ceratopsian): frill + brow horns + beak
def horn_body():
    return [ell("a", (0, 0, 0), (1.05, 0.9, 1.3)), ell("hump", (0, 0.4, -0.7), (1.0, 0.7, 0.6)),
            ell("belly", (0, -0.85, 0), (0.8, 0.2, 1.1)),
            pyr("p1", (-0.5, 0.9, 0.3), (-0.5, 1.45, 0.4), 0.3), pyr("p2", (0.5, 0.9, 0.3), (0.5, 1.45, 0.4), 0.3),
            pyr("p3", (0, 0.95, 0.9), (0, 1.5, 1.0), 0.3)]

def horn_head():
    p = [ell("skull", (0, 0, 0.3), (0.85, 0.75, 0.6)), ell("snout", (0, -0.25, -0.6), (0.45, 0.35, 0.55)),
         pyr("beak", (0, -0.25, -1.1), (0, -0.3, -1.55), 0.3), pyr("nose", (0, 0.1, -1.0), (0, 0.75, -1.3), 0.2),
         cone("hornL", (-0.45, 0.3, -0.1), (-0.6, 0.5, -1.35), 0.17, 0.0, 6), cone("hornR", (0.45, 0.3, -0.1), (0.6, 0.5, -1.35), 0.17, 0.0, 6),
         box("frill", (0, 0.65, 0.95), (1.05, 0.95, 0.12), (R(-25), 0, 0))]
    for i in range(-2, 3):
        p.append(pyr("fs%d" % i, (i * 0.45, 1.4, 1.2), (i * 0.5, 1.9, 1.3), 0.14, 4))
    return p

def horn_tail2():
    return [ell("a", (0, 0, -0.5), (0.6, 0.55, 0.55)), ell("b", (0, -0.02, 0.2), (0.45, 0.42, 0.45)), pyr("tip", (0, 0, 0.6), (0, 0, 1.3), 0.3)]

def horn_leg():
    p = [ell("a", (0, 0.15, 0), (0.6, 0.85, 0.6)), ell("foot", (0, -0.85, -0.15), (0.68, 0.15, 0.75))]
    for i, x in enumerate((-0.35, 0, 0.35)):
        p.append(box("toe%d" % i, (x, -0.85, -0.85), (0.14, 0.12, 0.14)))
    return p

# ---------------------------------------------------------------- Armor (ankylosaur / shelled crawlers)
def armor_body():
    p = [ell("base", (0, -0.2, 0), (1.05, 0.6, 1.4)), ell("s1", (0, 0.35, 0), (0.9, 0.35, 1.2)), ell("s2", (0, 0.75, 0), (0.62, 0.25, 0.9))]
    for i, z in enumerate((-0.9, -0.3, 0.3, 0.9)):
        p.append(pyr("sL%d" % i, (-0.95, 0.15, z), (-1.5, 0.3, z), 0.22, 4))
        p.append(pyr("sR%d" % i, (0.95, 0.15, z), (1.5, 0.3, z), 0.22, 4))
    return p

def armor_head():
    return [ell("skull", (0, 0, 0.2), (0.8, 0.6, 0.7)), ell("beak", (0, -0.2, -0.65), (0.5, 0.3, 0.5)),
            ell("brow", (0, 0.55, -0.1), (0.85, 0.12, 0.35)),
            pyr("cL", (-0.75, 0.0, 0.3), (-1.25, 0.1, 0.5), 0.2, 4), pyr("cR", (0.75, 0.0, 0.3), (1.25, 0.1, 0.5), 0.2, 4)]

def armor_tail2():
    return [ell("shaft", (0, 0, -0.7), (0.3, 0.3, 0.8)), ell("club", (0, 0, 0.7), (0.85, 0.8, 0.55)),
            pyr("kL", (-0.8, 0, 0.7), (-1.3, 0, 0.7), 0.25, 4), pyr("kR", (0.8, 0, 0.7), (1.3, 0, 0.7), 0.25, 4)]

def armor_leg():
    return [ell("a", (0, 0.2, 0), (0.7, 0.65, 0.7)), ell("foot", (0, -0.7, -0.15), (0.75, 0.2, 0.8))]

# ---------------------------------------------------------------- Fly (gliders / pterosaurs)
def fly_body():
    return [ell("a", (0, 0, 0), (0.7, 0.7, 1.3)), ell("chest", (0, 0.1, -0.8), (0.65, 0.7, 0.5)), ell("belly", (0, -0.65, 0), (0.5, 0.18, 1.0))]

def fly_head():
    return [ell("skull", (0, 0.1, 0.5), (0.7, 0.65, 0.6)), cone("beak", (0, -0.05, -0.1), (0, -0.12, -1.6), 0.45, 0.05, 4),
            pyr("crest", (0, 0.7, 0.6), (0, 1.35, 1.7), 0.25), ell("browL", (-0.4, 0.62, 0.0), (0.25, 0.1, 0.35)), ell("browR", (0.4, 0.62, 0.0), (0.25, 0.1, 0.35))]

def fly_tail2():
    return [pyr("a", (0, 0, -0.9), (0, 0, 0.9), 0.35), box("fin", (0, 0, 1.0), (0.85, 0.05, 0.4), (0, R(45), 0))]

def fly_wing():
    p = [box("arm", (-0.75, 0, 0), (0.25, 0.08, 0.15)), box("p1", (0.2, 0, 0), (0.85, 0.04, 0.5))]
    for i, z in enumerate((-0.8, 0.0, 0.8)):
        p.append(pyr("f%d" % i, (-0.3, 0, 0), (1.0, 0, z), 0.09, 4))
    p.append(box("p2", (0.75, 0, -0.45), (0.3, 0.04, 0.3)))
    p.append(ell("p3", (0.75, 0, 0.45), (0.3, 0.04, 0.3)))
    return p

# ---------------------------------------------------------------- Titan (heavy primals)
def titan_body():
    p = [ell("a", (0, 0, 0), (1.0, 0.9, 1.4)), ell("shL", (-0.7, 0.6, -0.7), (0.45, 0.5, 0.5)), ell("shR", (0.7, 0.6, -0.7), (0.45, 0.5, 0.5)),
         ell("belly", (0, -0.85, 0), (0.75, 0.2, 1.2))]
    for z in (-0.7, 0.0, 0.7):
        p.append(pyr("cL%f" % z, (-0.5, 0.8, z), (-0.8, 1.75, z), 0.28, 4))
        p.append(pyr("cR%f" % z, (0.5, 0.8, z), (0.8, 1.75, z), 0.28, 4))
    return p

def titan_head():
    return [ell("skull", (0, 0.1, 0.3), (0.95, 0.85, 0.7)), ell("snout", (0, -0.2, -0.7), (0.7, 0.5, 0.7)),
            ell("brow", (0, 0.75, -0.1), (0.9, 0.2, 0.5)),
            cone("tuskL", (-0.55, -0.5, -1.0), (-0.75, 0.5, -1.55), 0.18, 0.0, 5), cone("tuskR", (0.55, -0.5, -1.0), (0.75, 0.5, -1.55), 0.18, 0.0, 5),
            cone("hornL", (-0.6, 0.6, 0.5), (-1.05, 1.5, 0.9), 0.22, 0.0, 5), cone("hornR", (0.6, 0.6, 0.5), (1.05, 1.5, 0.9), 0.22, 0.0, 5)]

def titan_tail2():
    return [ell("a", (0, 0, -0.5), (0.65, 0.6, 0.6)), ell("b", (0, 0, 0.3), (0.5, 0.45, 0.5)), pyr("tip", (0, 0, 0.7), (0, 0, 1.4), 0.35),
            pyr("s1", (0, 0.55, -0.4), (0, 1.1, -0.2), 0.22, 4), pyr("s2", (0, 0.45, 0.3), (0, 1.0, 0.5), 0.2, 4)]

def titan_leg():
    p = [ell("a", (0, 0.15, 0), (0.75, 0.85, 0.75)), ell("foot", (0, -0.85, -0.1), (0.85, 0.15, 0.85))]
    for i, x in enumerate((-0.45, 0, 0.45)):
        p.append(box("toe%d" % i, (x, -0.85, -0.85), (0.2, 0.15, 0.25)))
    return p

# ---------------------------------------------------------------- tribesman gear
def t_cape():
    return [ell("top", (0, 0.75, 0), (0.7, 0.25, 0.1)), ell("mid", (0, 0.15, 0.04), (0.85, 0.4, 0.1)), ell("low", (0, -0.5, 0.08), (1.0, 0.35, 0.1)),
            pyr("h1", (-0.7, -0.85, 0.08), (-0.7, -1.25, 0.08), 0.28, 4), pyr("h2", (0, -0.85, 0.08), (0, -1.25, 0.08), 0.28, 4), pyr("h3", (0.7, -0.85, 0.08), (0.7, -1.25, 0.08), 0.28, 4)]

def t_headdress():
    p = [ell("band", (0, -0.7, 0), (1.0, 0.18, 1.0))]
    for i in range(-3, 4):
        p.append(pyr("f%d" % i, (i * 0.3, -0.6, 0.4), (i * 0.55, 1.0, 0.7), 0.13, 4))
    return p

def t_hood():
    return [ell("a", (0, 0.1, 0.15), (0.95, 0.85, 0.9)), ell("lip", (0, 0.65, -0.75), (0.9, 0.16, 0.25)), pyr("pt", (0, 0.2, 0.9), (0, -0.2, 1.6), 0.3)]

def t_drum():
    return [cone("d", (0, 0, -0.45), (0, 0, 0.45), 0.9, 0.9, 8), ell("rimF", (0, 0, -0.5), (0.95, 0.95, 0.06)), ell("strap", (0, 0.9, 0.2), (0.12, 0.45, 0.12))]

def t_orb():
    return [ell("orb", (0, 0.35, 0), (0.38, 0.38, 0.38), 20, 12),
            cone("pL", (-0.3, -0.2, 0), (-0.38, 0.65, 0), 0.1, 0.0, 5), cone("pR", (0.3, -0.2, 0), (0.38, 0.65, 0), 0.1, 0.0, 5),
            ell("base", (0, -0.7, 0), (0.2, 0.3, 0.2))]

def t_axe():
    return [ell("sock", (0, -0.3, 0), (0.16, 0.6, 0.16)), ell("head", (0.4, 0.4, 0), (0.6, 0.45, 0.12)), pyr("blade", (0.9, 0.4, 0), (1.35, 0.4, 0), 0.4, 4)]

def t_tuskhelm():
    return [ell("cap", (0, 0.2, 0), (1.0, 0.6, 1.0)), cone("tL", (-0.9, 0.0, -0.4), (-1.2, 1.0, -0.8), 0.24, 0.0, 5), cone("tR", (0.9, 0.0, -0.4), (1.2, 1.0, -0.8), 0.24, 0.0, 5),
            ell("brow", (0, -0.2, -0.95), (0.9, 0.15, 0.1))]

EXPORT = [
    ("RexBody", rex_body), ("RexHead", rex_head), ("RexTail2", rex_tail2), ("RexLeg", rex_leg),
    ("HornBody", horn_body), ("HornHead", horn_head), ("HornTail2", horn_tail2), ("HornLeg", horn_leg),
    ("ArmorBody", armor_body), ("ArmorHead", armor_head), ("ArmorTail2", armor_tail2), ("ArmorLeg", armor_leg),
    ("FlyBody", fly_body), ("FlyHead", fly_head), ("FlyTail2", fly_tail2), ("FlyWing", fly_wing),
    ("TitanBody", titan_body), ("TitanHead", titan_head), ("TitanTail2", titan_tail2), ("TitanLeg", titan_leg),
    ("TribeCape", t_cape), ("TribeHeaddress", t_headdress), ("TribeHood", t_hood), ("TribeDrum", t_drum),
    ("TribeOrb", t_orb), ("TribeAxe", t_axe), ("TribeTuskHelm", t_tuskhelm),
]
SHARED = [("BeastNeck", K.neck), ("BeastJaw", K.jaw), ("BeastTail1", K.tail1), ("BeastSpike", K.spike), ("TribeTorso", K.t_torso),
          ("TribeHead", K.t_head), ("TribeHair", K.t_hair), ("TribeArm", K.t_arm), ("TribeLeg", K.t_leg), ("TribeWrap", K.t_wrap), ("TribeTip", K.t_tip)]

def put(name, size, pos, rot=(0, 0, 0), color=(0.5, 0.7, 0.3, 1), flipy=False):
    src = K.PARTS[name]
    o = src.copy(); o.data = src.data.copy()
    bpy.context.collection.objects.link(o)
    o.hide_render = False; o.hide_viewport = False
    o.scale = (size[0] / 2, size[2] / 2, size[1] / 2)
    o.location = rb(*pos)
    o.rotation_euler = (rot[0], rot[2] + (math.pi if flipy else 0), rot[1]) if False else rot
    mat = bpy.data.materials.new(name + "m"); mat.use_nodes = True
    b = mat.node_tree.nodes.get("Principled BSDF")
    if b:
        b.inputs["Base Color"].default_value = color; b.inputs["Roughness"].default_value = 0.55
    o.data.materials.clear(); o.data.materials.append(mat)
    return o

def beast(sp, ox, color, accent, s=1.0, fly=False):
    g = lambda x, y, z: (ox + x * s, y * s + (4 if fly else 0), z * s)
    put(sp + "Body", (2.4 * s, 2.0 * s, 3.4 * s), g(0, 1.9, 0.2), color=color)
    put("BeastNeck", (1.1 * s, 1.3 * s, 1.1 * s), g(0, 2.6, -1.3), color=color)
    put(sp + "Head", (1.5 * s, 1.3 * s, 2.0 * s), g(0, 3.1, -2.2), color=color)
    put("BeastJaw", (1.2 * s, 0.45 * s, 1.5 * s), g(0, 2.45, -2.35), color=accent)
    put("BeastTail1", (1.2 * s, 1.0 * s, 2.4 * s), g(0, 1.9, 2.6), color=color)
    put(sp + "Tail2", (0.7 * s, 0.65 * s, 2.0 * s), g(0, 1.7, 4.4), color=color)
    if not fly:
        for x, z in ((-0.75, -0.7), (0.75, -0.7), (-0.8, 1.1), (0.8, 1.1)):
            put(sp + "Leg", (0.9 * s, 1.7 * s, 1.4 * s), g(x, 0.85, z), color=color)
    else:
        put("FlyWing", (3.4 * s, 0.45 * s, 1.8 * s), g(2.6, 2.3, 0.2), color=accent)
        w = put("FlyWing", (3.4 * s, 0.45 * s, 1.8 * s), g(-2.6, 2.3, 0.2), color=accent)
        w.rotation_euler = (0, 0, math.pi)  # blender Z-rot == Roblox yaw 180
    for z, h in ((-0.9, 0.7), (0.2, 0.7), (1.3, 0.7), (2.6, 0.45)):
        put("BeastSpike", (0.5 * s, h * s, 0.8 * s), g(0, 2.8 + h / 2, z), color=accent)
    for sx in (-0.45, 0.45):
        bpy.ops.mesh.primitive_uv_sphere_add(radius=0.14 * s, location=rb(*g(sx, 3.4, -3.05)))
        bpy.ops.object.shade_smooth()

def tribesman(ox, skin, cloth, hair=(0.16, 0.11, 0.09, 1), cape=False, headdress=False, hood=False, drum=False, orb=False, axe=False, tusk=False):
    put("TribeLeg", (0.7, 1.5, 0.9), (ox - 0.35, 0.72, 0), color=skin); put("TribeLeg", (0.7, 1.5, 0.9), (ox + 0.35, 0.72, 0), color=skin)
    put("TribeWrap", (1.5, 0.8, 1.0), (ox, 1.65, 0), color=cloth); put("TribeTorso", (1.7, 1.7, 0.95), (ox, 2.55, 0), color=skin)
    put("TribeArm", (0.6, 1.6, 0.6), (ox - 1.05, 2.4, 0), color=skin); put("TribeArm", (0.6, 1.6, 0.6), (ox + 1.05, 2.4, -0.2), rot=(R(-25), 0, 0), color=skin)
    put("TribeHead", (1.1, 1.1, 1.1), (ox, 3.85, 0), color=skin)
    if hood:
        put("TribeHood", (1.3, 1.25, 1.4), (ox, 3.95, 0.25), color=cloth)
    elif tusk:
        put("TribeTuskHelm", (1.3, 1.0, 1.3), (ox, 4.25, 0.05), color=(0.38, 0.28, 0.2, 1))
    elif headdress:
        put("TribeHeaddress", (1.7, 1.4, 1.2), (ox, 4.45, 0.25), color=(0.95, 0.35, 0.2, 1))
        put("TribeHair", (1.25, 0.95, 1.3), (ox, 4.2, 0.1), color=hair)
    else:
        put("TribeHair", (1.25, 0.95, 1.3), (ox, 4.2, 0.1), color=hair)
    if cape:
        put("TribeCape", (1.9, 2.6, 0.3), (ox, 2.35, 0.7), color=cloth)
    if drum:
        put("TribeDrum", (1.5, 1.5, 0.9), (ox, 1.9, -0.9), color=(0.75, 0.5, 0.3, 1))
    bpy.ops.mesh.primitive_cylinder_add(radius=0.09, depth=4.0, location=rb(ox + 1.25, 2.9, -0.9))
    sh = bpy.context.active_object
    if orb:
        put("TribeOrb", (0.9, 1.5, 0.9), (ox + 1.25, 5.0, -0.9), color=(0.45, 0.85, 1.0, 1))
    elif axe:
        put("TribeAxe", (1.6, 1.1, 0.3), (ox + 1.7, 4.4, -0.9), color=(0.4, 0.4, 0.46, 1))
    else:
        put("TribeTip", (0.55, 0.9, 0.4), (ox + 1.25, 4.65, -0.9), color=(0.4, 0.4, 0.46, 1))

def main():
    out = K.OUT
    K.clear()
    for nm, fn in SHARED:
        K.make(nm, fn, 1)
    for nm, fn in EXPORT:
        K.make(nm, fn, 1)
    # combined export of only the new parts, spaced along X
    bpy.ops.object.select_all(action="DESELECT")
    for i, (nm, _) in enumerate(EXPORT):
        o = K.PARTS[nm]; o.location = (i * 3.0, 0, 0); o.select_set(True)
    bpy.ops.export_scene.fbx(filepath=os.path.join(out, "FFSpecies.fbx"), use_selection=True, axis_forward="-Z", axis_up="Y",
                              apply_scale_options="FBX_SCALE_ALL", mesh_smooth_type="FACE")
    for o in K.PARTS.values():
        o.location = (0, 0, 0); o.hide_render = True; o.hide_viewport = True
    print("exported", [n for n, _ in EXPORT])
    # preview: beasts along one row, tribesmen along another
    cols = {"Rex": ((0.72, 0.30, 0.22, 1), (0.95, 0.8, 0.4, 1)), "Horn": ((0.35, 0.55, 0.75, 1), (0.9, 0.55, 0.3, 1)),
            "Armor": ((0.5, 0.42, 0.34, 1), (0.8, 0.5, 0.2, 1)), "Fly": ((0.35, 0.65, 0.9, 1), (0.95, 0.95, 1.0, 1)),
            "Titan": ((0.3, 0.3, 0.45, 1), (0.4, 0.9, 1.0, 1))}
    before = set(bpy.data.objects)
    for i, sp in enumerate(("Rex", "Horn", "Armor", "Fly", "Titan")):
        beast(sp, -18 + i * 9, cols[sp][0], cols[sp][1], 0.9, fly=(sp == "Fly"))
    beast_objs = set(bpy.data.objects) - before
    for o in beast_objs:
        o.location += rb(0, 0, 8) - rb(0, 0, 0)
    sk, cl = (0.8, 0.55, 0.38, 1), (0.74, 0.40, 0.20, 1)
    before = set(bpy.data.objects)
    tribesman(-14, sk, cl, drum=True)
    tribesman(-7, sk, (0.35, 0.45, 0.35, 1), hood=True)
    tribesman(0, sk, (0.2, 0.25, 0.45, 1), hood=True, cape=True, orb=True)
    tribesman(7, sk, (0.8, 0.3, 0.15, 1), headdress=True, cape=True)
    tribesman(14, sk, (0.4, 0.3, 0.2, 1), tusk=True, axe=True)
    tribe_objs = set(bpy.data.objects) - before
    for o in tribe_objs:
        o.location += rb(0, 0, -6)
    for o in bpy.context.scene.objects:
        if o.type == "MESH" and not o.hide_render and o.location.y < 0 and False:
            pass
    bpy.ops.mesh.primitive_plane_add(size=120, location=(0, 0, 0))
    fm = bpy.data.materials.new("floor"); fm.diffuse_color = (0.62, 0.55, 0.40, 1); bpy.context.active_object.data.materials.append(fm)
    bpy.ops.object.light_add(type="SUN", location=(5, -8, 12)); bpy.context.active_object.data.energy = 1.6
    bpy.context.active_object.rotation_euler = (R(50), 0, R(30))
    bpy.ops.object.camera_add(location=rb(0, 9, -32)); cam = bpy.context.active_object
    cam.data.lens = 34
    sc = bpy.context.scene; sc.camera = cam
    sc.render.engine = "BLENDER_EEVEE"; sc.view_settings.view_transform = "Standard"
    sc.render.resolution_x, sc.render.resolution_y = 1700, 900
    sc.world = bpy.data.worlds.new("w"); sc.world.use_nodes = True
    bg = sc.world.node_tree.nodes.get("Background")
    if bg:
        bg.inputs[0].default_value = (0.62, 0.78, 0.95, 1); bg.inputs[1].default_value = 0.6
    def shot(name, cam_pos, target, hide):
        for o in beast_objs | tribe_objs:
            o.hide_render = o in hide
        cam.location = rb(*cam_pos)
        cam.rotation_euler = (rb(*target) - cam.location).to_track_quat("-Z", "Y").to_euler()
        sc.render.filepath = os.path.join(out, name)
        bpy.ops.render.render(write_still=True)
    shot("species_beasts.png", (0, 12, -46), (0, 3.2, 8), tribe_objs)
    shot("species_tribe.png", (0, 6, -20), (0, 3, -6), beast_objs)

main()
