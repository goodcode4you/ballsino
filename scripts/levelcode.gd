extends RefCounted
## Ein ganzes Level als kurzer Text, zum Verschicken zum Beispiel per WhatsApp.
##
## Der Code besteht aus "BLSN" und danach nur aus Ziffern und Buchstaben. So
## macht kein Programm daraus einen Link oder kursive Schrift, und er darf
## mitten in einer Nachricht stehen. Darin stecken: Version (4 Bit), Laenge in
## Bytes (10 Bit), Pruefsumme (16 Bit) und der Inhalt.
##
## ARTEN nur hinten ergaenzen, nie umordnen oder aendern: sonst lassen sich
## schon verschickte Codes nicht mehr lesen (tools/test_levelcode.gd prueft das).

const PREFIX := "BLSN"
const VERSION := 1
const ZEICHEN := "0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz"
const MAX_BYTES := 1023
const MAX_NAME := 24 # Zeichen
const MAX_JE_ART := 63
const MAX_DINGE := 200
const SAND := Rect2(20, 300, 680, 940) # so liegt der Sand in eigenen Levels

## Je Art: Schluessel im Level und die Felder [Name, Sorte, ...].
##   p = Punkt, v = Verschiebung, r = Rechteck, q = Vieleck (Rechteck ist kuerzer)
##   n / i = Zahl (Komma / ganz): uebliche Werte, sonst Bits, kleinster Wert, Schritt
## null bei den ueblichen Werten heisst: das Feld fehlt im Level.
const ARTEN := [
	["stones", [["", "q"]]],
	["ice", [["", "q"]]],
	["greens", [["pos", "p"], ["r", "n", [22.0, 32.0, 46.0], 10, 0.0, 0.1]]],
	["spikes", [["pos", "p"], ["r", "n", [16.0], 10, 0.0, 0.1]]],
	["lasers", [["a", "p"], ["b", "p"], ["on", "n", [1.5, 0.0, null], 10, 0.0, 0.01],
		["off", "n", [1.5, 0.0, null], 10, 0.0, 0.01], ["phase", "n", [0.0, null], 10, 0.0, 0.01],
		["move", "v", [null]], ["period", "n", [null], 10, 0.0, 0.01]]],
	["bees", [["pos", "p"], ["speed", "n", [80.0], 10, 0.0, 0.25], ["sight", "n", [null], 9, 0.0, 1.0]]],
	["boulders", [["pos", "p"], ["r", "n", [46.0], 10, 0.0, 0.1]]],
	["magnets", [["pos", "p"], ["r", "n", [230.0], 10, 0.0, 1.0], ["strength", "n", [650.0], 12, 0.0, 1.0]]],
	["cannons", [["pos", "p"], ["angle", "n", [40.0, -40.0], 8, -128.0, 1.0], ["power", "n", [1000.0], 12, 0.0, 1.0]]],
	["bricks", [["", "r"]]],
	["bombs", [["pos", "p"]]],
	["bubbles", [["pos", "p"]]],
	["springs", [["pos", "p"], ["angle", "n", [0.0, null], 8, -128.0, 1.0], ["power", "n", [null], 12, 0.0, 1.0]]],
	["portals", [["a", "p"], ["b", "p"]]],
	["thorns", [["a", "p"], ["b", "p"]]],
	["fans", [["pos", "p"], ["angle", "n", [0.0, 90.0, -90.0], 8, -128.0, 1.0],
		["length", "n", [600.0], 11, 0.0, 1.0], ["strength", "n", [1900.0], 12, 0.0, 1.0]]],
	["carousels", [["pos", "p"], ["r", "n", [170.0], 10, 0.0, 1.0], ["speed", "n", [25.0], 8, -128.0, 1.0],
		["spokes", "i", [4], 3, 0.0, 1.0], ["angle", "n", [null], 9, -256.0, 1.0]]],
	["windmills", [["pos", "p"], ["r", "n", [130.0], 10, 0.0, 1.0], ["spokes", "i", [4], 3, 0.0, 1.0],
		["angle", "n", [null], 9, -256.0, 1.0]]],
	["floor_holes", [["x", "i", [], 10, 0.0, 1.0], ["w", "i", [], 10, 0.0, 1.0]]],
	["switches", [["pos", "p"], ["door", "r"]]],
	["belts", [["a", "p"], ["b", "p"], ["speed", "n", [160.0], 10, -512.0, 1.0]]],
	["seesaws", [["pos", "p"], ["len", "n", [], 10, 0.0, 1.0], ["h", "n", [], 8, 0.0, 1.0],
		["max", "n", [20.0], 7, 0.0, 1.0], ["angle", "n", [20.0, -20.0, 0.0], 8, -128.0, 1.0]]],
	["lifts", [["x", "n", [], 10, 0.0, 1.0], ["top", "n", [], 11, 0.0, 1.0], ["bottom", "n", [], 11, 0.0, 1.0],
		["w", "n", [150.0], 10, 0.0, 1.0], ["dir", "i", [-1, 1], 2, -1.0, 1.0], ["phase", "n", [0.0], 10, 0.0, 0.01]]],
]

const HELD_R := ["r", "n", [36.0], 10, 0.0, 0.1]
## Kleinere Werte ergaeben Unsinn (oder eine Teilung durch null)
const MINDESTENS := {"spokes": 2.0, "period": 0.5, "w": 20.0, "len": 60.0, "h": 20.0}


# ---------------------------------------------------------------- Schreiben

## Level -> Code. "look" (0..15) ist das Aussehen (Welt). Leer, wenn das Level
## zu gross ist.
static func encode(level: Dictionary, title := "") -> String:
	var w := Bits.new()
	w.put(int(level.get("look", 0)), 4)
	var tb := clean_name(title).to_utf8_buffer()
	w.put(tb.size(), 7)
	for b in tb:
		w.put(b, 8)
	w.point(level["hero"]["pos"])
	_put_number(w, HELD_R, level["hero"].get("r", 36.0))
	var dough: Array = level.get("dough", [SAND])
	var normal := dough.size() == 1 and Rect2(dough[0]).is_equal_approx(SAND)
	w.put(0 if normal else 1, 1)
	if not normal:
		w.put(mini(dough.size(), MAX_JE_ART), 6)
		for i in mini(dough.size(), MAX_JE_ART):
			w.rect(dough[i])
	var used: Array = []
	for id in ARTEN.size():
		var list: Array = level.get(ARTEN[id][0], [])
		if list.size() > MAX_JE_ART:
			return ""
		if not list.is_empty():
			used.append(id)
	w.put(used.size(), 6)
	for id in used:
		var list: Array = level[ARTEN[id][0]]
		w.put(id, 6)
		w.put(list.size(), 6)
		for item in list:
			for f in ARTEN[id][1]:
				_put_field(w, f, item if f[0] == "" else item.get(f[0]))
	var body := w.to_bytes()
	if body.size() > MAX_BYTES:
		return ""
	var head := Bits.new()
	head.put(VERSION, 4)
	head.put(body.size(), 10)
	head.put(_crc(body), 16)
	for b in body:
		head.put(b, 8)
	return PREFIX + _to_text(head.data)


static func _put_field(w: Bits, f: Array, v) -> void:
	match f[1]:
		"p":
			w.point(v)
		"r":
			w.rect(v)
		"v":
			if v == null:
				w.put(0, 1)
			else:
				w.put(1, 1)
				w.put(clampi(roundi(v.x) + 512, 0, 1023), 10)
				w.put(clampi(roundi(v.y) + 512, 0, 1023), 10)
		"q":
			var r := _as_rect(v)
			w.put(1 if r.has_area() else 0, 1)
			if r.has_area():
				w.rect(r)
			else:
				w.put(clampi(v.size() - 3, 0, 7), 3)
				for i in mini(v.size(), 10):
					w.point(v[i])
		_:
			_put_number(w, f, v)


static func _put_number(w: Bits, f: Array, v) -> void:
	var common: Array = f[2]
	var n := _index_bits(common.size())
	for i in common.size():
		var c = common[i]
		if (c == null and v == null) or (c != null and v != null and absf(float(c) - float(v)) < 0.0001):
			w.put(i, n)
			return
	w.put(common.size(), n)
	var raw := roundi((float(v if v != null else 0.0) - f[4]) / f[5])
	w.put(clampi(raw, 0, (1 << int(f[3])) - 1), f[3])


# ---------------------------------------------------------------- Lesen

## Sucht in einem beliebigen Text (ganze Nachricht) nach einem Code. Antwort:
## {"level": ..., "name": ...} oder {"error": "kein" | "kaputt" | "neuer"}.
static func decode(text: String) -> Dictionary:
	var error := "kein"
	var at := text.find(PREFIX)
	while at >= 0:
		var res := _decode_at(text, at + PREFIX.length())
		if not res.has("error"):
			return res
		if error != "neuer" and res["error"] != "kein":
			error = res["error"]
		at = text.find(PREFIX, at + 1)
	return {"error": error}


static func _decode_at(text: String, from: int) -> Dictionary:
	# Zeilenumbrueche und Leerzeichen im Code stoeren nicht
	var r := Bits.new()
	var need := 30 # Kopf: Version, Laenge, Pruefsumme
	var i := from
	while r.data.size() < need and i < text.length():
		var ch := text[i]
		i += 1
		var v := ZEICHEN.find(ch)
		if v < 0:
			if ch.strip_edges() == "" or ch.unicode_at(0) in [0xAD, 0x200B, 0x200C, 0x200D, 0x2060, 0xFEFF]:
				continue
			break
		if v < 60:
			r.put(v, 6)
		else: # die letzten beiden Zeichen stehen fuer nur 5 Bit
			r.put(30 if v == 60 else 31, 5)
		if need == 30 and r.data.size() >= 30:
			if r.get_int(4) > VERSION:
				return {"error": "neuer"}
			need = 30 + r.get_int(10) * 8
	if r.data.size() < 30:
		return {"error": "kein" if r.data.size() < 12 else "kaputt"}
	if r.data.size() < need:
		return {"error": "kaputt"}
	r.at = 14
	var crc := r.get_int(16)
	var body := PackedByteArray()
	for k in (need - 30) / 8:
		body.append(r.get_int(8))
	if _crc(body) != crc:
		return {"error": "kaputt"}
	return _read_body(body)


static func _read_body(body: PackedByteArray) -> Dictionary:
	var r := Bits.new()
	for b in body:
		r.put(b, 8)
	var level := {"hint": "Mein Level!", "dough_color": Color(1, 1, 1), "stones": [], "greens": []}
	var look := r.get_int(4)
	if look > 0:
		level["look"] = look
	var tb := PackedByteArray()
	for k in r.get_int(7):
		tb.append(r.get_int(8))
	var title := clean_name(tb.get_string_from_utf8())
	level["hero"] = {"pos": r.get_point(), "r": _get_number(r, HELD_R)}
	level["dough"] = [SAND]
	if r.get_int(1) == 1:
		level["dough"] = []
		for k in r.get_int(6):
			level["dough"].append(r.get_rect())
	for k in r.get_int(6):
		var id := r.get_int(6)
		if r.failed:
			return {"error": "kaputt"}
		if id >= ARTEN.size():
			return {"error": "neuer"} # ein Bauteil, das es hier noch nicht gibt
		var list: Array = []
		for j in r.get_int(6):
			var item = {}
			for f in ARTEN[id][1]:
				var v = _get_field(r, f)
				if f[0] == "":
					item = v
				elif v != null:
					item[f[0]] = v
			list.append(item)
		level[ARTEN[id][0]] = list
	if r.failed or not is_sound(level):
		return {"error": "kaputt"}
	return {"level": level, "name": title}


static func _get_field(r: Bits, f: Array):
	match f[1]:
		"p":
			return r.get_point()
		"r":
			return r.get_rect()
		"v":
			if r.get_int(1) == 0:
				return null
			return Vector2(r.get_int(10) - 512, r.get_int(10) - 512)
		"q":
			if r.get_int(1) == 1:
				return rect_poly(r.get_rect())
			var pts: Array = []
			for k in r.get_int(3) + 3:
				pts.append(r.get_point())
			return pts
	return _get_number(r, f)


static func _get_number(r: Bits, f: Array):
	var common: Array = f[2]
	var i := r.get_int(_index_bits(common.size()))
	if i < common.size():
		return common[i]
	if i > common.size():
		r.failed = true
		return 0
	var v: float = f[4] + r.get_int(f[3]) * f[5]
	return int(v) if f[1] == "i" else snappedf(v, f[5])


## Passt der Inhalt ins Spielfeld? Ein Code kommt von aussen, darum wird alles
## geprueft, bevor das Spiel daraus ein Level baut.
static func is_sound(level: Dictionary) -> bool:
	if not level.has("hero") or level["greens"].is_empty():
		return false
	if not _in_field(level["hero"]["pos"]) or not _r_ok(level["hero"]["r"]):
		return false
	if level["dough"].is_empty() or level["dough"].size() > 40:
		return false
	for d in level["dough"]:
		if not _rect_ok(d):
			return false
	var things := 0
	for a in ARTEN:
		for item in level.get(a[0], []):
			things += 1
			for f in a[1]:
				var v = item if f[0] == "" else item.get(f[0])
				match f[1]:
					"p":
						if not _in_field(v):
							return false
					"r":
						if not _rect_ok(v):
							return false
					"q":
						for p in v:
							if not _in_field(p):
								return false
						if Geometry2D.triangulate_polygon(PackedVector2Array(v)).is_empty():
							return false
				if f[0] == "r" and not _r_ok(v, 400.0 if a[0] in ["magnets", "carousels", "windmills"] else 110.0):
					return false
				if v != null and MINDESTENS.has(f[0]) and v < MINDESTENS[f[0]]:
					return false
			if item is Dictionary and item.has("a") and item.has("b") and Vector2(item["a"]).distance_to(item["b"]) < 8.0:
				return false
	return things <= MAX_DINGE


## Steine duerfen ein wenig in die Wand hineinragen.
static func _in_field(p: Vector2) -> bool:
	return p.x <= 760.0 and p.y <= 1300.0


static func _r_ok(r: float, most := 110.0) -> bool:
	return r >= 6.0 and r <= most


static func _rect_ok(r: Rect2) -> bool:
	return r.size.x >= 4.0 and r.size.y >= 4.0 and _in_field(r.end)


# ---------------------------------------------------------------- Hilfen

static func rect_poly(r: Rect2) -> Array:
	return [r.position, Vector2(r.end.x, r.position.y), r.end, Vector2(r.position.x, r.end.y)]


## Rechteck, falls das Vieleck genau eines ist (sonst leer).
static func _as_rect(poly) -> Rect2:
	if poly.size() != 4:
		return Rect2()
	var r := Rect2(poly[0], Vector2(poly[2]) - Vector2(poly[0]))
	if r.size.x < 1.0 or r.size.y < 1.0:
		return Rect2()
	var want := rect_poly(r)
	for i in 4:
		if not Vector2(poly[i]).is_equal_approx(want[i]):
			return Rect2()
	return r


## Name ohne Zeilenumbrueche und Steuerzeichen, nicht zu lang.
static func clean_name(s: String) -> String:
	var out := ""
	for ch in s.strip_edges():
		if ch.unicode_at(0) >= 32 and ch.unicode_at(0) != 127:
			out += ch
	return out.left(MAX_NAME).strip_edges()


static func _index_bits(n: int) -> int:
	return 0 if n == 0 else (1 if n == 1 else 2)


static func _crc(bytes: PackedByteArray) -> int:
	var c := 0xFFFF
	for b in bytes:
		c ^= b << 8
		for k in 8:
			c = ((c << 1) ^ 0x1021) & 0xFFFF if c & 0x8000 else (c << 1) & 0xFFFF
	return c


## Bits -> Ziffern und Buchstaben. 62 Zeichen reichen nicht ganz fuer 6 Bit,
## darum stehen die letzten beiden fuer die 5-Bit-Folgen 11110 und 11111.
static func _to_text(bits: PackedByteArray) -> String:
	var out := ""
	var i := 0
	while i < bits.size():
		var v := 0
		for k in 6:
			v = (v << 1) | (bits[i + k] if i + k < bits.size() else 0)
		if v >= 60:
			out += ZEICHEN[60 if v < 62 else 61]
			i += 5
		else:
			out += ZEICHEN[v]
			i += 6
	return out


## Reihe von Bits zum Schreiben (put) und Lesen (get_int).
class Bits:
	var data := PackedByteArray()
	var at := 0
	var failed := false # ueber das Ende hinaus gelesen

	func put(v: int, n: int) -> void:
		for k in range(n - 1, -1, -1):
			data.append((v >> k) & 1)

	func point(p: Vector2) -> void:
		put(clampi(roundi(p.x), 0, 1023), 10)
		put(clampi(roundi(p.y), 0, 2047), 11)

	func rect(r: Rect2) -> void:
		point(r.position)
		point(r.size)

	func get_int(n: int) -> int:
		if at + n > data.size():
			failed = true
			at = data.size()
			return 0
		var v := 0
		for k in n:
			v = (v << 1) | data[at + k]
		at += n
		return v

	func get_point() -> Vector2:
		var x := get_int(10)
		return Vector2(x, get_int(11))

	func get_rect() -> Rect2:
		var p := get_point()
		return Rect2(p, get_point())

	func to_bytes() -> PackedByteArray:
		var out := PackedByteArray()
		for i in range(0, data.size(), 8):
			var v := 0
			for k in 8:
				v = (v << 1) | (data[i + k] if i + k < data.size() else 0)
			out.append(v)
		return out
