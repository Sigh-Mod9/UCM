import bpy
import math
import sys
import time
import numpy as np

sys.path.insert(0, "/workspace/blender-torus/strata63/v15")
from segments import build_segments, center_index, sieve, PHI

args = sys.argv[sys.argv.index("--") + 1:]
INNER = int(args[0])
SRC = "/workspace/blender-torus/strata63/v14/strata63_torus_v14f.blend"
OUT = "/workspace/blender-torus/strata63/v15/strata_torus_v15_s%d.blend" % INNER

t0 = time.time()
bpy.ops.wm.open_mainfile(filepath=SRC, use_scripts=True)
scene = bpy.context.scene

segs = build_segments(INNER, sieve(260000000))
center = center_index(INNER)
turns = segs[center]["rings"] * PHI

SC = 0.1
RAD = 6.8
POL = 9.0
pp = (POL - 1.0) / 11.0
rmin = (46.0 + 12.0 * pp) * SC
aspect = 2.55 + (1.06 - 2.55) * pp
rmaj = rmin * aspect

palette = []
for j in range(8):
    name = "Membrane_S0_144k" if j == 0 else "Stratum_S%d" % j
    palette.append(tuple(bpy.data.objects[name].data.attributes["color"].data[0].color))


def layer_arrays(s):
    p = s["primes"].astype(np.int64)
    k = p - s["local_zero"]
    spokes = (k % 12).astype(np.int32)
    rings = ((k + 11) // 12).astype(np.int32)
    t = rings.astype(np.float64) / float(s["rings"])
    tf = np.mod(t * turns, 1.0)
    u = t * 2.0 * math.pi
    theta = np.radians(spokes.astype(np.float64) * 30.0) + tf * 2.0 * math.pi
    v = u * POL + theta
    cx = rmaj + RAD * np.cos(v)
    co = np.stack([cx * np.cos(u) * s["scale"], cx * np.sin(u) * s["scale"], RAD * np.sin(v) * s["scale"]], axis=1)
    return spokes, rings, tf, co


def set_attr(data, name, values, key="value"):
    data.attributes[name].data.foreach_set(key, np.ascontiguousarray(values))


def color_for(j):
    if j == 0:
        return palette[0]
    return palette[1 + (j - 1) % 7]


coll = bpy.data.collections["Strata144k"]
pt_mat = bpy.data.materials["StrataPrimePointMat"]
line_mat = bpy.data.materials["StrataPrimeLineMat"]

for s in segs:
    j = s["shell"]
    name = "Membrane_S0_144k" if j == 0 else "Stratum_S%d" % j
    spokes, rings, tf, co = layer_arrays(s)
    n = len(spokes)
    order = np.arange(n, dtype=np.int32)
    if j <= 7:
        pc = bpy.data.objects[name].data
        me = bpy.data.objects[name + "_Lines"].data
        assert len(pc.points) == n
        for data in (pc, me):
            set_attr(data, "twist_frac", tf.astype(np.float32))
            set_attr(data, "scale", np.full(n, s["scale"], np.float32))
        set_attr(pc, "position", co.astype(np.float32).ravel(), "vector")
        set_attr(pc, "radius", np.full(n, 0.014 * s["scale"], np.float32))
        continue

    pc = bpy.data.pointclouds.new(name)
    pc.resize(n)
    pc.attributes["position"].data.foreach_set("vector", co.astype(np.float32).ravel())
    pc.attributes.new("radius", "FLOAT", "POINT").data.foreach_set("value", np.full(n, 0.014 * s["scale"], np.float32))
    rgba = np.empty((n, 4), np.float32)
    rgba[:] = color_for(j)
    pc.attributes.new("color", "FLOAT_COLOR", "POINT").data.foreach_set("color", rgba.ravel())
    pc.attributes.new("prime", "INT", "POINT").data.foreach_set("value", s["primes"].astype(np.int32))
    pc.attributes.new("shell", "INT", "POINT").data.foreach_set("value", np.full(n, j, np.int32))
    pc.attributes.new("spoke", "INT", "POINT").data.foreach_set("value", spokes)
    pc.attributes.new("ring", "INT", "POINT").data.foreach_set("value", rings)
    pc.materials.append(pt_mat)
    ob = bpy.data.objects.new(name, pc)
    coll.objects.link(ob)
    mod = ob.modifiers.new("Strata144kLive", "NODES")
    mod.node_group = bpy.data.node_groups["Strata144kNodes"]
    src_mod = bpy.data.objects["Stratum_S7"].modifiers["Strata144kLive"]
    for item in mod.node_group.interface.items_tree:
        if item.item_type == "SOCKET" and item.in_out == "INPUT" and item.name != "Geometry":
            getattr(mod.properties.inputs, item.identifier).value = getattr(src_mod.properties.inputs, item.identifier).value

    me = bpy.data.meshes.new(name + "_Lines")
    me.vertices.add(n)
    me.vertices.foreach_set("co", np.zeros(n * 3, np.float32))
    edges = np.empty((n, 2), np.int32)
    edges[:, 0] = order
    edges[:, 1] = (order + 1) % n
    me.edges.add(n)
    me.edges.foreach_set("vertices", edges.ravel())
    me.update()
    me.attributes.new("color", "FLOAT_COLOR", "POINT").data.foreach_set("color", rgba.ravel())
    me.materials.append(line_mat)
    lob = bpy.data.objects.new(name + "_Lines", me)
    coll.objects.link(lob)
    lmod = lob.modifiers.new("Strata144kLive", "NODES")
    lmod.node_group = bpy.data.node_groups["Strata144kLines"]
    src_lmod = bpy.data.objects["Stratum_S7_Lines"].modifiers["Strata144kLive"]
    for item in lmod.node_group.interface.items_tree:
        if item.item_type == "SOCKET" and item.in_out == "INPUT" and item.name != "Geometry":
            getattr(lmod.properties.inputs, item.identifier).value = getattr(src_lmod.properties.inputs, item.identifier).value

    for data in (pc, me):
        data.attributes.new("spoke", "FLOAT", "POINT").data.foreach_set("value", spokes.astype(np.float32))
        data.attributes.new("ring", "FLOAT", "POINT").data.foreach_set("value", rings.astype(np.float32))
        data.attributes.new("rings", "FLOAT", "POINT").data.foreach_set("value", np.full(n, s["rings"], np.float32))
        data.attributes.new("scale", "FLOAT", "POINT").data.foreach_set("value", np.full(n, s["scale"], np.float32))
        data.attributes.new("twist_frac", "FLOAT", "POINT").data.foreach_set("value", tf.astype(np.float32))
        data.attributes.new("order", "INT", "POINT").data.foreach_set("value", order)
        data.attributes.new("count", "INT", "POINT").data.foreach_set("value", np.full(n, n, np.int32))

lock = bpy.data.objects["StrataPolarLock"].data
lock.attributes["twist_frac"].data[0].value = float(np.mod(turns, 1.0))

core = bpy.data.objects["Core"]
core.rotation_euler[2] = float(np.mod(turns, 1.0)) * 2.0 * math.pi

scene["strata_helix_turns"] = 0.0
scene["strata_helix_frame"] = 1.0
scene.frame_set(1)
bpy.context.view_layer.update()
bpy.context.preferences.filepaths.save_version = 0
bpy.ops.wm.save_as_mainfile(filepath=OUT, compress=True)
print("BUILT", OUT, "inner", INNER, "center", center, "center_rings", segs[center]["rings"], "turns", turns, "sec", round(time.time() - t0, 2))
for s in segs:
    print("SEG", s["shell"], "scale %.5f" % s["scale"], "close", s["closing_prime"], "rings", s["rings"], "primes", s["prime_count"], "nodes", len(s["primes"]), "deg_per_ring %.4f" % (360.0 * turns / s["rings"]))
