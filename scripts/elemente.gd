extends RefCounted
## Neue Spielelemente ab Level 401: Eis, Magnet, Wasser, Schalter mit Tuer.
## Levelschluessel:
## ice:      Liste von Polygonen wie stones; fest, aber spiegelglatt (keine Reibung)
## magnets:  {pos, r = 260, strength = 1400}; zieht Kugeln im Umkreis an
## water:    Liste von Rect2; Kugeln darin sinken langsam und treiben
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


# --- Wasser ----------------------------------------------------------------

class Water extends Area2D:
	var rect := Rect2()
	var _t := 0.0
	var _bubbles: Array = []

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
		for i in int(rect.size.x * rect.size.y / 9000.0) + 3:
			_bubbles.append(Vector3(randf_range(rect.position.x + 8, rect.end.x - 8), randf_range(rect.position.y, rect.end.y), randf_range(2.0, 5.0)))
		z_index = 2

	func _process(delta: float) -> void:
		_t += delta
		for i in _bubbles.size():
			var b: Vector3 = _bubbles[i]
			b.y -= delta * (20.0 + b.z * 6.0)
			if b.y < rect.position.y + 6.0:
				b.y = rect.end.y - 4.0
				b.x = randf_range(rect.position.x + 8, rect.end.x - 8)
			_bubbles[i] = b
		queue_redraw()

	func _draw() -> void:
		var top := PackedVector2Array()
		var n := maxi(6, int(rect.size.x / 16.0))
		for i in n + 1:
			var x := rect.position.x + rect.size.x * i / float(n)
			top.append(Vector2(x, rect.position.y + 4.0 * sin(x * 0.05 + _t * 2.5)))
		var body := top.duplicate()
		body.append(rect.end)
		body.append(Vector2(rect.position.x, rect.end.y))
		draw_colored_polygon(body, Color(0.25, 0.55, 0.95, 0.38))
		draw_polyline(top, Color(0.85, 0.95, 1.0, 0.9), 3.0, true)
		for b in _bubbles:
			draw_arc(Vector2(b.x, b.y), b.z, 0.0, TAU, 12, Color(1, 1, 1, 0.6), 1.5, true)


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
