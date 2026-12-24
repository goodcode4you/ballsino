extends Node2D
## Zubehoer fuer die gruene Kugel (Huete, Brille, Krone ...).
## Gezeichnet in Bildkoordinaten des Kugel-Sprites (128 x 128, Mitte = 0,0),
## damit es sich mit dem Gesicht mitverformt. Augen bei (-25,-11) und (25,-11),
## Oberkante der Kugel bei etwa y = -62.

## Reihenfolge = Freischalt-Reihenfolge. need = so viele geschaffte Level.
const ALL := [
	{"id": "", "name": "Ohne", "need": 0},
	{"id": "schleife", "name": "Schleife", "need": 5},
	{"id": "partyhut", "name": "Partyhut", "need": 15},
	{"id": "brille", "name": "Sonnenbrille", "need": 30},
	{"id": "blume", "name": "Blume", "need": 50},
	{"id": "zylinder", "name": "Zylinder", "need": 80},
	{"id": "kopfhoerer", "name": "Kopfhörer", "need": 120},
	{"id": "krone", "name": "Krone", "need": 170},
	{"id": "wikinger", "name": "Wikingerhelm", "need": 230},
	{"id": "zauberhut", "name": "Zauberhut", "need": 300},
	{"id": "heiligenschein", "name": "Heiligenschein", "need": 500},
	# nur mit Tageslevels: days = so viele geschaffte Tageslevel
	{"id": "sternchen", "name": "Sternchen", "need": 0, "days": 1},
	{"id": "propeller", "name": "Propeller", "need": 0, "days": 5},
	{"id": "regenbogen", "name": "Regenbogen", "need": 0, "days": 10},
]

var kind := "":
	set(v):
		kind = v
		queue_redraw()
var _t := 0.0


static func need_for(id: String) -> int:
	for h in ALL:
		if h["id"] == id:
			return h["need"]
	return 0


static func days_for(id: String) -> int:
	for h in ALL:
		if h["id"] == id:
			return h.get("days", 0)
	return 0


static func name_for(id: String) -> String:
	for h in ALL:
		if h["id"] == id:
			return h["name"]
	return ""


func _process(delta: float) -> void:
	if kind in ["heiligenschein", "zauberhut", "sternchen", "propeller"]:
		_t += delta
		queue_redraw()


func _ellipse(c: Vector2, rx: float, ry: float, col: Color) -> void:
	draw_set_transform(c, 0.0, Vector2(1.0, ry / rx))
	draw_circle(Vector2.ZERO, rx, col)
	draw_set_transform(Vector2.ZERO, 0.0, Vector2.ONE)


func _ellipse_ring(c: Vector2, rx: float, ry: float, w: float, col: Color) -> void:
	var pts := PackedVector2Array()
	for i in 41:
		var a := TAU * i / 40.0
		pts.append(c + Vector2(cos(a) * rx, sin(a) * ry))
	draw_polyline(pts, col, w, true)


func _star(c: Vector2, r: float, col: Color) -> void:
	var pts := PackedVector2Array()
	for i in 10:
		var a := -PI / 2.0 + TAU * i / 10.0
		var rr := r if i % 2 == 0 else r * 0.45
		pts.append(c + Vector2(cos(a), sin(a)) * rr)
	draw_colored_polygon(pts, col)


func _draw() -> void:
	_draw_extra()
	match kind:
		"schleife":
			var c := Vector2(30, -52)
			var pink := Color(1.0, 0.36, 0.62)
			var dark := Color(0.8, 0.18, 0.45)
			draw_colored_polygon(PackedVector2Array([c, c + Vector2(-26, -16), c + Vector2(-24, 14)]), pink)
			draw_colored_polygon(PackedVector2Array([c, c + Vector2(26, -14), c + Vector2(22, 16)]), pink)
			draw_polyline(PackedVector2Array([c, c + Vector2(-26, -16), c + Vector2(-24, 14), c]), dark, 3.0, true)
			draw_polyline(PackedVector2Array([c, c + Vector2(26, -14), c + Vector2(22, 16), c]), dark, 3.0, true)
			draw_circle(c, 8.0, dark)
			draw_circle(c + Vector2(-2, -2), 4.0, pink)
		"partyhut":
			var base_l := Vector2(-24, -50)
			var base_r := Vector2(24, -54)
			var tip := Vector2(8, -118)
			draw_colored_polygon(PackedVector2Array([base_l, base_r, tip]), Color(0.2, 0.6, 1.0))
			# Streifen
			for i in 3:
				var f0 := 0.2 + i * 0.25
				var f1 := f0 + 0.11
				draw_colored_polygon(PackedVector2Array([
					base_l.lerp(tip, f0), base_r.lerp(tip, f0), base_r.lerp(tip, f1), base_l.lerp(tip, f1)]),
					Color(1.0, 0.85, 0.2))
			draw_polyline(PackedVector2Array([base_l, tip, base_r]), Color(0.1, 0.35, 0.7), 3.0, true)
			draw_circle(tip, 9.0, Color(1.0, 0.3, 0.4))
			draw_circle(tip + Vector2(-3, -3), 3.5, Color(1.0, 0.7, 0.75))
		"brille":
			var dark := Color(0.08, 0.08, 0.12)
			for e in [Vector2(-25, -11), Vector2(25, -11)]:
				draw_circle(e, 18.0, dark)
				draw_circle(e + Vector2(-6, -7), 5.0, Color(1, 1, 1, 0.45))
			draw_line(Vector2(-8, -14), Vector2(8, -14), dark, 5.0, true)
			draw_line(Vector2(-42, -14), Vector2(-57, -20), dark, 5.0, true)
			draw_line(Vector2(42, -14), Vector2(57, -20), dark, 5.0, true)
		"blume":
			var c := Vector2(-32, -50)
			draw_colored_polygon(PackedVector2Array([c + Vector2(6, 4), c + Vector2(30, -2), c + Vector2(14, 14)]), Color(0.2, 0.55, 0.15))
			for i in 5:
				var a := TAU * i / 5.0 - PI / 2.0
				draw_circle(c + Vector2(cos(a), sin(a)) * 12.0, 10.0, Color(1.0, 0.55, 0.8))
			draw_circle(c, 8.0, Color(1.0, 0.85, 0.2))
			draw_circle(c + Vector2(-2, -2), 3.0, Color(1.0, 0.95, 0.6))
		"zylinder":
			var black := Color(0.1, 0.1, 0.12)
			draw_colored_polygon(PackedVector2Array([Vector2(-27, -56), Vector2(27, -58), Vector2(25, -116), Vector2(-25, -114)]), black)
			draw_colored_polygon(PackedVector2Array([Vector2(-27, -56), Vector2(27, -58), Vector2(27, -70), Vector2(-27, -68)]), Color(0.85, 0.1, 0.15))
			_ellipse(Vector2(0, -56), 44.0, 9.0, black)
			draw_line(Vector2(-18, -110), Vector2(-18, -76), Color(1, 1, 1, 0.18), 5.0)
		"kopfhoerer":
			var band := Color(0.25, 0.25, 0.3)
			draw_arc(Vector2(0, -6), 64.0, PI * 1.08, PI * 1.92, 32, band, 9.0, true)
			for sx in [-1.0, 1.0]:
				var c := Vector2(sx * 60.0, -4)
				_ellipse(c, 13.0, 22.0, Color(0.95, 0.3, 0.3))
				_ellipse(c + Vector2(sx * 2.0, 0), 7.0, 14.0, Color(0.7, 0.12, 0.15))
		"krone":
			var gold := Color(1.0, 0.8, 0.15)
			var pts := PackedVector2Array([Vector2(-34, -50), Vector2(-38, -98), Vector2(-20, -74), Vector2(0, -106),
				Vector2(20, -74), Vector2(38, -98), Vector2(34, -50)])
			draw_colored_polygon(pts, gold)
			pts.append(pts[0])
			draw_polyline(pts, Color(0.75, 0.5, 0.05), 3.0, true)
			draw_circle(Vector2(0, -64), 6.0, Color(0.9, 0.1, 0.2))
			draw_circle(Vector2(-22, -60), 4.5, Color(0.2, 0.5, 1.0))
			draw_circle(Vector2(22, -60), 4.5, Color(0.2, 0.5, 1.0))
			for p in [Vector2(-38, -98), Vector2(0, -106), Vector2(38, -98)]:
				draw_circle(p, 5.0, gold)
		"wikinger":
			var horn := Color(0.98, 0.93, 0.8)
			var horn_d := Color(0.75, 0.68, 0.5)
			for sx in [-1.0, 1.0]:
				var h := PackedVector2Array([Vector2(sx * 38, -56), Vector2(sx * 62, -76), Vector2(sx * 70, -112),
					Vector2(sx * 52, -82), Vector2(sx * 30, -70)])
				draw_colored_polygon(h, horn)
				h.append(h[0])
				draw_polyline(h, horn_d, 3.0, true)
			draw_colored_polygon(_half_dome(Vector2(0, -44), 46.0, 40.0), Color(0.62, 0.64, 0.7))
			draw_line(Vector2(-46, -46), Vector2(46, -46), Color(0.45, 0.4, 0.3), 9.0)
			for x in [-30, -10, 10, 30]:
				draw_circle(Vector2(x, -46), 2.5, Color(0.85, 0.8, 0.6))
		"zauberhut":
			var blue := Color(0.25, 0.2, 0.7)
			draw_colored_polygon(PackedVector2Array([Vector2(-30, -56), Vector2(30, -58), Vector2(18, -100), Vector2(-6, -132)]), blue)
			_ellipse(Vector2(0, -56), 50.0, 10.0, blue.darkened(0.15))
			var tw := 0.75 + 0.25 * sin(_t * 4.0)
			_star(Vector2(2, -82), 9.0 * tw, Color(1.0, 0.9, 0.3))
			_star(Vector2(-12, -104), 6.0, Color(1.0, 0.9, 0.3))
			_star(Vector2(14, -66), 5.0, Color(1.0, 0.95, 0.6))
		"schlafmuetze": # nur im Schlafbild (schlaf.gd)
			var blue := Color(0.32, 0.42, 0.86)
			var edge := [Vector2(-47, -40), Vector2(-42, -66), Vector2(-22, -89), Vector2(8, -98), Vector2(40, -91), Vector2(65, -69), Vector2(78, -36)]
			var under := [Vector2(78, -36), Vector2(64, -54), Vector2(47, -60), Vector2(47, -40)]
			var cap := PackedVector2Array()
			for part in [edge, under]: # Punkte weich verbinden
				for i in part.size() - 1:
					for k in 6:
						cap.append(part[i].cubic_interpolate(part[i + 1], part[maxi(i - 1, 0)], part[mini(i + 2, part.size() - 1)], k / 6.0))
			draw_colored_polygon(cap, blue)
			for k in 3: # helle Streifen
				var x := -24.0 + k * 26.0
				draw_line(Vector2(x, -50), Vector2(x + 12.0, -88 + absf(k - 1.0) * 8.0), Color(0.72, 0.8, 1.0), 7.0, true)
			_star(Vector2(78, -34), 15.0, Color(1.0, 0.88, 0.4))
			for k in 9: # flauschiger Rand
				draw_circle(Vector2(-46.0 + k * 11.5, -41.0 - 9.0 * sin(PI * k / 8.0)), 10.0, Color(0.97, 0.98, 1.0))
		"heiligenschein":
			var a := 0.65 + 0.25 * sin(_t * 3.0)
			_ellipse_ring(Vector2(0, -84), 34.0, 10.0, 14.0, Color(1.0, 0.95, 0.5, a * 0.35))
			_ellipse_ring(Vector2(0, -84), 34.0, 10.0, 6.0, Color(1.0, 0.85, 0.2, 1.0))


func _draw_extra() -> void:
	match kind:
		"sternchen":
			for i in 3:
				var a := _t * 2.0 + TAU * i / 3.0
				var p := Vector2(cos(a) * 46.0, -78.0 + sin(a) * 12.0)
				_star(p, 10.0, Color(1.0, 0.85, 0.2))
		"propeller":
			draw_colored_polygon(_half_dome(Vector2(0, -50), 40.0, 26.0), Color(0.2, 0.55, 1.0))
			draw_colored_polygon(PackedVector2Array([Vector2(-40, -50), Vector2(40, -50), Vector2(52, -44), Vector2(-4, -44)]), Color(1.0, 0.3, 0.3))
			draw_line(Vector2(0, -76), Vector2(0, -88), Color(0.3, 0.3, 0.35), 4.0)
			var w := 40.0 * cos(_t * 14.0)
			draw_line(Vector2(-w, -90), Vector2(w, -90), Color(1.0, 0.85, 0.2), 8.0, true)
			draw_circle(Vector2(0, -90), 5.0, Color(0.9, 0.2, 0.25))
		"regenbogen":
			var cols := [Color(0.95, 0.2, 0.2), Color(1.0, 0.6, 0.1), Color(1.0, 0.9, 0.2), Color(0.3, 0.8, 0.3), Color(0.2, 0.5, 1.0), Color(0.55, 0.3, 0.9)]
			for i in cols.size():
				draw_arc(Vector2(0, -30), 74.0 - i * 6.0, PI * 1.1, PI * 1.9, 32, cols[i], 6.0, true)


func _half_dome(c: Vector2, rx: float, ry: float) -> PackedVector2Array:
	var pts := PackedVector2Array()
	for i in 21:
		var a := PI + PI * i / 20.0
		pts.append(c + Vector2(cos(a) * rx, sin(a) * ry))
	return pts
