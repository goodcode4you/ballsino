extends RefCounted
## Neue Bausteine nach dem Vorbild von Hungry Balls: Ziegelmauer, Bombe,
## Blase und Karussell. Das Loch im Boden baut main.gd selbst.


# --- Ziegelmauer: fest wie Stein, aber eine Bombe sprengt sie weg ------------

class BrickWall extends StaticBody2D:
	var rect := Rect2()

	func _ready() -> void:
		collision_layer = 1 | 4 # wie Stein: haelt Kugeln auf und blockiert Laser
		var cs := CollisionShape2D.new()
		var rs := RectangleShape2D.new()
		rs.size = rect.size
		cs.shape = rs
		cs.position = rect.get_center()
		add_child(cs)

	func _draw() -> void:
		draw_rect(rect.grow(2.0), Color(0.36, 0.14, 0.1))
		draw_rect(rect, Color(0.8, 0.36, 0.26))
		# Ziegel: Reihen 18 px hoch, jede zweite Reihe versetzt
		var row := 0
		var y := rect.position.y
		var mortar := Color(0.93, 0.85, 0.72)
		while y < rect.end.y - 1.0:
			var y2 := minf(y + 18.0, rect.end.y)
			if y2 < rect.end.y:
				draw_line(Vector2(rect.position.x, y2), Vector2(rect.end.x, y2), mortar, 2.0)
			var x := rect.position.x + (18.0 if row % 2 == 1 else 0.0)
			while x < rect.end.x:
				if x > rect.position.x + 1.0:
					draw_line(Vector2(x, y), Vector2(x, y2), mortar, 2.0)
				x += 36.0
			# Lichtkante oben an jedem Ziegel
			draw_line(Vector2(rect.position.x + 2.0, y + 3.0), Vector2(rect.end.x - 2.0, y + 3.0), Color(1, 0.6, 0.48, 0.5), 2.0)
			y = y2
			row += 1

	## Zerbroeselt in rote Stuecke.
	func crumble() -> void:
		var p := CPUParticles2D.new()
		p.position = rect.get_center()
		p.emission_shape = CPUParticles2D.EMISSION_SHAPE_RECTANGLE
		p.emission_rect_extents = rect.size * 0.5
		p.one_shot = true
		p.amount = clampi(int(rect.size.x * rect.size.y / 300.0), 12, 80)
		p.lifetime = 1.0
		p.explosiveness = 1.0
		p.direction = Vector2(0, -1)
		p.spread = 180.0
		p.initial_velocity_min = 150.0
		p.initial_velocity_max = 420.0
		p.gravity = Vector2(0, 1100)
		p.scale_amount_min = 5.0
		p.scale_amount_max = 10.0
		p.color = Color(0.8, 0.36, 0.26)
		get_parent().add_child(p)
		p.emitting = true
		p.finished.connect(p.queue_free)
		queue_free()


# --- Bombe: explodiert, sobald etwas sie beruehrt ---------------------------

class Bomb extends Node2D:
	const RADIUS := 22.0
	const BLAST := 175.0 # Wirkungsradius
	var fired := false
	var _t := 0.0

	func _process(delta: float) -> void:
		_t += delta
		queue_redraw()

	func _draw() -> void:
		draw_circle(Vector2(3, 5), RADIUS, Color(0, 0, 0, 0.2))
		draw_circle(Vector2.ZERO, RADIUS, Color(0.3, 0.05, 0.2))
		draw_circle(Vector2.ZERO, RADIUS - 3.0, Color(0.86, 0.16, 0.47))
		draw_circle(Vector2(-7, -8), RADIUS * 0.32, Color(1.0, 0.62, 0.82))
		draw_rect(Rect2(-7, -RADIUS - 7, 14, 10), Color(0.25, 0.22, 0.3))
		var tip := Vector2(9, -RADIUS - 17)
		draw_line(Vector2(0, -RADIUS - 7), tip, Color(0.45, 0.32, 0.2), 3.0)
		var spark := 5.0 + 2.5 * sin(_t * 22.0)
		draw_circle(tip, spark, Color(1.0, 0.55, 0.1, 0.8))
		draw_circle(tip, spark * 0.5, Color(1.0, 0.95, 0.5))


## Kurzer Lichtblitz mit Ring und "BUMM!" an der Explosionsstelle.
class Boom extends Node2D:
	var radius := 175.0
	var _t := 0.0

	func _process(delta: float) -> void:
		_t += delta
		if _t > 0.6:
			queue_free()
		queue_redraw()

	func _draw() -> void:
		var k := _t / 0.6
		draw_circle(Vector2.ZERO, radius * (0.3 + 0.7 * k), Color(1.0, 0.85, 0.4, 0.55 * (1.0 - k)))
		draw_arc(Vector2.ZERO, radius * (0.4 + 0.8 * k), 0.0, TAU, 48, Color(1.0, 0.5, 0.15, 1.0 - k), 10.0 * (1.0 - k) + 2.0)


# --- Blase: traegt die Kugel, die sie beruehrt, ein paar Sekunden nach oben --

class Bubble extends Node2D:
	const RADIUS := 40.0
	const TIME := 4.0
	const LIFT := 1.45 # Vielfaches der Schwerkraft nach oben (netto 0.45 g)
	var kullis: Array = []
	var rider = null # die Kugel in der Blase
	var _used := false
	var _left := 0.0
	var _t := 0.0
	var _home := Vector2.ZERO

	func _ready() -> void:
		_home = position
		_t = randf() * TAU

	func _physics_process(delta: float) -> void:
		_t += delta
		if rider == null:
			if _used:
				return
			position = _home + Vector2(0, 4.0 * sin(_t * 2.0))
			for k in kullis:
				if is_instance_valid(k) and not k.eaten and k.global_position.distance_to(global_position) < RADIUS + k.radius * 0.7:
					rider = k
					_used = true
					_left = TIME
					break
			return
		if not is_instance_valid(rider) or rider.eaten:
			_pop()
			return
		_left -= delta
		global_position = rider.global_position
		rider.apply_central_force(Vector2(0, -980.0 * rider.gravity_scale * LIFT * rider.mass))
		if _left <= 0.0:
			_pop()

	func _process(_delta: float) -> void:
		queue_redraw()

	func _draw() -> void:
		var r := RADIUS
		if rider != null and is_instance_valid(rider):
			r = rider.radius + 12.0
		var a := 1.0
		if rider != null and _left < 1.0:
			a = 0.4 + 0.6 * absf(sin(_left * 12.0)) # blinkt kurz vor dem Platzen
		draw_circle(Vector2.ZERO, r, Color(0.7, 0.92, 1.0, 0.25 * a))
		draw_arc(Vector2.ZERO, r, 0.0, TAU, 48, Color(0.85, 0.97, 1.0, 0.9 * a), 3.0, true)
		draw_arc(Vector2.ZERO, r * 0.72, deg_to_rad(200), deg_to_rad(250), 12, Color(1, 1, 1, 0.9 * a), 4.0, true)

	func _pop() -> void:
		rider = null
		var p := CPUParticles2D.new()
		p.position = position
		p.one_shot = true
		p.amount = 16
		p.lifetime = 0.5
		p.explosiveness = 1.0
		p.spread = 180.0
		p.initial_velocity_min = 120.0
		p.initial_velocity_max = 260.0
		p.gravity = Vector2.ZERO
		p.scale_amount_min = 3.0
		p.scale_amount_max = 6.0
		p.color = Color(0.85, 0.97, 1.0)
		get_parent().add_child(p)
		p.emitting = true
		p.finished.connect(p.queue_free)
		queue_free()


# --- Karussell: ein Rad mit Speichen, das sich langsam dreht -----------------

class Carousel extends AnimatableBody2D:
	var radius := 170.0
	var speed := 25.0 # Grad pro Sekunde, negativ = gegen den Uhrzeigersinn
	var spokes := 4

	func _ready() -> void:
		collision_layer = 1 | 4
		sync_to_physics = true
		var pm := PhysicsMaterial.new()
		pm.friction = 0.5
		physics_material_override = pm
		for i in spokes:
			var a := TAU * i / spokes
			var cs := CollisionShape2D.new()
			var rs := RectangleShape2D.new()
			rs.size = Vector2(radius - 6.0, 16.0)
			cs.shape = rs
			cs.position = Vector2((radius - 6.0) * 0.5, 0).rotated(a)
			cs.rotation = a
			add_child(cs)
		var hub := CollisionShape2D.new()
		var c := CircleShape2D.new()
		c.radius = 18.0
		hub.shape = c
		add_child(hub)

	func _physics_process(delta: float) -> void:
		rotation += deg_to_rad(speed) * delta

	func _draw() -> void:
		draw_arc(Vector2.ZERO, radius + 2.0, 0.0, TAU, 72, Color(0.45, 0.28, 0.12, 0.6), 5.0, true)
		for i in spokes:
			var a := TAU * i / spokes
			draw_set_transform(Vector2.ZERO, a, Vector2.ONE)
			draw_rect(Rect2(0, -10, radius - 6.0, 20), Color(0.36, 0.2, 0.08))
			draw_rect(Rect2(2, -7, radius - 10.0, 14), Color(0.78, 0.5, 0.24))
			draw_line(Vector2(6, -2), Vector2(radius - 14.0, -2), Color(0.92, 0.66, 0.36), 2.0)
		draw_set_transform(Vector2.ZERO, 0.0, Vector2.ONE)
		draw_circle(Vector2.ZERO, 20.0, Color(0.36, 0.2, 0.08))
		draw_circle(Vector2.ZERO, 14.0, Color(0.85, 0.85, 0.9))
		draw_circle(Vector2.ZERO, 6.0, Color(0.4, 0.4, 0.48))
