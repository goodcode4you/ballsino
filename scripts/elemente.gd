extends RefCounted
## Neue Spielelemente ab Level 401: Eis, Magnet, Wolke, Schalter mit Tuer.
## Levelschluessel:
## ice:      Liste von Polygonen wie stones; fest, aber spiegelglatt (keine Reibung)
## magnets:  {pos, r = 260, strength = 1400}; zieht Kugeln im Umkreis an
## clouds:   Liste von Rect2; Kugeln darin schweben langsam nach unten
##           (hiess frueher water; alte eigene Levels werden umgewandelt)
## switches: {pos, door: Rect2}; beruehrt eine Kugel oder ein Felsen den Schalter,
##           geht die Tuer auf (gleiche Farbe)

const SWITCH_COLORS := [Color(0.2, 0.75, 0.3), Color(0.95, 0.55, 0.1), Color(0.6, 0.35, 0.95)]


# --- Eis -------------------------------------------------------------------

class Ice extends StaticBody2D:
	var poly := PackedVector2Array()
	var _t := 0.0

	func _ready() -> void:
		collision_layer = 1 | 4 # haelt Kugeln auf und blockiert Laser
		var pm := PhysicsMaterial.new()
		pm.friction = 0.0
		pm.bounce = 0.05
		physics_material_override = pm
		var cp := CollisionPolygon2D.new()
		cp.polygon = poly
		add_child(cp)

	func _process(delta: float) -> void:
		_t += delta
		queue_redraw()

	func _draw() -> void:
		draw_colored_polygon(poly, Color(0.72, 0.9, 1.0, 0.95))
		var closed := poly.duplicate()
		closed.append(poly[0])
		draw_polyline(closed, Color(0.35, 0.62, 0.9), 3.0, true)
		# Glanzstreifen, der langsam ueber das Eis wandert
		var r := Rect2(poly[0], Vector2.ZERO)
		for v in poly:
			r = r.expand(v)
		var x := r.position.x + fposmod(_t * 60.0, r.size.x + 60.0) - 30.0
		for k in 2:
			var xx := x - k * 22.0
			if xx > r.position.x + 4.0 and xx < r.end.x - 10.0:
				draw_line(Vector2(xx, r.position.y + 3.0), Vector2(xx + 8.0, r.position.y + 3.0 + minf(r.size.y - 6.0, 14.0)), Color(1, 1, 1, 0.8), 3.0)
		draw_line(r.position + Vector2(4, 3), Vector2(r.end.x - 4, r.position.y + 3), Color(1, 1, 1, 0.7), 2.0)


# --- Magnet ----------------------------------------------------------------

class Magnet extends Area2D:
	var radius := 260.0
	var strength := 1400.0
	var _t := 0.0

	func _ready() -> void:
		collision_layer = 0
		collision_mask = 2 # nur Kugeln
		gravity_space_override = Area2D.SPACE_OVERRIDE_COMBINE
		gravity_point = true
		gravity_point_center = Vector2.ZERO
		gravity = strength
		var cs := CollisionShape2D.new()
		var sh := CircleShape2D.new()
		sh.radius = radius
		cs.shape = sh
		add_child(cs)
		z_index = 1

	func _process(delta: float) -> void:
		_t += delta
		queue_redraw()

	func _draw() -> void:
		# Feldringe, die nach innen wandern
		for k in 3:
			var f := fposmod(1.0 - _t * 0.5 - k / 3.0, 1.0)
			draw_arc(Vector2.ZERO, 40.0 + f * (radius - 40.0), 0.0, TAU, 64, Color(0.9, 0.2, 0.3, 0.25 * (1.0 - f)), 3.0, true)
		# Hufeisen
		var red := Color(0.9, 0.15, 0.2)
		draw_arc(Vector2(0, 2), 20.0, 0.0, PI, 24, red, 13.0, true)
		draw_rect(Rect2(-26.5, -18, 13, 20), red)
		draw_rect(Rect2(13.5, -18, 13, 20), red)
		draw_rect(Rect2(-26.5, -28, 13, 11), Color(0.85, 0.87, 0.9))
		draw_rect(Rect2(13.5, -28, 13, 11), Color(0.85, 0.87, 0.9))


# --- Wolke -----------------------------------------------------------------
# Frueher war hier Wasser. Wasser muesste herunterlaufen, eine Wolke darf in
# der Luft haengen. Wirkung wie vorher: Kugeln darin schweben langsam nach
# unten und lassen sich gut steuern. Die Wolke schlaeft und lacht kurz, wenn
# eine Kugel hineinfliegt.

class Wolke extends Area2D:
	## Farben je Welt: [Wolke, Schattenrand]
	const LOOKS := {
		"Schneeland": [Color(0.98, 0.99, 1.0), Color(0.5, 0.64, 0.88)],
		"Zuckerwatte": [Color(0.99, 0.98, 1.0), Color(0.72, 0.55, 0.92)],
		"Weltall": [Color(0.91, 0.89, 1.0), Color(0.6, 0.55, 0.92)],
		"Unterwasser": [Color(0.94, 0.99, 1.0), Color(0.5, 0.76, 0.92)],
		"Bienenstock": [Color(1.0, 0.98, 0.9), Color(0.88, 0.74, 0.45)],
	}
	const DEFAULT_LOOK := [Color(0.98, 0.99, 1.0), Color(0.66, 0.76, 0.9)]

	var rect := Rect2()
	var look := ""
	var _t := 0.0
	var _laugh := 0.0
	var _shape := {}
	var _wisps: Array = []

	func _ready() -> void:
		collision_layer = 0
		collision_mask = 2 # nur Kugeln
		gravity_space_override = Area2D.SPACE_OVERRIDE_REPLACE
		gravity_direction = Vector2.DOWN
		gravity = 140.0 # sinken ganz langsam
		linear_damp_space_override = Area2D.SPACE_OVERRIDE_REPLACE
		linear_damp = 3.5
		angular_damp_space_override = Area2D.SPACE_OVERRIDE_REPLACE
		angular_damp = 3.0
		var cs := CollisionShape2D.new()
		var rs := RectangleShape2D.new()
		rs.size = rect.size
		cs.shape = rs
		cs.position = rect.get_center()
		add_child(cs)
		_shape = Wolke.shape(rect)
		var body: Rect2 = _shape["body"]
		for i in 2 + int(rect.size.x * rect.size.y / 30000.0):
			_wisps.append(Vector3(randf_range(body.position.x, body.end.x), randf_range(body.position.y + 10.0, body.end.y - 10.0), randf_range(0.6, 1.0)))
		body_entered.connect(func(_b: Node) -> void: _laugh = 1.4)
		# Ein Hauch Nebel ueber den Kugeln, damit sie richtig "drin" sind
		var mist := Nebel.new()
		mist.cloud = self
		mist.z_index = 3
		add_child(mist)

	func _process(delta: float) -> void:
		_t += delta
		_laugh = maxf(0.0, _laugh - delta)
		var body: Rect2 = _shape["body"]
		for i in _wisps.size():
			var w: Vector3 = _wisps[i]
			w.x += delta * (10.0 + 8.0 * w.z) * (1.0 if i % 2 == 0 else -1.0)
			if w.x > body.end.x:
				w.x = body.position.x
			elif w.x < body.position.x:
				w.x = body.end.x
			_wisps[i] = w
		queue_redraw()

	func _draw() -> void:
		Wolke.paint(self, _shape, _t, look, _laugh)
		var cols: Array = LOOKS.get(look, DEFAULT_LOOK)
		var body: Rect2 = _shape["body"]
		for w in _wisps:
			var a := _edge_fade(w.x, body)
			draw_circle(Vector2(w.x, w.y), 22.0 * w.z, Color((cols[1] as Color).lerp(cols[0], 0.55), 0.35 * a))
			draw_circle(Vector2(w.x + 20.0 * w.z, w.y + 4.0), 16.0 * w.z, Color((cols[1] as Color).lerp(cols[0], 0.55), 0.3 * a))

	static func _edge_fade(x: float, body: Rect2) -> float:
		var d := minf(x - body.position.x, body.end.x - x)
		return clampf(d / 40.0, 0.0, 1.0)

	## Form der Wolke: Wattebaeusche entlang des Randes und ein Bauch in der Mitte.
	## Alles bleibt innerhalb von r, damit nichts in den Sand ragt.
	static func shape(r: Rect2) -> Dictionary:
		var puffs: Array = []
		var rt := minf(minf(clampf(r.size.y * 0.3, 22.0, 46.0), r.size.x * 0.25), r.size.y * 0.45)
		var rb := rt * 0.72
		var rs := minf(minf(rt * 0.85, r.size.y * 0.3), r.size.x * 0.3)
		var nt := maxi(2, int(round((r.size.x - 2.0 * rt) / (rt * 1.25))) + 1)
		for i in nt:
			var k := i / float(nt - 1)
			var rr := rt * (0.82 + 0.18 * (1.0 - absf(k - 0.5) * 2.0))
			puffs.append(Vector3(lerpf(r.position.x + rt, r.end.x - rt, k), r.position.y + rr, rr))
		var nb := maxi(2, int(round((r.size.x - 2.0 * rb) / (rb * 1.4))) + 1)
		for i in nb:
			var k := i / float(nb - 1)
			var rr := rb * (0.9 + 0.1 * absf(sin(i * 2.3)))
			puffs.append(Vector3(lerpf(r.position.x + rb, r.end.x - rb, k), r.end.y - rr, rr))
		var top := r.position.y + rt
		var bottom := r.end.y - rb
		var ns := maxi(0, int((bottom - top) / (rs * 1.3)))
		for i in ns:
			var y := lerpf(top, bottom, (i + 0.5) / ns)
			puffs.append(Vector3(r.position.x + rs, y, rs))
			puffs.append(Vector3(r.end.x - rs, y, rs))
		var body := Rect2(r.position.x + rs * 0.6, r.position.y + rt * 0.7,
			maxf(0.0, r.size.x - rs * 1.2), maxf(0.0, r.size.y - rt * 0.7 - rb * 0.7))
		return {"rect": r, "puffs": puffs, "body": body, "top": rt}

	## Zeichnet die Wolke auf ci (auch im Level-Editor).
	static func paint(ci: CanvasItem, sh: Dictionary, t: float, look_name: String, laugh: float) -> void:
		var cols: Array = LOOKS.get(look_name, DEFAULT_LOOK)
		var main: Color = cols[0]
		var rim: Color = cols[1]
		var puffs: Array = sh["puffs"]
		var body: Rect2 = sh["body"]
		var r: Rect2 = sh["rect"]
		# Schattenrand, dann die helle Wolke etwas kleiner und hoeher
		ci.draw_rect(body, rim)
		for i in puffs.size():
			var p: Vector3 = puffs[i]
			var rr := p.z * (0.965 + 0.035 * sin(t * 1.3 + i * 1.7))
			ci.draw_circle(Vector2(p.x, p.y), rr, rim)
		ci.draw_rect(Rect2(body.position + Vector2(3.5, -2.5), body.size - Vector2(7.0, 1.0)), main)
		for i in puffs.size():
			var p: Vector3 = puffs[i]
			var rr := p.z * (0.965 + 0.035 * sin(t * 1.3 + i * 1.7))
			ci.draw_circle(Vector2(p.x, p.y - 2.5), maxf(1.0, rr - 3.5), main)
		# Glanz auf den oberen Baeuschen
		for p in puffs:
			if p.y < body.position.y + 6.0:
				ci.draw_circle(Vector2(p.x - p.z * 0.28, p.y - p.z * 0.34), p.z * 0.34, Color(1, 1, 1, 0.75))
		# Gesicht: schlaeft, lacht kurz, wenn eine Kugel hineinfliegt
		if r.size.x < 120.0 or r.size.y < 80.0:
			return
		var s := clampf(minf(r.size.x, r.size.y) / 200.0, 0.7, 1.2)
		var face := Vector2(r.get_center().x, body.position.y + minf(body.size.y * 0.42, 46.0 * s))
		face.y += sin(t * 1.2) * 1.5
		var ink := rim.darkened(0.45)
		var cheek := Color(1.0, 0.55, 0.65, 0.35)
		for side in [-1.0, 1.0]:
			var e := face + Vector2(side * 18.0 * s, 0)
			if laugh > 0.0:
				ci.draw_arc(e + Vector2(0, 3.0 * s), 6.0 * s, PI * 1.1, PI * 1.9, 10, ink, 3.0 * s, true)
			else:
				ci.draw_arc(e - Vector2(0, 3.0 * s), 6.0 * s, PI * 0.15, PI * 0.85, 10, ink, 3.0 * s, true)
			ci.draw_circle(e + Vector2(side * 9.0 * s, 10.0 * s), 6.0 * s, cheek)
		if laugh > 0.0:
			var m := PackedVector2Array()
			for k in 9:
				var a := PI * k / 8.0
				m.append(face + Vector2(cos(a) * 9.0 * s, 7.0 * s + sin(a) * 8.0 * s))
			ci.draw_colored_polygon(m, ink)
		else:
			ci.draw_arc(face + Vector2(0, 6.0 * s), 6.0 * s, PI * 0.2, PI * 0.8, 10, ink, 2.5 * s, true)


## Nebelschleier ueber den Kugeln in der Wolke.
class Nebel extends Node2D:
	var cloud: Wolke

	func _process(_delta: float) -> void:
		queue_redraw()

	func _draw() -> void:
		var cols: Array = Wolke.LOOKS.get(cloud.look, Wolke.DEFAULT_LOOK)
		var body: Rect2 = cloud._shape["body"]
		for w in cloud._wisps:
			var a := Wolke._edge_fade(w.x, body)
			draw_circle(Vector2(w.x, w.y + 10.0), 30.0 * w.z, Color(cols[0], 0.22 * a))


# --- Schalter und Tuer -------------------------------------------------------

class Door extends StaticBody2D:
	var rect := Rect2()
	var color := Color.GREEN
	var opening := 0.0 # 0 = zu, 1 = offen
	var _cs: CollisionShape2D

	func _ready() -> void:
		collision_layer = 1 | 4
		_cs = CollisionShape2D.new()
		var rs := RectangleShape2D.new()
		rs.size = rect.size
		_cs.shape = rs
		_cs.position = rect.get_center()
		add_child(_cs)

	func open() -> void:
		if opening > 0.0:
			return
		opening = 0.01
		_cs.set_deferred("disabled", true)
		var tw := create_tween()
		tw.tween_property(self, "opening", 1.0, 0.5).set_trans(Tween.TRANS_CUBIC).set_ease(Tween.EASE_OUT)

	func _process(_delta: float) -> void:
		if opening > 0.0:
			queue_redraw()

	func _draw() -> void:
		if opening >= 1.0:
			return
		# Faehrt zusammen und wird durchsichtig
		var r := rect
		var a := 1.0 - opening
		if rect.size.y >= rect.size.x:
			r.size.y *= a
		else:
			r.size.x *= a
		draw_rect(r.grow(2.0), Color(0.2, 0.22, 0.28, a))
		draw_rect(r, Color(0.55, 0.58, 0.65, a))
		var stripe := Color(color, a)
		if r.size.y >= r.size.x:
			var y := r.position.y + 10.0
			while y < r.end.y - 8.0:
				draw_rect(Rect2(r.position.x + 3, y, r.size.x - 6, 8), stripe)
				y += 30.0
		else:
			var x := r.position.x + 10.0
			while x < r.end.x - 8.0:
				draw_rect(Rect2(x, r.position.y + 3, 8, r.size.y - 6), stripe)
				x += 30.0


class Switch extends Node2D:
	const RADIUS := 26.0
	var color := Color.GREEN
	var door: Door
	var pressed := false
	var _press := 0.0

	func press() -> void:
		if pressed:
			return
		pressed = true
		if door and is_instance_valid(door):
			door.open()
		var tw := create_tween()
		tw.tween_property(self, "_press", 1.0, 0.15)

	func _process(_delta: float) -> void:
		queue_redraw()

	func _draw() -> void:
		# Sockel und Knopf (gedrueckt flacher)
		draw_rect(Rect2(-30, 8, 60, 10), Color(0.3, 0.32, 0.38))
		var h := 16.0 - 10.0 * _press
		draw_rect(Rect2(-20, 8 - h, 40, h), color.darkened(0.25))
		draw_rect(Rect2(-20, 8 - h, 40, 5), color.lightened(0.25))
		if not pressed:
			var a := 0.4 + 0.3 * sin(Time.get_ticks_msec() / 250.0)
			draw_arc(Vector2(0, 0), RADIUS + 6.0, PI, TAU, 20, Color(color, a), 3.0, true)
