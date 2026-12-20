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

class Bomb extends RigidBody2D:
	const RADIUS := 30.0
	const BLAST := 175.0 # Wirkungsradius
	const IMPACT := 280.0 # so viel Geschwindigkeitsaenderung auf einmal laesst sie hochgehen
	var radius := RADIUS
	var fired := false
	var on_boom: Callable # wird mit der Bombe aufgerufen, wenn sie hochgeht
	var _t := 0.0
	var _arm := 0.6 # kurz nach dem Start noch nicht scharf
	var _prev := Vector2.ZERO
	var _prev_bomb := Vector2.ZERO
	var watch: Array = [] # Felsen, die sie bei hartem Aufprall zuenden
	var triggers: Array = [] # Stachelkugeln: jede Beruehrung zuendet
	var _wprev := {}
	var _touch := {}

	func _ready() -> void:
		collision_layer = 1
		collision_mask = 1 | 2 | 4
		can_sleep = false
		mass = pow(RADIUS / 24.0, 2.0)
		gravity_scale = 0.9
		linear_damp = 0.8
		angular_damp = 0.8
		contact_monitor = true
		max_contacts_reported = 4
		var mat := PhysicsMaterial.new()
		mat.friction = 0.7
		mat.bounce = 0.1
		physics_material_override = mat
		var cs := CollisionShape2D.new()
		var c := CircleShape2D.new()
		c.radius = RADIUS
		cs.shape = c
		add_child(cs)

	func _physics_process(delta: float) -> void:
		if fired:
			return
		if global_position.y > 1500.0: # durch ein Loch im Boden gefallen
			fired = true
			queue_free()
			return
		if _arm > 0.0:
			_arm -= delta
			_prev = linear_velocity
			return
		var dv := (linear_velocity - _prev).length()
		var hit := dv > IMPACT
		_prev = linear_velocity
		if not hit:
			var now := {}
			for b in get_colliding_bodies():
				now[b] = true
				if b is Bomb or triggers.has(b):
					hit = true
					break
				# Felsen oder Stachelkugel prallt drauf: Geschwindigkeit vor dem Aufprall zaehlt
				if not _touch.has(b) and _wprev.has(b):
					var rel: float = (_wprev[b] - _prev_bomb).length()
					if rel > 150.0:
						hit = true
						break
			_touch = now
		_prev_bomb = linear_velocity
		for w in watch:
			if is_instance_valid(w):
				_wprev[w] = w.linear_velocity
		if hit and on_boom.is_valid():
			on_boom.call(self)

	func _process(delta: float) -> void:
		_t += delta
		queue_redraw()

	const TEX := preload("res://assets/sprites/bombe.png")

	func _draw() -> void:
		draw_circle(Vector2(3, 5), RADIUS, Color(0, 0, 0, 0.2))
		# Zuendschnur bleibt oben, auch wenn die Bombe rollt
		draw_set_transform(Vector2.ZERO, -rotation)
		draw_texture_rect(TEX, Rect2(-RADIUS * 2.0, -RADIUS * 2.0, RADIUS * 4.0, RADIUS * 4.0), false)
		# flackernder Funke an der Spitze der Zuendschnur
		var tip := Vector2(RADIUS * 0.52, -RADIUS * 1.62)
		var glow := 7.0 + 3.0 * sin(_t * 22.0)
		draw_circle(tip, glow, Color(1.0, 0.6, 0.15, 0.35))
		draw_set_transform(Vector2.ZERO, 0.0)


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
	var _side := 1.0
	const RISE := 55.0
	var _query: PhysicsShapeQueryParameters2D

	## true, wenn an p kein Sand, Stein, Fels und keine Wand ist
	func _free(p: Vector2) -> bool:
		if _query == null:
			_query = PhysicsShapeQueryParameters2D.new()
			var c := CircleShape2D.new()
			c.radius = RADIUS - 4.0
			_query.shape = c
			_query.collision_mask = 1
		_query.transform = Transform2D(0.0, p)
		return get_world_2d().direct_space_state.intersect_shape(_query, 1).is_empty()

	func _ready() -> void:
		_home = position
		_t = randf() * TAU

	func _physics_process(delta: float) -> void:
		_t += delta
		if rider == null:
			if _used:
				return
			# frei schwebend: steigt langsam auf, solange oben Platz ist
			var step := Vector2(0, -RISE * delta)
			if _free(_home + step):
				_home += step
			elif _free(_home + Vector2(_side * 30.0 * delta, 0)):
				_home.x += _side * 30.0 * delta
			else:
				_side = -_side
			position = _home + Vector2(0, 4.0 * sin(_t * 2.0))
			if _home.y < 140.0:
				_pop()
				return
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

	func pop() -> void:
		_pop()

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


# --- Windrad: Holzkreuz an einem Stift, dreht sich nur, wenn etwas dagegen drueckt ---

class Windmill extends RigidBody2D:
	var radius := 120.0
	var spokes := 4
	var _home := Vector2.ZERO

	func _ready() -> void:
		_home = position
		collision_layer = 1 | 4
		collision_mask = 1 | 2 | 4
		gravity_scale = 0.0
		can_sleep = false
		mass = 5.0
		angular_damp = 1.2
		custom_integrator = false
		var pm := PhysicsMaterial.new()
		pm.friction = 0.6
		physics_material_override = pm
		for i in spokes:
			var a := TAU * i / spokes
			var cs := CollisionShape2D.new()
			var rs := RectangleShape2D.new()
			rs.size = Vector2(radius, 18.0)
			cs.shape = rs
			cs.position = Vector2(radius * 0.5, 0).rotated(a)
			cs.rotation = a
			add_child(cs)

	func _integrate_forces(state: PhysicsDirectBodyState2D) -> void:
		# am Stift festhalten: nur drehen, nicht wegfliegen
		state.linear_velocity = Vector2.ZERO
		state.transform = Transform2D(state.transform.get_rotation(), _home)

	func _process(_delta: float) -> void:
		queue_redraw()

	func _draw() -> void:
		for i in spokes:
			var a := TAU * i / spokes
			draw_set_transform(Vector2.ZERO, a, Vector2.ONE)
			draw_rect(Rect2(0, -11, radius, 22), Color(0.36, 0.2, 0.08))
			draw_rect(Rect2(2, -8, radius - 4.0, 16), Color(0.78, 0.5, 0.24))
			draw_line(Vector2(6, -3), Vector2(radius - 8.0, -3), Color(0.92, 0.66, 0.36), 2.0)
		draw_set_transform(Vector2.ZERO, 0.0, Vector2.ONE)
		draw_circle(Vector2.ZERO, 16.0, Color(0.36, 0.2, 0.08))
		draw_circle(Vector2.ZERO, 10.0, Color(0.85, 0.85, 0.9))
