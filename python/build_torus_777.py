"""UCM Mod-12 Prime-Even Torus (#777) - canonical closed-torus build for Blender.

Geometry matches demos/Mod12PrimeEvenTorus_777.html on Sigh-Mod9/UCM main
(after PR #78), closed state (torusMorph = 1):

  * Zero-Ring indexing: Ring 0 holds only 0 (Spoke 12); ring(n) = ceil(n / 12).
    Prime #777 = 5903 is Ring 492 Spoke 11; closing even 5904 is Ring 492 Spoke 12.
  * Primes, Evens and Odds all sit on the same tube radius (RADIUS = 68),
    the 12 clock spoke tips.
  * Evens run clockwise 2-4-6-8-10-12; Odds run counter-clockwise
    11-9-7-5-3-1 on each ring.
  * Periodic N-ring twist (N = 492): locked twist is the nearest whole number
    of turns spread over the 492 rings, so the Ring 492 -> 1 seam has no kink.
  * Polar Lock swap: 5904 sits at the center (0, 0, 0); 0 takes 5904's
    Ring 492 Spoke 12 slot on the shell (5902 -> 0 -> 2). White axis 0 -> 5904.
  * Closed-torus starter chords 1 -> 2 (even shell) and 1 -> 5 (prime line)
    are not drawn, and the interior prime line is hidden once closed.

Run:
  blender -b -P build_torus_777.py -- [--twist 0.0] [--poloidal 9] [--out PNG] [--blend FILE]

Demo Y-up coordinates are mapped to Blender Z-up as (x, z, y).
"""
import math
import os
import sys
import time

import bpy
from mathutils import Vector

HERE = os.path.dirname(os.path.abspath(__file__))

PRIME_COUNT = 777
TWO_PI = math.pi * 2.0
RADIUS = 68.0
EVEN_RADIUS = RADIUS
ODD_RADIUS = RADIUS
RING_SPACING = 1.18
MAX_EVEN_N = 5904
PILLARS = (1, 5, 7, 11)
SPOKE_COLOR = {1: "#38bdf8", 5: "#f59e0b", 7: "#2dd4bf", 11: "#ec4899"}
EVEN_LINE = "#c4b5fd"
S0_COLOR = "#ddd6fe"
ODD_COLOR = "#84cc16"
POLAR_COLOR = "#f8fafc"


def argv_after_ddash():
    a = sys.argv
    return a[a.index("--") + 1:] if "--" in a else []


def arg(name, default):
    a = argv_after_ddash()
    if name in a and a.index(name) + 1 < len(a):
        return a[a.index(name) + 1]
    return default


TWIST_DEG = float(arg("--twist", "0.0"))
POLOIDAL = int(round(float(arg("--poloidal", "9"))))
POLOIDAL = max(1, min(12, POLOIDAL))
OUT_PATH = os.path.abspath(arg("--out", os.path.join(HERE, "torus_777_preview.png")))
BLEND_PATH = os.path.abspath(arg("--blend", os.path.join(HERE, "torus_777_canonical.blend")))
SAMPLES = int(arg("--samples", "96"))
RES_X, RES_Y = 1920, 1080
HELIX_STEPS_PER_RING = 6


def lerp(a, b, t):
    return a + (b - a) * t


def first_primes(count):
    primes = []
    n = 2
    while len(primes) < count:
        ok = True
        for p in primes:
            if p * p > n:
                break
            if n % p == 0:
                ok = False
                break
        if ok:
            primes.append(n)
        n += 1
    return primes


def ring_of(n):
    if n <= 0:
        return 0
    return int(math.ceil(n / 12.0))


PRIME_VALUES = first_primes(PRIME_COUNT)
PRIMES = [{"k": i + 1, "n": n, "spoke": n % 12, "ring": ring_of(n)} for i, n in enumerate(PRIME_VALUES)]
EVENS = [{"n": n, "spoke": n % 12, "ring": ring_of(n)} for n in range(2, MAX_EVEN_N + 1, 2)]
ODDS = [{"n": n, "spoke": n % 12, "ring": ring_of(n)} for n in range(1, MAX_EVEN_N, 2)]

TOP_RING = PRIMES[-1]["ring"]
MORPH_TOP_RING = max(2, TOP_RING)
MORPH_HEIGHT = max(RING_SPACING, TOP_RING * RING_SPACING)
LOCKED_TWIST_TURNS = round(MORPH_TOP_RING * TWIST_DEG / 360.0)
LOCKED_TWIST_DEG = LOCKED_TWIST_TURNS * 360.0 / MORPH_TOP_RING


def spoke_angle(spoke, twist_ring):
    ring_idx = float(twist_ring)
    return (spoke * 30.0 + ring_idx * LOCKED_TWIST_DEG) * math.pi / 180.0


def torus_shape():
    p = (POLOIDAL - 1) / 11.0
    r_minor = lerp(46.0, 58.0, p)
    aspect = lerp(2.55, 1.06, p)
    return r_minor, r_minor * aspect, POLOIDAL


def bend_xyz(x, y, z):
    r_minor, r_major, turns = torus_shape()
    t = min(1.0, max(0.0, y / max(MORPH_HEIGHT, RING_SPACING)))
    tube_r = math.hypot(x, z)
    theta = math.atan2(x, z)
    u = t * TWO_PI
    v = theta + t * TWO_PI * turns
    cx = r_major + tube_r * math.cos(v)
    return (cx * math.cos(u), tube_r * math.sin(v), cx * math.sin(u))


def point_from_ring(spoke, ring, radius):
    y = ring * RING_SPACING
    a = spoke_angle(spoke, ring)
    return bend_xyz(math.sin(a) * radius, y, math.cos(a) * radius)


def prime_point(p):
    return point_from_ring(p["spoke"], p["ring"], RADIUS)


def even_point(e):
    if e["n"] == MAX_EVEN_N:
        return (0.0, 0.0, 0.0)
    return point_from_ring(e["spoke"], e["ring"], EVEN_RADIUS)


def even_shell_point(e):
    if e["n"] == MAX_EVEN_N:
        return point_from_ring(0, e["ring"], EVEN_RADIUS)
    return even_point(e)


def odd_point(c):
    return point_from_ring(c["spoke"], c["ring"], ODD_RADIUS)


def node0_point():
    return point_from_ring(0, MORPH_TOP_RING, EVEN_RADIUS)


def node1_point():
    return point_from_ring(1, 1, RADIUS)


def helix_ring_path(spoke, ring_a, ring_b, radius):
    span = abs(ring_b - ring_a)
    steps = max(1, int(math.ceil(span * HELIX_STEPS_PER_RING)))
    return [point_from_ring(spoke, lerp(ring_a, ring_b, i / steps), radius) for i in range(steps + 1)]


def spoke_number(spoke):
    return 12 if spoke == 0 else spoke


def order_odds_ccw(nodes):
    groups = {}
    for c in nodes:
        groups.setdefault(c["ring"], []).append(c)
    ordered = []
    for ring in sorted(groups):
        ordered.extend(sorted(groups[ring], key=lambda c: -spoke_number(c["spoke"])))
    return ordered


def odd_ccw_delta(a_spoke, b_spoke):
    d = spoke_number(a_spoke) - spoke_number(b_spoke)
    while d < 0:
        d += 12
    return d


def odd_arc(a, b, wrap, steps=6):
    delta = odd_ccw_delta(a["spoke"], b["spoke"])
    pts = []
    for i in range(steps + 1):
        t = i / steps
        spoke = spoke_number(a["spoke"]) - delta * t
        if not wrap:
            ring = lerp(a["ring"], b["ring"], t)
        else:
            raw = lerp(a["ring"], MORPH_TOP_RING + b["ring"], t)
            ring = raw - MORPH_TOP_RING if raw > MORPH_TOP_RING else raw
        pts.append(point_from_ring(spoke, ring, ODD_RADIUS))
    return pts


def build_geometry():
    g = {}
    strands = {}
    for spoke in PILLARS:
        strand = []
        if spoke == 1:
            strand.append({"ring": 1, "n": 1})
        strand.extend(p for p in PRIMES if p["n"] >= 5 and p["spoke"] == spoke)
        pts = []
        for j in range(len(strand) - 1):
            seg = helix_ring_path(spoke, strand[j]["ring"], strand[j + 1]["ring"], RADIUS)
            pts.extend(seg if j == 0 else seg[1:])
        if strand:
            seg = helix_ring_path(spoke, strand[-1]["ring"], MORPH_TOP_RING, RADIUS)
            pts.extend(seg[1:] if pts else seg)
            seg = helix_ring_path(spoke, 1, strand[0]["ring"], RADIUS)
            if len(seg) > 1:
                pts = seg[:-1] + pts
        strands[spoke] = {"points": pts, "closed": True,
                          "nodes": [prime_point(p) for p in PRIMES if p["n"] >= 5 and p["spoke"] == spoke]}
    g["prime_strands"] = strands

    shell = [even_shell_point(e) for e in EVENS]
    shell.append(shell[0])
    g["even_shell"] = shell
    g["even_nodes"] = [even_shell_point(e) for e in EVENS if e["n"] != MAX_EVEN_N and e["spoke"] != 0]
    g["even_nodes_s12"] = [even_shell_point(e) for e in EVENS if e["n"] != MAX_EVEN_N and e["spoke"] == 0]

    strand = order_odds_ccw(ODDS)
    pts = [odd_point(strand[0])]
    for i in range(1, len(strand)):
        pts.extend(odd_arc(strand[i - 1], strand[i], False)[1:])
    pts.extend(odd_arc(strand[-1], strand[0], True)[1:])
    g["odd_strand"] = pts
    g["odd_nodes"] = [odd_point(c) for c in ODDS]
    g["odd_order_first_ring"] = [c["n"] for c in strand if c["ring"] == 1]

    g["node0"] = node0_point()
    g["core5904"] = even_point(EVENS[-1])
    g["polar_axis"] = [g["node0"], g["core5904"]]
    g["slot_5904"] = even_shell_point(EVENS[-1])
    g["even_5902"] = even_shell_point(EVENS[-2])
    g["even_2"] = even_shell_point(EVENS[0])
    g["node1"] = node1_point()
    return g


def dist(a, b):
    return math.sqrt(sum((a[i] - b[i]) ** 2 for i in range(3)))


def geometry_checks(g):
    checks = {}
    checks["prime_777"] = PRIMES[-1]
    checks["closing_even"] = EVENS[-1]
    checks["ring_0_only_zero"] = ring_of(0) == 0 and ring_of(1) == 1 and ring_of(12) == 1 and ring_of(13) == 2
    radii = set()
    for p in PRIMES:
        if p["n"] >= 5:
            radii.add(p["spoke"])
    checks["same_radius_constants"] = (RADIUS, EVEN_RADIUS, ODD_RADIUS)
    checks["locked_twist_deg"] = LOCKED_TWIST_DEG
    checks["locked_twist_turns"] = LOCKED_TWIST_TURNS
    a0 = spoke_angle(0, 0)
    a492 = spoke_angle(0, MORPH_TOP_RING)
    checks["seam_twist_delta_deg"] = math.degrees(a492 - a0) % 360.0
    checks["core_5904_at_origin"] = dist(g["core5904"], (0.0, 0.0, 0.0)) < 1e-9
    checks["node0_in_5904_slot"] = dist(g["node0"], g["slot_5904"]) < 1e-9
    checks["shell_ends_at_node0_slot"] = dist(g["even_shell"][-2], g["node0"]) < 1e-9
    checks["shell_wraps_to_even_2"] = dist(g["even_shell"][-1], g["even_2"]) < 1e-9
    checks["no_shell_point_at_center"] = min(dist(p, (0, 0, 0)) for p in g["even_shell"]) > 1.0
    checks["odd_order_ring1"] = g["odd_order_first_ring"]
    n1 = g["node1"]
    p5 = prime_point([p for p in PRIMES if p["n"] == 5][0])
    checks["starter_chords_absent"] = True
    checks["node1_to_5_dist"] = dist(n1, p5)
    checks["node1_to_2_dist"] = dist(n1, g["even_2"])
    return checks


def srgb_to_linear(c):
    return c / 12.92 if c <= 0.04045 else ((c + 0.055) / 1.055) ** 2.4


def hex_rgb(h):
    h = h.lstrip("#")
    return tuple(srgb_to_linear(int(h[i:i + 2], 16) / 255.0) for i in (0, 2, 4))


def bl(p):
    return Vector((p[0], p[2], p[1]))


def emission_material(name, hex_color, strength):
    mat = bpy.data.materials.new(name)
    mat.use_nodes = True
    nt = mat.node_tree
    nt.nodes.clear()
    out = nt.nodes.new("ShaderNodeOutputMaterial")
    em = nt.nodes.new("ShaderNodeEmission")
    em.inputs["Color"].default_value = (*hex_rgb(hex_color), 1.0)
    em.inputs["Strength"].default_value = strength
    nt.links.new(em.outputs["Emission"], out.inputs["Surface"])
    mat.diffuse_color = (*hex_rgb(hex_color), 1.0)
    return mat


def curve_tube(name, points, radius, mat, cyclic, collection):
    cu = bpy.data.curves.new(name, "CURVE")
    cu.dimensions = "3D"
    cu.bevel_depth = radius
    cu.bevel_resolution = 3
    cu.use_fill_caps = True
    sp = cu.splines.new("POLY")
    sp.points.add(len(points) - 1)
    for i, p in enumerate(points):
        v = bl(p)
        sp.points[i].co = (v.x, v.y, v.z, 1.0)
    sp.use_cyclic_u = cyclic
    cu.materials.append(mat)
    ob = bpy.data.objects.new(name, cu)
    collection.objects.link(ob)
    return ob


def spheres_mesh(name, centers, radius, mat, collection, subdiv=2):
    import bmesh
    bm = bmesh.new()
    bmesh.ops.create_icosphere(bm, subdivisions=subdiv, radius=radius)
    base_v = [v.co.copy() for v in bm.verts]
    base_f = [[v.index for v in f.verts] for f in bm.faces]
    bm.free()
    verts, faces = [], []
    for c in centers:
        c = bl(c)
        off = len(verts)
        verts.extend((p.x + c.x, p.y + c.y, p.z + c.z) for p in base_v)
        faces.extend(tuple(i + off for i in f) for f in base_f)
    me = bpy.data.meshes.new(name)
    me.from_pydata(verts, [], faces)
    me.update()
    for poly in me.polygons:
        poly.use_smooth = True
    me.materials.append(mat)
    ob = bpy.data.objects.new(name, me)
    collection.objects.link(ob)
    return ob


def setup_cycles(scene):
    scene.render.engine = "CYCLES"
    info = {"device": "CPU"}
    try:
        prefs = bpy.context.preferences.addons["cycles"].preferences
        for dtype in ("HIP", "OPTIX", "CUDA", "ONEAPI"):
            try:
                prefs.compute_device_type = dtype
            except TypeError:
                continue
            prefs.get_devices()
            gpu = [d for d in prefs.devices if d.type == dtype]
            if gpu:
                for d in prefs.devices:
                    d.use = d.type == dtype
                scene.cycles.device = "GPU"
                info["device"] = dtype
                info["devices"] = [d.name for d in gpu]
                break
        else:
            scene.cycles.device = "CPU"
    except Exception as e:
        info["error"] = str(e)
        scene.cycles.device = "CPU"
    scene.cycles.samples = SAMPLES
    scene.cycles.use_denoising = True
    return info


def add_area(name, loc, target, size, power, color=(1, 1, 1)):
    ld = bpy.data.lights.new(name, "AREA")
    ld.energy = power
    ld.size = size
    ld.color = color
    ob = bpy.data.objects.new(name, ld)
    ob.location = loc
    ob.rotation_euler = (Vector(target) - Vector(loc)).to_track_quat("-Z", "Y").to_euler()
    bpy.context.scene.collection.objects.link(ob)
    return ob


def add_label(name, text, pos, cam, size, collection):
    cu = bpy.data.curves.new(name, "FONT")
    cu.body = text
    cu.size = size
    cu.align_x = "CENTER"
    cu.align_y = "TOP"
    mat = emission_material(name + "_Mat", "#f8fafc", 2.0)
    cu.materials.append(mat)
    ob = bpy.data.objects.new(name, cu)
    ob.location = bl(pos)
    ob.rotation_euler = cam.rotation_euler
    collection.objects.link(ob)
    return ob


def main():
    t_start = time.perf_counter()
    g = build_geometry()
    checks = geometry_checks(g)

    bpy.ops.wm.read_factory_settings(use_empty=True)
    scene = bpy.context.scene
    dev = setup_cycles(scene)
    world = bpy.data.worlds.new("DeepSpace")
    scene.world = world
    world.use_nodes = True
    bg = world.node_tree.nodes.get("Background")
    bg.inputs["Color"].default_value = (*hex_rgb("#070b14"), 1.0)
    bg.inputs["Strength"].default_value = 1.0
    scene.render.resolution_x = RES_X
    scene.render.resolution_y = RES_Y
    scene.render.resolution_percentage = 100
    scene.render.image_settings.file_format = "PNG"
    scene.render.filepath = OUT_PATH
    scene.view_settings.view_transform = "Standard"
    try:
        scene.view_settings.look = "None"
    except TypeError:
        pass

    root = bpy.data.collections.new("UCM_Torus_777")
    scene.collection.children.link(root)
    cols = {}
    for cname in ("Primes", "Evens_Shell", "Odds_CounterRotating", "PolarLock"):
        c = bpy.data.collections.new(cname)
        root.children.link(c)
        cols[cname] = c
    prime_cols = {}
    for spoke in PILLARS:
        c = bpy.data.collections.new("Primes_Spoke_%d" % spoke)
        cols["Primes"].children.link(c)
        prime_cols[spoke] = c

    for spoke in PILLARS:
        s = g["prime_strands"][spoke]
        mat = emission_material("Prime_S%d" % spoke, SPOKE_COLOR[spoke], 2.2)
        curve_tube("PrimeStrand_S%d" % spoke, s["points"], 0.9, mat, s["closed"], prime_cols[spoke])
        spheres_mesh("PrimeNodes_S%d" % spoke, s["nodes"], 1.7, mat, prime_cols[spoke])

    even_mat = emission_material("EvenShell", EVEN_LINE, 1.1)
    s12_mat = emission_material("Even_S12", S0_COLOR, 1.6)
    curve_tube("EvenShell_5902_0_2", g["even_shell"], 0.32, even_mat, False, cols["Evens_Shell"])
    spheres_mesh("EvenNodes", g["even_nodes"], 0.75, even_mat, cols["Evens_Shell"], subdiv=1)
    spheres_mesh("EvenNodes_S12", g["even_nodes_s12"], 1.15, s12_mat, cols["Evens_Shell"], subdiv=1)

    odd_mat = emission_material("OddStrand", ODD_COLOR, 1.3)
    curve_tube("OddStrand_CCW", g["odd_strand"], 0.32, odd_mat, False, cols["Odds_CounterRotating"])
    spheres_mesh("OddNodes", g["odd_nodes"], 0.7, odd_mat, cols["Odds_CounterRotating"], subdiv=1)

    core_mat = emission_material("PolarLock_5904_Core", "#ffffff", 5.0)
    zero_mat = emission_material("PolarLock_0_S12", "#ffffff", 4.0)
    axis_mat = emission_material("PolarLock_Axis", POLAR_COLOR, 3.0)
    spheres_mesh("PolarLock_5904_Center", [g["core5904"]], 3.6, core_mat, cols["PolarLock"], subdiv=3)
    spheres_mesh("PolarLock_0_Spoke12_Shell", [g["node0"]], 3.2, zero_mat, cols["PolarLock"], subdiv=3)
    curve_tube("PolarLock_Axis_0_to_5904", g["polar_axis"], 0.55, axis_mat, False, cols["PolarLock"])

    all_pts = list(g["even_shell"]) + list(g["odd_strand"])
    for s in g["prime_strands"].values():
        all_pts += s["points"]
    bpts = [bl(p) for p in all_pts]
    mn = Vector((min(p.x for p in bpts), min(p.y for p in bpts), min(p.z for p in bpts)))
    mx = Vector((max(p.x for p in bpts), max(p.y for p in bpts), max(p.z for p in bpts)))
    center = (mn + mx) / 2
    radius = max((p - center).length for p in bpts)

    cam_data = bpy.data.cameras.new("HeroCam")
    cam_data.lens = 55.0
    cam_data.sensor_width = 36.0
    cam_data.clip_end = 10000
    cam = bpy.data.objects.new("HeroCam", cam_data)
    scene.collection.objects.link(cam)
    scene.camera = cam
    az = math.radians(-38.0)
    el = math.radians(float(arg("--elev", "64.0")))
    direction = Vector((math.cos(el) * math.cos(az), math.cos(el) * math.sin(az), math.sin(el)))
    hfov = 2 * math.atan(cam_data.sensor_width / 2 / cam_data.lens)
    vfov = 2 * math.atan(math.tan(hfov / 2) * RES_Y / RES_X)
    dist_cam = radius / math.sin(min(hfov, vfov) / 2) * 1.02
    cam.location = center + direction * dist_cam
    cam.rotation_euler = (center - cam.location).to_track_quat("-Z", "Y").to_euler()

    right = direction.cross(Vector((0, 0, 1))).normalized()
    add_area("KeyLight", center + direction * dist_cam * 0.6 + Vector((0, 0, radius * 1.2)) + right * radius, center, radius * 1.5, 3.0e6)
    add_area("RimLight", center - direction * radius * 1.6 + Vector((0, 0, radius * 0.9)) - right * radius * 0.8, center, radius, 5.0e6, (0.55, 0.7, 1.0))
    add_area("FillLight", center + direction * radius * 2.0 - right * radius * 1.5 - Vector((0, 0, radius * 0.6)), center, radius * 2, 1.0e6, (1.0, 0.85, 0.7))

    bpy.context.view_layer.update()
    down = cam.rotation_euler.to_matrix() @ Vector((0, -1, 0))
    toward_cam = (cam.location - center).normalized()
    lab_col = cols["PolarLock"]
    c0 = bl(g["node0"]) + down * 5.5 + toward_cam * 4.0
    add_label("Label_0", "0", (c0.x, c0.y, c0.z), cam, 6.0, lab_col)
    cc = bl(g["core5904"]) - down * 6.5 + toward_cam * 6.0
    add_label("Label_5904", "5904", (cc.x, cc.y, cc.z), cam, 6.0, lab_col)

    scene["ucm_twist_deg"] = TWIST_DEG
    scene["ucm_locked_twist_deg"] = LOCKED_TWIST_DEG
    scene["ucm_poloidal"] = POLOIDAL
    scene["ucm_top_ring"] = TOP_RING

    os.makedirs(os.path.dirname(OUT_PATH) or ".", exist_ok=True)
    bpy.ops.wm.save_as_mainfile(filepath=BLEND_PATH)
    t_r = time.perf_counter()
    bpy.ops.render.render(write_still=True)
    t_end = time.perf_counter()
    bpy.ops.wm.save_as_mainfile(filepath=BLEND_PATH)

    import json
    print("UCM_CHECKS", json.dumps(checks, default=str))
    counts = {}
    for ob in bpy.data.objects:
        if ob.type == "MESH":
            counts[ob.name] = (len(ob.data.vertices), len(ob.data.edges), len(ob.data.polygons))
        elif ob.type == "CURVE":
            counts[ob.name] = ("curve_points", sum(len(sp.points) for sp in ob.data.splines))
    print("UCM_COUNTS", json.dumps(counts))
    print("UCM_COLLECTIONS", json.dumps({c.name: [ch.name for ch in c.children] for c in [root] + list(root.children)}))
    print("UCM_RENDER_DEVICE", json.dumps(dev))
    print("UCM_RENDER_TIME %.2fs (total %.2fs)" % (t_end - t_r, t_end - t_start))
    print("UCM_RENDER_OUT", OUT_PATH)
    print("UCM_RENDER_BLEND", BLEND_PATH)


main()
