extends SceneTree
## Erzeugt die Levels 401-500 aus den Levels 301-400: gespiegelt, schneller
## (Bienen, Laser, Karussells) und mit zusaetzlichen Stachelkugeln an Stellen,
## die nicht im Weg zwischen den Kugeln liegen. Ausgabe: scripts/levels_500.gd
## Aufruf: godot --headless --path . -s res://tools/levelgen5.gd

const W := 720.0
## Gepruefte Neuwuerfe (siehe unten), Level -> Nummer
const SALT := {435: 5, 401: 4, 410: 1, 416: 2, 422: 1, 428: 2, 431: 3, 447: 2, 448: 2, 453: 1, 461: 3, 491: 2}


func mx(v: Vector2) -> Vector2:
	return Vector2(W - v.x, v.y)


func mirror_any(v):
	if v is Vector2:
		return mx(v)
	if v is Rect2:
		return Rect2(W - v.position.x - v.size.x, v.position.y, v.size.x, v.size.y)
	if v is Array:
		var out := []
		for e in v:
			out.append(mirror_any(e))
		return out
	if v is Dictionary:
		var d := {}
		for k in v.keys():
			if k == "move":
				d[k] = Vector2(-v[k].x, v[k].y) # Verschiebung, kein Ort
			else:
				d[k] = mirror_any(v[k])
		return d
	return v


func seg_dist(p: Vector2, a: Vector2, b: Vector2) -> float:
	return Geometry2D.get_closest_point_to_segment(p, a, b).distance_to(p)


func _init() -> void:
	var neu = load("res://scripts/levels_neu.gd").ALL
	var all: Array = load("res://scripts/levels.gd").ALL + load("res://scripts/levels_hard.gd").ALL + neu
	var rng := RandomNumberGenerator.new()
	# Stachelkugeln einzelner Level neu wuerfeln, wenn der Roboter das
	# Ursprungslevel schafft, das neue aber nicht: SALT[level] = Nummer
	var salt := SALT.duplicate()
	for part in OS.get_environment("LEVELGEN_FIX").split(",", false):
		var kv := part.split(":")
		salt[int(kv[0])] = int(kv[1])
	var text := "extends RefCounted\n## Levels 401-500 (Welt 19-23): die Levels 301-400 gespiegelt, mit schnelleren\n## Bienen, Lasern und Raedern und zusaetzlichen Stachelkugeln.\n## Erzeugt mit tools/levelgen5.gd, nicht von Hand aendern.\n\nconst FULL := [Rect2(20, 300, 680, 940)]\n\nconst ALL := [\n"
	# Quellen: 50 verschiedene Levels aus 133-300 (je Hinweis die letzte, also
	# schwerste Variante), dann jedes zweite der Levels 301-400.
	var sources: Array = []
	var seen := {}
	for j in range(299, 132, -1):
		var h: String = all[j].get("hint", "")
		if not seen.has(h):
			seen[h] = true
			sources.push_front(j)
	sources = sources.slice(sources.size() - 50)
	for j in 50:
		sources.append(300 + j * 2 + 1)
	for i in 100:
		var src: Dictionary = all[sources[i]]
		rng.seed = 5000 + i + 1000 * int(salt.get(401 + i, 0))
		var d: Dictionary = mirror_any(src.duplicate(true))
		# Gespiegelt: Drehsinn und Winkel umkehren
		for key in ["carousels"]:
			for c in d.get(key, []):
				c["speed"] = -roundf(float(c.get("speed", 25.0)) * 1.15)
				c["angle"] = -float(c.get("angle", 0.0))
		for key in ["windmills", "fans", "springs"]:
			for c in d.get(key, []):
				c["angle"] = -float(c.get("angle", 0.0))
		for fh in d.get("floor_holes", []):
			fh["x"] = W - float(fh["x"])
		# Schneller
		for b in d.get("bees", []):
			b["speed"] = roundf(float(b.get("speed", 80.0)) * 1.12)
		for l in d.get("lasers", []):
			if float(l.get("off", 0.0)) > 0.0:
				l["off"] = roundf(maxf(0.9, float(l["off"]) * 0.85) * 10.0) / 10.0
				l["on"] = roundf(float(l["on"]) * 11.0) / 10.0
			if l.has("period"):
				l["period"] = roundf(float(l["period"]) * 9.0) / 10.0
		# Zusaetzliche Stachelkugeln: eine, ab Level 451 zwei
		var extra := 2 if i < 50 else (1 if i < 75 else 2)
		if int(salt.get(401 + i, 0)) < 0:
			extra = 0 # Neuwurf -1: ohne zusaetzliche Stachelkugeln
		var balls: Array = [d["hero"]] + d["greens"]
		var placed := 0
		for tries in 1200:
			if placed >= extra:
				break
			var p := Vector2(rng.randf_range(70, 650), rng.randf_range(420, 1150))
			if _spot_ok(p, d, balls, 1.0 - 0.35 * minf(tries, 400) / 400.0):
				if not d.has("spikes"):
					d["spikes"] = []
				d["spikes"].append({"pos": p.round(), "r": 16.0})
				placed += 1
		if placed < extra:
			printerr("Level ", 401 + i, ": nur ", placed, " Stachelkugeln platziert")
		var name := "Spiegel"
		text += "\t# %d %s (aus %d)\n\t%s,\n" % [401 + i, name, sources[i] + 1, var_to_str(d).replace("\n", "\n\t")]
	text += "]\n"
	var f := FileAccess.open("res://scripts/levels_500.gd", FileAccess.WRITE)
	f.store_string(text)
	f.close()
	print("levelgen5 fertig")
	quit()


## Platz fuer eine Stachelkugel: weit weg von allem, nicht auf der direkten
## Linie zwischen zwei Kugeln, die nacheinander gefressen werden.
func _spot_ok(p: Vector2, d: Dictionary, balls: Array, k := 1.0) -> bool:
	for b in balls:
		if p.distance_to(b["pos"]) < float(b["r"]) + 110.0 * k:
			return false
	# Fressreihenfolge: kleinste zuerst, Wege von der gruenen zur naechsten
	var order: Array = d["greens"].duplicate()
	order.sort_custom(func(a, b): return a["r"] < b["r"])
	var prev: Vector2 = d["hero"]["pos"]
	for g in order:
		if seg_dist(p, prev, g["pos"]) < 90.0 * k:
			return false
		prev = g["pos"]
	# Steine, andere Gefahren, Raeder, Portale ...
	for poly in d.get("stones", []):
		if Geometry2D.is_point_in_polygon(p, PackedVector2Array(poly)):
			return false
		for q in poly.size():
			if seg_dist(p, poly[q], poly[(q + 1) % poly.size()]) < 40.0 * k:
				return false
	for r in d.get("bricks", []):
		if r.grow(40.0).has_point(p):
			return false
	for key in ["spikes", "bees", "bombs", "boulders", "bubbles", "springs", "fans"]:
		for e in d.get(key, []):
			if p.distance_to(e["pos"]) < 120.0 * k:
				return false
	for key in ["carousels", "windmills"]:
		for e in d.get(key, []):
			if p.distance_to(e["pos"]) < float(e.get("r", 170.0)) + 50.0 * k:
				return false
	for po in d.get("portals", []):
		if p.distance_to(po["a"]) < 110.0 * k or p.distance_to(po["b"]) < 130.0 * k:
			return false
	for l in d.get("lasers", []):
		if seg_dist(p, l["a"], l["b"]) < 50.0 * k + Vector2(l.get("move", Vector2.ZERO)).length():
			return false
	for t in d.get("thorns", []):
		if seg_dist(p, t["a"], t["b"]) < 60.0 * k:
			return false
	for fh in d.get("floor_holes", []):
		if absf(p.x - float(fh["x"])) < float(fh["w"]) * 0.5 + 60.0 * k:
			return false
	return true
