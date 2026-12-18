"""Fang & Flint menu icons: glossy, chunky, black-outlined 2D renders with a transparent background.

Run:  blender --background --python blender/gen_icons.py -- <outdir> [name ...]
Writes <outdir>/<name>.png (512x512 RGBA) for every icon (or just the names given).
Style target: the reference game's left menu - saturated colours, bevelled toy shapes, thick dark outline, a
bright specular highlight. Each icon is built from a few primitives in Blender space (Z up, camera looks +Y).
"""
import bpy, bmesh, math, sys, os
from mathutils import Vector

argv = sys.argv[sys.argv.index("--") + 1:] if "--" in sys.argv else []
OUT = argv[0] if argv else "/tmp/ff_icons"
ONLY = set(argv[1:])
os.makedirs(OUT, exist_ok=True)

def hexc(h):
    h = h.lstrip("#")
    return tuple(int(h[i:i + 2], 16) / 255 for i in (0, 2, 4))

def srgb2lin(c):
    return c ** 2.2

def mat(color, rough=0.28, emit=0.0, metal=0.0):
    m = bpy.data.materials.new("m")
    m.use_nodes = True
    b = m.node_tree.nodes["Principled BSDF"]
    r, g, bl = [srgb2lin(x) for x in hexc(color)]
    b.inputs["Base Color"].default_value = (r, g, bl, 1)
    b.inputs["Roughness"].default_value = rough
    b.inputs["Metallic"].default_value = metal
    if emit > 0:
        b.inputs["Emission Color"].default_value = (r, g, bl, 1)
        b.inputs["Emission Strength"].default_value = emit
    return m

def finish(o, color, bevel=0.0, rough=0.28, emit=0.0, metal=0.0, smooth=True):
    o.data.materials.append(mat(color, rough, emit, metal))
    bpy.context.view_layer.objects.active = o
    o.select_set(True)
    if bevel > 0:
        md = o.modifiers.new("bev", "BEVEL")
        md.width = bevel
        md.segments = 4
        md.limit_method = "ANGLE"
        md.angle_limit = math.radians(30)
    if smooth:
        try:
            bpy.ops.object.shade_smooth_by_angle(angle=math.radians(50))
        except Exception:
            bpy.ops.object.shade_smooth()
    return o

def sphere(c, r, color, **kw):
    bpy.ops.mesh.primitive_uv_sphere_add(segments=48, ring_count=24, radius=1, location=c)
    o = bpy.context.active_object
    o.scale = r if isinstance(r, (tuple, list)) else (r, r, r)
    bpy.ops.object.transform_apply(scale=True)
    return finish(o, color, **kw)

def cube(c, s, color, rot=(0, 0, 0), **kw):
    bpy.ops.mesh.primitive_cube_add(size=2, location=c)
    o = bpy.context.active_object
    o.scale = s
    o.rotation_euler = tuple(math.radians(a) for a in rot)
    bpy.ops.object.transform_apply(scale=True, rotation=True)
    kw.setdefault("bevel", 0.06)
    return finish(o, color, **kw)

def cyl(c, r, h, color, rot=(0, 0, 0), verts=48, r2=None, **kw):
    if r2 is None:
        bpy.ops.mesh.primitive_cylinder_add(vertices=verts, radius=r, depth=h, location=c)
    else:
        bpy.ops.mesh.primitive_cone_add(vertices=verts, radius1=r, radius2=r2, depth=h, location=c)
    o = bpy.context.active_object
    o.rotation_euler = tuple(math.radians(a) for a in rot)
    bpy.ops.object.transform_apply(rotation=True)
    kw.setdefault("bevel", 0.03)
    return finish(o, color, **kw)

def torus(c, R, r, color, rot=(0, 0, 0), **kw):
    bpy.ops.mesh.primitive_torus_add(major_radius=R, minor_radius=r, major_segments=48, minor_segments=20, location=c)
    o = bpy.context.active_object
    o.rotation_euler = tuple(math.radians(a) for a in rot)
    bpy.ops.object.transform_apply(rotation=True)
    return finish(o, color, **kw)

def poly(points, depth, color, c=(0, 0, 0), rot=(0, 0, 0), **kw):
    """extruded 2D outline (x, z points in the front plane), thickness along Y, centred."""
    bm = bmesh.new()
    vs = [bm.verts.new((x, -depth / 2, z)) for x, z in points]
    f = bm.faces.new(vs)
    r = bmesh.ops.extrude_face_region(bm, geom=[f])
    vv = [e for e in r["geom"] if isinstance(e, bmesh.types.BMVert)]
    bmesh.ops.translate(bm, vec=(0, depth, 0), verts=vv)
    bmesh.ops.recalc_face_normals(bm, faces=bm.faces)
    me = bpy.data.meshes.new("p")
    bm.to_mesh(me)
    bm.free()
    o = bpy.data.objects.new("p", me)
    bpy.context.collection.objects.link(o)
    o.location = c
    o.rotation_euler = tuple(math.radians(a) for a in rot)
    bpy.context.view_layer.objects.active = o
    o.select_set(True)
    bpy.ops.object.transform_apply(location=False, rotation=True)
    kw.setdefault("bevel", 0.05)
    return finish(o, color, **kw)

def star_pts(R, r, n=5, rot=90):
    pts = []
    for i in range(n * 2):
        a = math.radians(rot + i * 180 / n)
        rr = R if i % 2 == 0 else r
        pts.append((math.cos(a) * rr, math.sin(a) * rr))
    return pts

# --------------------------------------------------------------------------------------------- icons
def icon_shop():
    cyl((0, 0, -0.3), 1.05, 1.0, "#E8202F", rot=(0, 0, 45), verts=4, r2=0.78, bevel=0.07)      # tapered basket
    cube((0, -0.74, -0.3), (0.74, 0.03, 0.12), "#FFD23F", bevel=0.02)
    cube((0, -0.74, -0.62), (0.7, 0.03, 0.09), "#FFD23F", bevel=0.02)
    torus((0, 0, 0.35), 0.78, 0.1, "#FFD23F", rot=(90, 0, 0), bevel=0.0)
    cube((0, -0.78, -0.05), (0.38, 0.04, 0.17), "#FFFFFF", bevel=0.03)

def icon_upgrades():
    for i, col in enumerate(["#1D7DFF", "#35A7FF", "#7BD3FF"]):
        z = -0.7 + i * 0.62
        poly([(-1.0, z), (0, z + 0.62), (1.0, z), (1.0, z - 0.32), (0, z + 0.3), (-1.0, z - 0.32)], 0.5, col, bevel=0.05)

def icon_units():
    sphere((0, 0, 0.0), (1.0, 0.95, 0.82), "#3FA34D")                                     # helmet dome
    cyl((0, -0.1, -0.55), 1.12, 0.22, "#2E7D3A", r2=1.12, bevel=0.04)                     # brim
    poly(star_pts(0.34, 0.15), 0.14, "#FFD23F", c=(0, -0.92, 0.12), bevel=0.02)
    cube((0, -0.9, -0.28), (0.95, 0.04, 0.1), "#FFD23F", bevel=0.02)

def icon_roll():
    cyl((0, 0, -0.95), 0.95, 0.26, "#F2F2FA", bevel=0.05)
    cyl((0, 0, -0.78), 0.66, 0.12, "#B9B9D6", bevel=0.03)
    cyl((0, 0, 0.55), 0.8, 1.0, "#B04CFF", verts=6, r2=0.02, bevel=0.03, rough=0.1, smooth=False)
    cyl((0, 0, -0.35), 0.8, 0.8, "#8A2BE2", verts=6, r2=0.02, rot=(180, 0, 0), bevel=0.03, rough=0.1, smooth=False)
    sphere((-0.22, -0.55, 0.55), (0.11, 0.04, 0.26), "#FFFFFF", rough=0.5, emit=1.0)

def icon_worlds():
    sphere((0, 0, 0.35), 0.85, "#E63946", rough=0.18)                                      # pin head
    cyl((0, 0, -0.55), 0.62, 1.2, "#E63946", rot=(180, 0, 0), r2=0.02, bevel=0.02)         # point
    sphere((0, -0.6, 0.35), 0.32, "#FFFFFF", rough=0.3)
    cyl((0, 0, -1.0), 0.85, 0.12, "#FFD23F", bevel=0.03)

def icon_quests():
    cube((0, 0, 0), (0.85, 0.08, 1.0), "#F5E1A4", bevel=0.05)                              # paper
    cyl((0, 0, 1.0), 0.18, 1.9, "#C98B2B", rot=(0, 90, 0), bevel=0.02)
    cyl((0, 0, -1.0), 0.18, 1.9, "#C98B2B", rot=(0, 90, 0), bevel=0.02)
    for i in range(3):
        cube((0, -0.1, 0.45 - i * 0.42), (0.55 - i * 0.08, 0.03, 0.07), "#9B5E1E", bevel=0.01)

def icon_index():
    cube((0, 0, 0), (0.85, 0.3, 1.1), "#8B3DFF", bevel=0.08)                               # cover
    cube((0.06, -0.32, 0), (0.75, 0.04, 1.0), "#F4F1FF", bevel=0.02)                       # pages
    cube((-0.78, -0.02, 0), (0.1, 0.34, 1.12), "#5B1FB8", bevel=0.03)                      # spine
    poly(star_pts(0.34, 0.15), 0.1, "#FFD23F", c=(0.1, -0.35, 0.1), bevel=0.02)

def icon_ranks():
    cyl((0, 0, 0.35), 0.82, 1.0, "#FFC21A", rot=(0, 0, 0), r2=0.45, bevel=0.04, metal=0.4, rough=0.2)   # cup
    torus((-0.9, 0, 0.45), 0.34, 0.08, "#FFC21A", rot=(90, 0, 0), metal=0.4)
    torus((0.9, 0, 0.45), 0.34, 0.08, "#FFC21A", rot=(90, 0, 0), metal=0.4)
    cyl((0, 0, -0.45), 0.2, 0.5, "#FFC21A", bevel=0.02)
    cube((0, 0, -0.85), (0.6, 0.45, 0.16), "#B5651D", bevel=0.05)
    poly(star_pts(0.3, 0.13), 0.1, "#FFFFFF", c=(0, -0.62, 0.38), bevel=0.02)

def icon_free():
    cube((0, 0, -0.2), (0.9, 0.9, 0.7), "#1FC76A", bevel=0.07)                             # gift box
    cube((0, 0, 0.58), (0.98, 0.98, 0.2), "#14A353", bevel=0.05)
    cube((0, -0.01, -0.1), (0.16, 0.95, 0.95), "#FFD23F", bevel=0.03)
    cube((0, -0.9, -0.2), (0.16, 0.05, 0.72), "#FFD23F", bevel=0.02)
    torus((-0.28, -0.05, 0.98), 0.3, 0.1, "#FFD23F", rot=(90, 0, -25))
    torus((0.28, -0.05, 0.98), 0.3, 0.1, "#FFD23F", rot=(90, 0, 25))

def icon_flint():
    cyl((0, 0, 0.42), 0.8, 0.55, "#7FB2FF", verts=6, r2=0.4, bevel=0.03, rough=0.1, smooth=False)
    cyl((0, 0, -0.35), 0.8, 0.95, "#3E82F0", verts=6, r2=0.04, rot=(180, 0, 0), bevel=0.03, rough=0.1, smooth=False)
    sphere((-0.25, -0.55, 0.5), (0.1, 0.04, 0.16), "#FFFFFF", rough=0.5, emit=1.0)

def icon_power():
    poly([(0.3, 1.1), (-0.65, -0.05), (-0.05, -0.05), (-0.35, -1.1), (0.7, 0.2), (0.08, 0.2)], 0.55, "#FFB020", bevel=0.07, rough=0.2, emit=0.2)

def icon_team():
    sphere((0, 0, 0.55), 0.5, "#F2C79B")
    sphere((0, 0, -0.35), (0.75, 0.5, 0.75), "#3FA34D")

ICONS = {
    "shop": icon_shop, "upgrades": icon_upgrades, "units": icon_units, "roll": icon_roll, "worlds": icon_worlds,
    "quests": icon_quests, "index": icon_index, "ranks": icon_ranks, "free": icon_free,
    "flint": icon_flint, "power": icon_power, "team": icon_team,
}

# --------------------------------------------------------------------------------------------- render
def setup_scene():
    bpy.ops.wm.read_factory_settings(use_empty=True)
    sc = bpy.context.scene
    sc.render.engine = "BLENDER_EEVEE"
    sc.render.resolution_x = sc.render.resolution_y = 512
    sc.render.film_transparent = True
    sc.render.image_settings.file_format = "PNG"
    sc.render.image_settings.color_mode = "RGBA"
    try:
        sc.view_settings.view_transform = "Standard"
    except Exception:
        pass
    w = bpy.data.worlds.new("w")
    w.use_nodes = True
    w.node_tree.nodes["Background"].inputs["Color"].default_value = (0.9, 0.9, 1.0, 1)
    w.node_tree.nodes["Background"].inputs["Strength"].default_value = 0.45
    sc.world = w
    # camera: orthographic, slight 3/4 view from the front-right-top
    cam = bpy.data.objects.new("cam", bpy.data.cameras.new("cam"))
    cam.data.type = "ORTHO"
    cam.data.ortho_scale = 3.1
    cam.location = (1.7, -5.6, 1.5)
    bpy.context.collection.objects.link(cam)
    tgt = bpy.data.objects.new("tgt", None)
    tgt.location = (0, 0, 0.05)
    bpy.context.collection.objects.link(tgt)
    tc = cam.constraints.new("TRACK_TO")
    tc.target = tgt
    tc.track_axis = "TRACK_NEGATIVE_Z"
    tc.up_axis = "UP_Y"
    sc.camera = cam
    for name, loc, energy, size in (("key", (-3, -4, 5), 520, 4), ("fill", (4, -3, 1), 140, 5), ("rim", (0, 4, 3), 260, 4)):
        ld = bpy.data.lights.new(name, "AREA")
        ld.energy = energy
        ld.size = size
        lo = bpy.data.objects.new(name, ld)
        lo.location = loc
        d = Vector((0, 0, 0)) - Vector(loc)
        lo.rotation_euler = d.to_track_quat("-Z", "Y").to_euler()
        bpy.context.collection.objects.link(lo)
    # outline via Freestyle
    sc.render.use_freestyle = True
    sc.render.line_thickness = 2.4
    vl = bpy.context.view_layer
    vl.use_freestyle = True
    ls = vl.freestyle_settings.linesets[0] if len(vl.freestyle_settings.linesets) else vl.freestyle_settings.linesets.new("ol")
    ls.select_silhouette = True
    ls.select_border = True
    ls.select_crease = True
    st = ls.linestyle
    if st is None:
        st = bpy.data.linestyles.new("ol_style")
        ls.linestyle = st
    st.color = (0.04, 0.03, 0.08)
    st.thickness = 5.0

def build_and_render(name, fn):
    for o in list(bpy.data.objects):
        if o.type == "MESH":
            bpy.data.objects.remove(o)
    fn()
    bpy.context.scene.render.filepath = os.path.join(OUT, name + ".png")
    bpy.ops.render.render(write_still=True)
    print("ICON", name)

setup_scene()
for name, fn in ICONS.items():
    if ONLY and name not in ONLY:
        continue
    build_and_render(name, fn)
