extends RefCounted
## Baukasten fuer Zufallslevels: Eis, Magnet, Schalter mit Tuer und die
## Maschinen (Foerderband, Wippe, Kanone, Aufzug), gemischt mit bekannten
## Gefahren. Das Spielfeld wird in drei Baender geteilt; jedes bekommt einen
## zufaelligen Baustein (der Aufzug und manche Kanonen brauchen zwei).
## Gleicher Startwert ergibt immer dasselbe Level. Benutzt von
## tools/levelgen6.gd (Levels 401-500), tools/levelgen7.gd (nur Maschinen,
## Levels 501-600) und vom Tageslevel im Spiel.

const X0 := 20.0
const X1 := 700.0
const BANDS := [[340.0, 620.0], [620.0, 920.0], [920.0, 1240.0]]
const GROWTH := 0.45
const FULL := Rect2(20, 300, 680, 940) # Sand am Anfang
const GRAV := 882.0 # Schwerkraft der Kugeln (980 * 0.9)
const DAMP := 0.9 # Daempfung der Kugeln (0.8) plus Standard (0.1)

## Welche Bausteine vorkommen (levelgen7 nimmt nur die Maschinen)
var new_mods: Array = ["ice_ramp", "ice_floor", "magnet", "door", "belt", "seesaw", "cannon", "lift"]
var old_mods: Array = ["shelves", "spikes", "laser", "bee", "boulder_switch", "shelves"]
var new_chance := 0.45 # so oft bekommt ein weiteres Band ein neues Element

var rng := RandomNumberGenerator.new()
var d: Dictionary # Level, das gerade gebaut wird
var slots: Array # Plaetze fuer rote Kugeln [Vector2, max_r]
var blocked: Array # belegte Kreise [Vector2, r]
var door_waiting: Array # Tueren ohne Schalter
var tags: Array # neue Elemente im Level (fuer den Hinweis)
var caves: Array # ausgehoehlte Rechtecke: kein Sand, keine Zufallsplaetze


## Baut ein Level aus dem Startwert; tier 0-2 = wie viele Zusatzgefahren.
func build(base_seed: int, tier: int) -> Dictionary:
	var sub := 0
	while true:
		var lv = _build(base_seed + sub * 7919, tier)
		if lv != null:
			return lv
		sub += 1
	return {}


## Ein Kandidat. Gibt null zurueck, wenn etwas nicht passt (dann neuer Versuch).
func _build(seed_value: int, tier: int):
	rng.seed = seed_value
	d = {"dough_color": Color(1, 1, 1), "stones": [], "greens": [], "dough": [FULL]}
	slots = []
	blocked = []
	door_waiting = []
	tags = []
	caves = []
	var hero_x := rng.randf_range(120, 600)
	d["hero"] = {"pos": Vector2(roundf(hero_x), 270), "r": 36.0}
	blocked.append([Vector2(hero_x, 300), 70.0])
	# Mindestens ein neues Element: das erste Band oder ein zufaelliges
	var main_band := rng.randi_range(0, 2)
	var mods: Array = []
	for b in 3:
		if b == main_band or rng.randf() < new_chance:
			mods.append(new_mods[rng.randi_range(0, new_mods.size() - 1)])
		else:
			mods.append(old_mods[rng.randi_range(0, old_mods.size() - 1)])
	var b := 0
	while b < 3:
		var band: Array = BANDS[b]
		var m: String = mods[b]
		if b < 2 and (m == "lift" or (m == "cannon" and rng.randf() < 0.35)):
			# Aufzug immer, Kanone manchmal ueber zwei Baender (hoher Flug)
			if not call("_m_" + m, band[0], BANDS[b + 1][1]):
				return null
			b += 2
			continue
		if m == "lift":
			m = ["belt", "cannon", "seesaw"][rng.randi_range(0, 2)] # unten ist kein Platz fuer den Aufzug
		if not call("_m_" + m, band[0], band[1]):
			return null
		b += 1
	if tags.is_empty():
		return null # kein neues Element hat Platz gefunden
	# Schalter fuer Tueren: auf eine freie Stelle in einem anderen Band
	for dw in door_waiting:
		if not _place_switch(dw):
			return null
	# Zusaetzliche Gefahren je nach Stufe
	for i in tier:
		var extra: String = ["spikes", "bee", "laser"][rng.randi_range(0, 2)]
		var bb: Array = BANDS[rng.randi_range(0, 2)]
		if not call("_m_" + extra, bb[0], bb[1]):
			return null
	# Rote Kugeln verteilen: 4 bis 6
	var want := rng.randi_range(4, 6)
	if slots.size() < want:
		for t in 60:
			if slots.size() >= want:
				break
			var p := Vector2(rng.randf_range(70, 650), rng.randf_range(380, 1200))
			if _free(p, 60.0) and _in_sand(p, 40.0):
				slots.append([p, 60.0])
	if slots.size() < 3:
		return null
	# Mischen mit dem eigenen Zufall, damit gleicher Startwert gleiches Level gibt
	for i in range(slots.size() - 1, 0, -1):
		var j := rng.randi_range(0, i)
		var tmp = slots[i]
		slots[i] = slots[j]
		slots[j] = tmp
	slots = slots.slice(0, mini(slots.size(), 6))
	# Groessen: aufsteigend; die Kugel muss jede der Reihe nach fressen koennen
	var r := 36.0
	var sizes: Array = []
	for i in slots.size():
		var g := floorf(r * rng.randf_range(0.66, 0.86))
		g = clampf(g, 16.0, r - 2.0)
		sizes.append(g)
		r = sqrt(r * r + GROWTH * g * g)
	# Kleinste oben, groesste unten (mit etwas Zufall)
	for sl in slots:
		sl.append(sl[0].y + rng.randf_range(-120, 120))
	slots.sort_custom(func(a, c): return a[2] < c[2])
	for i in slots.size():
		var p: Vector2 = slots[i][0]
		var gr: float = minf(sizes[i], slots[i][1])
		if gr < sizes[i] - 0.5:
			return null # Platz zu klein fuer diese Kugel
		d["greens"].append({"pos": p.round(), "r": gr})
		blocked.append([p, gr + 20.0])
	if not _check_balls():
		return null
	d["hint"] = _hint()
	return d


func _hint() -> String:
	if "lift" in tags:
		return ["Fahr mit dem Aufzug!", "Der Aufzug bringt dich hoch!"][rng.randi_range(0, 1)]
	if "cannon" in tags:
		return ["Ab in die Kanone!", "Bumm! Flieg zur Kugel!"][rng.randi_range(0, 1)]
	if "seesaw" in tags:
		return ["Hüpf auf die Wippe!", "Wippe, wippe!"][rng.randi_range(0, 1)]
	if "belt" in tags:
		return ["Das Band trägt dich!", "Ab aufs Förderband!"][rng.randi_range(0, 1)]
	if "door" in tags:
		return ["Drück den Schalter!", "Schalter öffnet die Tür!", "Erst der Schalter!"][rng.randi_range(0, 2)]
	if "magnet" in tags:
		return ["Der Magnet zieht!", "Vorsicht, Magnet!"][rng.randi_range(0, 1)]
	if "ice" in tags:
		return ["Eis ist glatt!", "Rutsch übers Eis!"][rng.randi_range(0, 1)]
	return "Los geht's!"


# --- Hilfen ------------------------------------------------------------------

func _free(p: Vector2, r: float) -> bool:
	for b in blocked:
		if p.distance_to(b[0]) < r + b[1]:
			return false
	if p.x < X0 + r or p.x > X1 - r or p.y > 1240.0 - r + 4.0:
		return false
	for poly in d["stones"] + d.get("ice", []):
		if Geometry2D.is_point_in_polygon(p, PackedVector2Array(poly)):
			return false
		for q in poly.size():
			if Geometry2D.get_closest_point_to_segment(p, poly[q], poly[(q + 1) % poly.size()]).distance_to(p) < r:
				return false
	for sw in d.get("switches", []):
		if sw["door"].grow(r).has_point(p):
			return false
	for l in d.get("lasers", []):
		if Geometry2D.get_closest_point_to_segment(p, l["a"], l["b"]).distance_to(p) < r + 14.0:
			return false
	return true


func _in_sand(p: Vector2, r: float) -> bool:
	for c in caves:
		if (c as Rect2).grow(r).has_point(p):
			return false
	return true


func _block(p: Vector2, r: float) -> void:
	blocked.append([p, r])


func _check_balls() -> bool:
	var all: Array = [d["hero"]] + d["greens"]
	for i in all.size():
		for j in range(i + 1, all.size()):
			if all[i]["pos"].distance_to(all[j]["pos"]) < all[i]["r"] + all[j]["r"] + 10.0:
				return false
	return true


func _rect_poly(x0: float, y0: float, x1: float, y1: float) -> Array:
	return [Vector2(x0, y0), Vector2(x1, y0), Vector2(x1, y1), Vector2(x0, y1)]


func _side() -> int:
	return -1 if rng.randf() < 0.5 else 1


func _add(key: String, e) -> void:
	if not d.has(key):
		d[key] = []
	d[key].append(e)


func _stone(x0: float, y0: float, x1: float, y1: float) -> void:
	d["stones"].append(_rect_poly(minf(x0, x1), minf(y0, y1), maxf(x0, x1), maxf(y0, y1)).map(func(v): return v.round()))


## Hoehle in den Sand graben. Die Seitenteile reichen etwas ueber und unter die
## Hoehle, damit ihre wellige Oberkante keine Ritzen im Sand hinterlaesst.
func _carve(hole: Rect2) -> void:
	hole = Rect2(hole.position.round(), hole.size.round())
	var out: Array = []
	for item in d["dough"]:
		var full: Rect2 = item
		var h := full.intersection(hole)
		if h.size.x < 1.0 or h.size.y < 1.0:
			out.append(full)
			continue
		var top := h.position.y > full.position.y + 0.5
		var bottom := h.end.y < full.end.y - 0.5
		if top:
			out.append(Rect2(full.position.x, full.position.y, full.size.x, h.position.y - full.position.y))
		if bottom:
			out.append(Rect2(full.position.x, h.end.y, full.size.x, full.end.y - h.end.y))
		var y0 := h.position.y - (28.0 if top else 0.0)
		var y1 := h.end.y + (28.0 if bottom else 0.0)
		if h.position.x > full.position.x + 0.5:
			out.append(Rect2(full.position.x, y0, h.position.x - full.position.x, y1 - y0))
		if h.end.x < full.end.x - 0.5:
			out.append(Rect2(h.end.x, y0, full.end.x - h.end.x, y1 - y0))
	d["dough"] = out.filter(func(x): return (x as Rect2).size.x >= 8.0 and (x as Rect2).size.y >= 8.0)
	caves.append(hole)
	var step := 70.0
	var y := hole.position.y + step * 0.5
	while y < hole.end.y + step * 0.5:
		var x := hole.position.x + step * 0.5
		while x < hole.end.x + step * 0.5:
			blocked.append([Vector2(minf(x, hole.end.x), minf(y, hole.end.y)), step * 0.72])
			x += step
		y += step


func _cave_ok(rect: Rect2) -> bool:
	if rect.position.x < X0 - 1.0 or rect.end.x > X1 + 1.0 or rect.end.y > 1240.0:
		return false
	for c in caves:
		if (c as Rect2).grow(30.0).intersects(rect):
			return false
	for bl in blocked:
		if bl[1] > 0.0 and rect.grow(bl[1] * 0.5).has_point(bl[0]):
			return false
	return true


# --- Bausteine (jeder bekommt ein Band y0..y1) --------------------------------

## Ein bis zwei Steinregale mit einem Platz fuer eine rote Kugel obendrauf.
func _m_shelves(y0: float, y1: float) -> bool:
	for k in rng.randi_range(1, 2):
		var w := rng.randf_range(160, 280)
		var x := rng.randf_range(X0, X1 - w)
		if rng.randf() < 0.5:
			x = X0 if rng.randf() < 0.5 else X1 - w
		var y := rng.randf_range(y0 + 110, y1 - 40)
		var poly := _rect_poly(x, y, x + w, y + 26)
		var c := Vector2(x + w * 0.5, y + 13)
		if not _free(c, 50.0):
			continue
		d["stones"].append(poly.map(func(v): return v.round()))
		_block(c, w * 0.5)
		slots.append([Vector2(x + w * 0.5, y - 50), 46.0])
	return true


## Schraeges Eis: Kugeln rutschen schnell hinunter.
func _m_ice_ramp(y0: float, y1: float) -> bool:
	var s := _side()
	var top := Vector2(360 + s * 330, y0 + 60)
	var low := Vector2(360 + s * rng.randf_range(20, 120), y0 + rng.randf_range(160, 230))
	var n := (low - top).orthogonal().normalized() * 13.0
	var poly := [top - n, low - n, low + n, top + n].map(func(v): return v.round())
	if not d.has("ice"):
		d["ice"] = []
	d["ice"].append(poly)
	_block((top + low) * 0.5, top.distance_to(low) * 0.5)
	slots.append([top.lerp(low, 0.25) + Vector2(0, -44) - n.normalized() * 0, 40.0])
	slots.append([low + Vector2(-s * 70, 50), 46.0])
	tags.append("ice")
	return true


## Waagrechte Eisplatte mit Stachelkugel am offenen Ende.
func _m_ice_floor(y0: float, y1: float) -> bool:
	var s := _side()
	var w := rng.randf_range(300, 440)
	var x := X0 if s < 0 else X1 - w
	var y := rng.randf_range(y0 + 130, y1 - 50)
	if not d.has("ice"):
		d["ice"] = []
	d["ice"].append(_rect_poly(x, y, x + w, y + 22).map(func(v): return v.round()))
	_block(Vector2(x + w * 0.5, y + 11), w * 0.5)
	# rote Kugel auf dem Eis, Stachel unter dem Ende
	slots.append([Vector2(x + w * (0.3 if s < 0 else 0.7), y - 46), 42.0])
	var sp := Vector2(x + w + 45 if s < 0 else x - 45, y + 70)
	if rng.randf() < 0.7 and _free(sp, 40.0):
		if not d.has("spikes"):
			d["spikes"] = []
		d["spikes"].append({"pos": sp.round(), "r": 16.0})
		_block(sp, 50.0)
	tags.append("ice")
	return true


## Magnet am Rand, zieht vorbeifallende Kugeln zur Seite.
func _m_magnet(y0: float, y1: float) -> bool:
	var s := _side()
	var p := Vector2(360 + s * rng.randf_range(180, 270), rng.randf_range(y0 + 90, y1 - 90))
	if not _free(p, 60.0):
		return _m_spikes(y0, y1)
	if not d.has("magnets"):
		d["magnets"] = []
	d["magnets"].append({"pos": p.round(), "r": roundf(rng.randf_range(200, 260)), "strength": roundf(rng.randf_range(550, 750))})
	_block(p, 60.0)
	slots.append([p + Vector2(-s * 110, 40), 44.0])
	# Gegenueber manchmal eine Stachelkugel
	if rng.randf() < 0.5:
		var sp := Vector2(360 - s * rng.randf_range(120, 220), p.y + rng.randf_range(-40, 60))
		if _free(sp, 45.0):
			if not d.has("spikes"):
				d["spikes"] = []
			d["spikes"].append({"pos": sp.round(), "r": 16.0})
			_block(sp, 50.0)
	tags.append("magnet")
	return true


## Kammer mit Tuer; eine rote Kugel wartet drin. Der Schalter liegt woanders.
func _m_door(y0: float, y1: float) -> bool:
	var s := _side()
	var w := rng.randf_range(170, 230)
	var cx0 := X0 if s < 0 else X1 - w
	var cy0 := y1 - rng.randf_range(150, 190)
	var top := _rect_poly(cx0, cy0, cx0 + w, cy0 + 24)
	if y1 < 1240.0:
		# Boden der Kammer
		d["stones"].append(_rect_poly(cx0, y1 - 24, cx0 + w + 24, y1).map(func(v): return v.round()))
	d["stones"].append(top.map(func(v): return v.round()))
	var dx := cx0 + w if s < 0 else cx0 - 24
	var floor_y := y1 - (24 if y1 < 1240.0 else 0)
	var door := Rect2(roundf(dx), roundf(cy0), 24, roundf(floor_y - cy0))
	if not d.has("switches"):
		d["switches"] = []
	var sw := {"pos": Vector2.ZERO, "door": door}
	d["switches"].append(sw)
	door_waiting.append(sw)
	var inside := Vector2(cx0 + w * 0.5, floor_y - 48)
	_block(Vector2(cx0 + w * 0.5, (cy0 + floor_y) * 0.5), w * 0.5 + 10)
	slots.append([inside, minf(46.0, (floor_y - cy0 - 34) * 0.5)])
	tags.append("door")
	return true


func _place_switch(sw: Dictionary) -> bool:
	for t in 80:
		# Auf einem kleinen Steinsockel, damit er nicht im Sand versinkt
		var p := Vector2(rng.randf_range(80, 640), rng.randf_range(420, 1150))
		if sw["door"].grow(150).has_point(p):
			continue
		if not _free(p, 55.0) or not _in_sand(p, 30.0):
			continue
		d["stones"].append(_rect_poly(p.x - 34, p.y + 18, p.x + 34, p.y + 34).map(func(v): return v.round()))
		sw["pos"] = p.round()
		_block(p, 60.0)
		return true
	return false


## Felsen auf einem Regal ueber einem Schalter: Sand darunter weggraben.
func _m_boulder_switch(y0: float, y1: float) -> bool:
	if d.has("switches") and d["switches"].size() >= 2:
		return _m_shelves(y0, y1)
	return _m_shelves(y0, y1) and _m_spikes(y0, y1)


func _m_spikes(y0: float, y1: float) -> bool:
	if not d.has("spikes"):
		d["spikes"] = []
	for k in rng.randi_range(1, 3):
		var p := Vector2(rng.randf_range(70, 650), rng.randf_range(y0 + 40, y1 - 40))
		if _free(p, 70.0):
			d["spikes"].append({"pos": p.round(), "r": 16.0})
			_block(p, 70.0)
	return true


func _m_laser(y0: float, y1: float) -> bool:
	var y := roundf(rng.randf_range(y0 + 60, y1 - 60))
	var a := Vector2(32, y)
	var b := Vector2(688, y)
	for bl in blocked:
		if absf(bl[0].y - y) < bl[1] + 16.0 and bl[1] > 0.0:
			return _m_spikes(y0, y1)
	if not d.has("lasers"):
		d["lasers"] = []
	var on := roundf(rng.randf_range(1.2, 2.0) * 10.0) / 10.0
	var off := roundf(rng.randf_range(1.3, 1.8) * 10.0) / 10.0
	d["lasers"].append({"a": a, "b": b, "on": on, "off": off, "phase": roundf(rng.randf_range(0, 2) * 100.0) / 100.0})
	blocked.append([Vector2(360, y), 0.0])
	return true


func _m_bee(y0: float, y1: float) -> bool:
	var p := Vector2(rng.randf_range(90, 630), rng.randf_range(y0 + 40, y1 - 40))
	if not _free(p, 90.0):
		return _m_spikes(y0, y1)
	if not d.has("bees"):
		d["bees"] = []
	d["bees"].append({"pos": p.round(), "speed": roundf(rng.randf_range(75, 95))})
	_block(p, 90.0)
	return true


# --- Foerderband: Gang mit Band, am Ende ein Schacht mit einer roten Kugel ------

func _m_belt(y0: float, y1: float) -> bool:
	var s := _side() # dorthin laeuft das Band
	var length := rng.randf_range(300, 430)
	var shaft_w := 110.0
	var y_belt := roundf(y0 + rng.randf_range(115, 150))
	var shaft_x0 := X1 - shaft_w - rng.randf_range(0, 50) if s > 0 else X0 + rng.randf_range(0, 50)
	var near := shaft_x0 - 12.0 if s > 0 else shaft_x0 + shaft_w + 12.0
	var far := near - s * length
	if far < X0 + 30.0 or far > X1 - 30.0:
		return _m_spikes(y0, y1)
	var tunnel := Rect2(minf(far, near) - 30.0, y_belt - 118.0, absf(near - far) + 30.0 + 12.0 + shaft_w, 118.0)
	if s < 0:
		tunnel.position.x = shaft_x0
	var shaft_bottom := minf(y1 - 10.0, y_belt + rng.randf_range(150, 210))
	var shaft := Rect2(shaft_x0, y_belt - 118.0, shaft_w, shaft_bottom - (y_belt - 118.0))
	if not _cave_ok(tunnel) or not _cave_ok(shaft):
		return _m_spikes(y0, y1)
	_carve(tunnel)
	_carve(shaft)
	var a := Vector2(far, y_belt)
	var bpos := Vector2(near, y_belt)
	_add("belts", {"a": a.round(), "b": bpos.round(), "speed": roundf(rng.randf_range(150, 200))})
	slots.append([Vector2(shaft_x0 + shaft_w * 0.5, shaft_bottom - 46.0), 44.0])
	tags.append("belt")
	return true


# --- Kanone: Hoehle mit Rampe zur Kanone, gegenueber ein Nest mit roter Kugel ---

func _m_cannon(y0: float, y1: float) -> bool:
	var s := _side() # Seite der Kanone
	var w := rng.randf_range(520, 670)
	var cx0 := X0 + 4.0 if s < 0 else X1 - 4.0 - w
	var cave := Rect2(cx0, y0 + 16.0, w, y1 - 8.0 - (y0 + 16.0))
	if cave.size.y < 250.0 or not _cave_ok(cave):
		return _m_spikes(y0, y1)
	var floor_y := cave.end.y
	var near_x := cave.position.x if s < 0 else cave.end.x
	var far_x := cave.end.x if s < 0 else cave.position.x
	var pos := Vector2(roundf(near_x - s * 62.0), floor_y - 43.0)
	# Nest auf der anderen Seite: Brett mit Dach, offen zur Kanone
	var nest_w := 150.0
	var ramp_h := rng.randf_range(40, 58)
	var off_max := minf(cave.size.y * 0.5 + 20.0, cave.size.y - 58.0 - ramp_h)
	if off_max < 134.0:
		return _m_spikes(y0, y1)
	var shelf_y := roundf(cave.position.y + rng.randf_range(134, off_max))
	var nx0 := far_x - (nest_w if s < 0 else 0.0)
	var nx1 := nx0 + nest_w
	var roof_y := shelf_y - 112.0
	var open_x := nx1 if s < 0 else nx0 # Eingang des Nests (zur Kanone hin)
	# Rampe auf dem Boden: vom Nest her schraeg hinunter zur Kanone. Unter dem
	# Nest bleibt eine Luecke mit Sand: dort geht es nach unten weiter, damit
	# man nach dem Nest nicht immer wieder in die Kanone rollt.
	var ramp_hi := Vector2(far_x + s * 120.0, floor_y - ramp_h)
	var ramp_lo := Vector2(pos.x + (40.0 if s < 0 else -40.0), floor_y - 2.0)
	# Flugbahn: Winkel durchprobieren, Staerke so, dass die Kugel ins Nest fliegt
	var target := Vector2(nx0 + nest_w * 0.55, shelf_y - 48.0)
	var angles: Array = [30.0, 35.0, 40.0, 45.0, 50.0, 55.0, 60.0, 65.0]
	for i in range(angles.size() - 1, 0, -1):
		var j := rng.randi_range(0, i)
		var tmp = angles[i]
		angles[i] = angles[j]
		angles[j] = tmp
	var angle := 0.0
	var power := -1.0
	for a in angles:
		var ang: float = -s * a
		var dir := Vector2.UP.rotated(deg_to_rad(ang))
		var mouth := pos + dir * (74.0 + 22.0)
		var pw := _aim(mouth, dir, target)
		if pw > 0.0 and _shot_ok(_flight(mouth, dir * pw, 3.0), target, dir, cave, open_x, shelf_y, roof_y, nx0, nest_w):
			angle = ang
			power = pw
			break
	if power < 0.0:
		return _m_spikes(y0, y1)
	_carve(cave)
	_stone(pos.x - 46.0, floor_y - 2.0, pos.x + 46.0, floor_y + 16.0)
	# Brett im Nest faellt leicht nach hinten ab: die Kugel rollt zur roten an der Wand
	var back_x := nx0 if s < 0 else nx1
	var front := Vector2(open_x, shelf_y)
	var back := Vector2(back_x, shelf_y + 10.0)
	d["stones"].append([front, back, back + Vector2(0, 18), front + Vector2(0, 18)].map(func(v): return v.round()))
	_stone(nx0, roof_y - 18.0, nx1, roof_y)
	# Rampe als volle Schraege bis in den Sand: darunter bleibt keine Ritze
	d["stones"].append([ramp_hi, ramp_lo, Vector2(ramp_lo.x, floor_y + 16.0), Vector2(ramp_hi.x, floor_y + 16.0)].map(func(v): return v.round()))
	_add("cannons", {"pos": pos, "angle": angle, "power": roundf(power)})
	slots.append([Vector2(back_x + (40.0 if s < 0 else -40.0), shelf_y + 8.0 - 40.0), 38.0])
	tags.append("cannon")
	return true


## Fliegt die Kugel (Radius bis 44) frei bis ins Nest, ohne Decke und Dach zu treffen?
func _shot_ok(path: PackedVector2Array, target: Vector2, dir: Vector2, cave: Rect2, open_x: float, shelf_y: float, roof_y: float, nx0: float, nest_w: float) -> bool:
	var rr := 44.0
	var roof := Rect2(nx0, roof_y - 18.0, nest_w, 18.0)
	for pt in path:
		if (pt.x - target.x) * signf(dir.x) > 0.0:
			return true
		if pt.y - rr < cave.position.y + 2.0:
			return false # Decke
		if roof.grow(rr - 4.0).has_point(pt):
			return false # Dach
		if (pt.x - open_x) * signf(dir.x) > -rr and pt.y > shelf_y - rr + 6.0:
			return false # unter dem Nest durch oder an die Kante
	return false


## Flugbahn einer Kugel wie im Spiel (60 Schritte pro Sekunde).
func _flight(p0: Vector2, v0: Vector2, secs: float) -> PackedVector2Array:
	var pts := PackedVector2Array()
	var p := p0
	var v := v0
	var dt := 1.0 / 60.0
	for i in int(secs * 60.0):
		v += Vector2(0, GRAV) * dt
		v *= 1.0 - DAMP * dt
		p += v * dt
		pts.append(p)
	return pts


## Schussstaerke, mit der die Kugel durch target fliegt (-1: keine passt).
func _aim(mouth: Vector2, dir: Vector2, target: Vector2) -> float:
	var lo := 450.0
	var hi := 1800.0
	for it in 30:
		var mid := (lo + hi) * 0.5
		var y_at := 1e9
		for pt in _flight(mouth, dir * mid, 3.0):
			if (pt.x - target.x) * signf(dir.x) >= 0.0:
				y_at = pt.y
				break
		if y_at > target.y:
			lo = mid # zu tief: staerker
		else:
			hi = mid
	var power := (lo + hi) * 0.5
	if power > 1790.0 or power < 460.0:
		return -1.0
	return power


# --- Wippe: Hoehle mit Wippe, eine rote Kugel sitzt am unteren Ende -----------

func _m_seesaw(y0: float, y1: float) -> bool:
	var length := roundf(rng.randf_range(280, 340))
	var h := roundf(rng.randf_range(62, 72))
	var w := length + 110.0
	var cx := rng.randf_range(X0 + w * 0.5 + 4.0, X1 - w * 0.5 - 4.0)
	var cave := Rect2(cx - w * 0.5, y0 + 26.0, w, y1 - 6.0 - (y0 + 26.0))
	if cave.size.y < 230.0 or not _cave_ok(cave):
		return _m_spikes(y0, y1)
	_carve(cave)
	var floor_y := cave.end.y
	var pivot := Vector2(roundf(cx), floor_y - h)
	var t := _side() # dort ist das Brett unten
	var ang := 20.0 * t
	_stone(cx - 44.0, floor_y - 4.0, cx + 44.0, floor_y + 14.0)
	_add("seesaws", {"pos": pivot, "len": length, "max": 20.0, "angle": ang, "h": h})
	var sx := cx + t * (length * 0.5 - 50.0)
	var plank_top := pivot.y + (sx - cx) * tan(deg_to_rad(ang)) - 9.0
	slots.append([Vector2(sx, plank_top - 40.0), 34.0])
	tags.append("seesaw")
	return true


# --- Aufzug: Schacht an der Wand, oben eine Kammer mit roter Kugel -----------
## Die Kammer ist ringsum aus Stein und nur vom Schacht her offen: Der Aufzug
## kippt die Kugel hinein, sie rollt den leicht ansteigenden Boden hinauf zur
## roten Kugel (die ein kleiner Hoecker festhaelt) und danach zurueck in den Schacht.

func _m_lift(y0: float, y1: float) -> bool:
	var s := _side() # Seite des Schachts
	var w := 150.0
	var x := X0 + 8.0 + w * 0.5 + rng.randf_range(0, 30) if s < 0 else X1 - 8.0 - w * 0.5 - rng.randf_range(0, 30)
	x = roundf(x)
	var top := roundf(y0 + rng.randf_range(160, 190))
	var bottom := y1 - 8.0
	var dir := -s # dorthin kippt er aus
	var shaft := Rect2(x - w * 0.5 - 6.0, top - 150.0, w + 12.0, bottom + 8.0 - (top - 150.0))
	var edge := x + dir * (w * 0.5 + 6.0)
	var depth := rng.randf_range(135, 160)
	var pocket := Rect2(minf(edge, edge + dir * depth), top - 120.0, depth, 136.0)
	if top - 172.0 < 300.0 or not _cave_ok(shaft) or not _cave_ok(pocket.grow_individual(0, 0, 22, 0) if dir > 0 else pocket.grow_individual(22, 0, 0, 0)):
		return _m_spikes(y0, y1)
	_carve(shaft)
	_carve(pocket)
	# Deckel ueber dem Schacht, Dach, Endwand und Boden der Kammer
	_stone(x - w * 0.5 - 22.0, top - 172.0, x + w * 0.5 + 22.0, top - 150.0)
	var far := edge + dir * depth
	_stone(minf(edge, far + dir * 20.0), top - 138.0, maxf(edge, far + dir * 20.0), top - 120.0)
	_stone(far, top - 138.0, far + dir * 20.0, top + 30.0)
	var rise := depth * 0.085 # Boden steigt nach aussen an (etwa 5 Grad)
	var p_in := Vector2(edge, top - 4.0)
	var p_out := Vector2(far, top - 4.0 - rise)
	d["stones"].append([p_in, p_out, p_out + Vector2(0, 22), p_in + Vector2(0, 22)].map(func(v): return v.round()))
	# Hoecker, der die rote Kugel am Ende festhaelt (auch wenn man kippt);
	# die gruene Kugel kommt trotzdem an sie heran
	var r_max := 30.0
	var hx := far - dir * (r_max * 2.0 + 10.0)
	var hy := top - 4.0 - rise * absf(hx - edge) / depth
	d["stones"].append([Vector2(hx - 10.0, hy + 2.0), Vector2(hx, hy - 18.0), Vector2(hx + 10.0, hy + 2.0)].map(func(v): return v.round()))
	if bottom < 1231.0:
		_stone(x - w * 0.5 - 8.0, bottom + 8.0, x + w * 0.5 + 8.0, bottom + 26.0)
	_add("lifts", {"x": x, "top": top, "bottom": bottom, "w": w, "dir": dir, "phase": snappedf(rng.randf(), 0.01)})
	var sx := far - dir * (r_max + 2.0)
	slots.append([Vector2(sx, top - 4.0 - rise * absf(sx - edge) / depth - r_max - 2.0), r_max])
	tags.append("lift")
	return true
