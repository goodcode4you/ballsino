extends RefCounted
## Baukasten fuer Levels mit den neuen Elementen (Eis, Magnet, Wolke, Schalter
## mit Tuer), gemischt mit bekannten Gefahren. Das Spielfeld wird in drei Baender
## geteilt; jedes bekommt einen zufaelligen Baustein. Gleicher Startwert ergibt
## immer dasselbe Level. Benutzt von tools/levelgen6.gd (Levels 401-500) und
## vom Tageslevel im Spiel.

const X0 := 20.0
const X1 := 700.0
const BANDS := [[340.0, 620.0], [620.0, 920.0], [920.0, 1240.0]]
const GROWTH := 0.45

var rng := RandomNumberGenerator.new()
var d: Dictionary # Level, das gerade gebaut wird
var slots: Array # Plaetze fuer rote Kugeln [Vector2, max_r]
var blocked: Array # belegte Kreise [Vector2, r]
var door_waiting: Array # Tueren ohne Schalter
var tags: Array # neue Elemente im Level (fuer den Hinweis)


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
	d = {"dough_color": Color(1, 1, 1), "stones": [], "greens": []}
	slots = []
	blocked = []
	door_waiting = []
	tags = []
	var hero_x := rng.randf_range(120, 600)
	d["hero"] = {"pos": Vector2(roundf(hero_x), 270), "r": 36.0}
	blocked.append([Vector2(hero_x, 300), 70.0])
	# Mindestens ein neues Element: das erste Band oder ein zufaelliges
	var new_mods := ["ice_ramp", "ice_floor", "cloud", "magnet", "door"]
	var old_mods := ["shelves", "spikes", "laser", "bee", "boulder_switch", "shelves"]
	var main_band := rng.randi_range(0, 2)
	var mods: Array = []
	for b in 3:
		if b == main_band or rng.randf() < 0.45:
			mods.append(new_mods[rng.randi_range(0, new_mods.size() - 1)])
		else:
			mods.append(old_mods[rng.randi_range(0, old_mods.size() - 1)])
	for b in 3:
		var band: Array = BANDS[b]
		if not call("_m_" + mods[b], band[0], band[1]):
			return null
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
	slots.sort_custom(func(a, b): return a[2] < b[2])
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
	if not d.has("dough"):
		d["dough"] = [Rect2(20, 300, 680, 940)]
	return d


func _hint() -> String:
	if "door" in tags:
		return ["Drück den Schalter!", "Schalter öffnet die Tür!", "Erst der Schalter!"][rng.randi_range(0, 2)]
	if "magnet" in tags:
		return ["Der Magnet zieht!", "Vorsicht, Magnet!"][rng.randi_range(0, 1)]
	if "cloud" in tags:
		return ["In der Wolke schwebst du!", "Ab in die Wolke!"][rng.randi_range(0, 1)]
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
	for wa in d.get("clouds", []):
		if wa.grow(r * 0.5).has_point(p) and not wa.has_point(p):
			return false
	for l in d.get("lasers", []):
		if Geometry2D.get_closest_point_to_segment(p, l["a"], l["b"]).distance_to(p) < r + 14.0:
			return false
	return true


func _in_sand(p: Vector2, _r: float) -> bool:
	for wa in d.get("clouds", []):
		if wa.has_point(p):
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


## Wolke in einer Hoehle im Sand: man schwebt langsam und kann steuern.
func _m_cloud(y0: float, y1: float) -> bool:
	if d.has("clouds"):
		return _m_spikes(y0, y1)
	var w := rng.randf_range(260, 460)
	var x := rng.randf_range(X0, X1 - w)
	var h := rng.randf_range(170, minf(260, y1 - y0 - 30))
	var y := y1 - h
	var rect := Rect2(roundf(x), roundf(y), roundf(w), roundf(h))
	if rect.end.y > 1240.0:
		rect.size.y = 1240.0 - rect.position.y
	d["clouds"] = [rect]
	# Sand um die Wolke herum, die Wolke selbst ist frei
	d["dough"] = _subtract(Rect2(20, 300, 680, 940), rect)
	_block(rect.get_center(), 0.0)
	slots.append([Vector2(rect.position.x + rect.size.x * rng.randf_range(0.25, 0.75), rect.end.y - 50), 46.0])
	# Stacheln am Boden unter der Wolke
	if rng.randf() < 0.75:
		var sp := Vector2(rect.position.x + rect.size.x * rng.randf_range(0.15, 0.85), rect.end.y - 18)
		if not d.has("spikes"):
			d["spikes"] = []
		if absf(sp.x - slots[-1][0].x) > 90:
			d["spikes"].append({"pos": sp.round(), "r": 16.0})
			_block(sp, 40.0)
	blocked.append([rect.get_center(), 0.0])
	tags.append("cloud")
	return true


func _subtract(full: Rect2, hole: Rect2) -> Array:
	var out: Array = []
	if hole.position.y > full.position.y:
		out.append(Rect2(full.position.x, full.position.y, full.size.x, hole.position.y - full.position.y))
	if hole.end.y < full.end.y:
		out.append(Rect2(full.position.x, hole.end.y, full.size.x, full.end.y - hole.end.y))
	if hole.position.x > full.position.x:
		out.append(Rect2(full.position.x, hole.position.y, hole.position.x - full.position.x, hole.size.y))
	if hole.end.x < full.end.x:
		out.append(Rect2(hole.end.x, hole.position.y, full.end.x - hole.end.x, hole.size.y))
	return out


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
