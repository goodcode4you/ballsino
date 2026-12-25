extends RefCounted
## Maschinen ab Level 501: Foerderband, Wippe, Kanone und Aufzug.
## Levelschluessel:
## belts:    {a, b, speed = 160}; das Band laeuft oben von a nach b und nimmt
##           Kugeln mit (Pfeile zeigen die Richtung)
## seesaws:  {pos, len = 300, max = 20, angle = 20, h = 60}; Brett auf einem
##           Gestell, pos ist der Drehpunkt, h die Hoehe des Gestells, angle die
##           Neigung am Anfang (positiv = rechts unten)
## cannons:  {pos, angle = 40, power = 900}; Zirkuskanone, angle 0 = nach oben,
##           positiv nach rechts. Sie schluckt jede Kugel, die sie beruehrt, und
##           schiesst sie in Rohrrichtung weg.
## lifts:    {x, top, bottom, w = 150, dir = 1, phase = 0}; die Plattform faehrt
##           zwischen top und bottom (Mitte der Plattform), wartet unten und kippt
##           oben zur Seite dir aus (-1 links, 1 rechts, 0 gar nicht)

const WOOD_DARK := Color(0.36, 0.2, 0.08)
const WOOD := Color(0.78, 0.5, 0.24)
const WOOD_LIGHT := Color(0.92, 0.66, 0.36)
const METAL := Color(0.72, 0.74, 0.8)
const METAL_DARK := Color(0.32, 0.33, 0.4)
const MAX_FIT := 66.0 # Riesen, die noch dicker sind, passen nicht in Kanone und Portal


## Sandfreie Flaeche (Polygone) fuer eine Maschine, damit sie nicht im Sand steckt.
static func clear_polys(key: String, e: Dictionary) -> Array:
	var out: Array = []
	match key:
		"belts":
			var a: Vector2 = e["a"]
			var b: Vector2 = e["b"]
			var dir := (b - a).normalized()
			var n := dir.orthogonal() * (Belt.HALF + 4.0)
			var along := dir * (Belt.HALF + 4.0)
			out.append(PackedVector2Array([a - along - n, b + along - n, b + along + n, a - along + n]))
		"seesaws":
			var p: Vector2 = e["pos"]
			var half := float(e.get("len", 300.0)) * 0.5 + 10.0
			var mx := deg_to_rad(float(e.get("max", 20.0)))
			for k in 5:
				var rot := lerpf(-mx, mx, k / 4.0)
				var pts := PackedVector2Array()
				for v in [Vector2(-half, -40), Vector2(half, -40), Vector2(half, 14), Vector2(-half, 14)]:
					pts.append(p + (v as Vector2).rotated(rot))
				out.append(pts)
			out.append(Stand.triangle(p, float(e.get("h", 60.0))))
		"cannons":
			var c: Vector2 = e["pos"]
			out.append(PackedVector2Array([c + Vector2(-46, -50), c + Vector2(46, -50), c + Vector2(46, 44), c + Vector2(-46, 44)]))
			var d := Vector2.UP.rotated(deg_to_rad(float(e.get("angle", 40.0))))
			var s := d.orthogonal() * 34.0
			out.append(PackedVector2Array([c - s, c + d * 120.0 - s, c + d * 120.0 + s, c + s]))
		"lifts":
			var x := float(e["x"])
			var w := float(e.get("w", 150.0)) * 0.5 + 8.0
			out.append(PackedVector2Array([Vector2(x - w, float(e["top"]) - 20.0), Vector2(x + w, float(e["top"]) - 20.0),
				Vector2(x + w, float(e["bottom"]) + 10.0), Vector2(x - w, float(e["bottom"]) + 10.0)]))
	return out


## Wo erklaert die Hilfe die Maschine (Mitte des Lichtkreises)?
static func spot(key: String, e: Dictionary) -> Vector2:
	match key:
		"belts":
			return (Vector2(e["a"]) + Vector2(e["b"])) * 0.5
		"lifts":
			return Vector2(float(e["x"]), (float(e["top"]) + float(e["bottom"])) * 0.5)
	return Vector2(e["pos"])


static func spot_radius(key: String, e: Dictionary) -> float:
	match key:
		"belts":
			return minf(170.0, Vector2(e["a"]).distance_to(Vector2(e["b"])) * 0.5 + 30.0)
		"seesaws":
			return minf(170.0, float(e.get("len", 300.0)) * 0.5 + 20.0)
		"lifts":
			return minf(170.0, (float(e["bottom"]) - float(e["top"])) * 0.5 + 40.0)
	return 80.0


# --- Foerderband: traegt alles, was darauf liegt, in Pfeilrichtung -------------

class Belt extends StaticBody2D:
	const HALF := 13.0 # halbe Dicke
	const GRIP := 900.0 # so schnell gleicht das Band die Geschwindigkeit an (px/s²)
	var a := Vector2.ZERO
	var b := Vector2(200, 0)
	var speed := 160.0
	var kullis: Array = []
	var length := 200.0
	var _dir := Vector2.RIGHT
	var _up := Vector2.UP # Seite, auf der die Kugeln liegen
	var _roll := 0.0
	var _top_neg := true # liegt die Oberseite bei lokalem -y?

	func _ready() -> void:
		collision_layer = 1 | 4
		length = maxf(a.distance_to(b), 20.0)
		_dir = (b - a) / length
		_up = _dir.orthogonal()
		if _up.y > 0.0:
			_up = -_up
		position = a
		rotation = _dir.angle()
		_top_neg = Vector2(0, -1).rotated(rotation).dot(_up) > 0.0
		var cs := CollisionShape2D.new()
		var cap := CapsuleShape2D.new()
		cap.radius = HALF
		cap.height = length + HALF * 2.0
		cs.shape = cap
		cs.position = Vector2(length * 0.5, 0)
		cs.rotation = PI * 0.5
		add_child(cs)
		# Felsen und Bomben nimmt das Band ueber die Reibung mit
		constant_linear_velocity = _dir * speed
		var pm := PhysicsMaterial.new()
		pm.friction = 1.0
		physics_material_override = pm

	func _physics_process(delta: float) -> void:
		_roll += speed * delta
		for k in kullis:
			if not is_instance_valid(k) or k.eaten or k.freeze:
				continue
			var rel: Vector2 = k.global_position - a
			var along := rel.dot(_dir)
			var up := rel.dot(_up)
			var r: float = k.radius
			if along < -r * 0.4 or along > length + r * 0.4:
				continue
			if up < 0.0 or up > r + HALF + 6.0:
				continue
			var v: Vector2 = k.linear_velocity
			var vt := v.dot(_dir)
			k.linear_velocity = v + _dir * (move_toward(vt, speed, GRIP * delta) - vt)
			k.angular_velocity *= 0.85

	func _process(_delta: float) -> void:
		queue_redraw()

	func _draw() -> void:
		var h := HALF
		# Rahmen und Gummiband
		draw_rect(Rect2(0, -h, length, h * 2.0), Color(0.2, 0.2, 0.25))
		draw_circle(Vector2.ZERO, h, Color(0.2, 0.2, 0.25))
		draw_circle(Vector2(length, 0), h, Color(0.2, 0.2, 0.25))
		var hb := h - 3.0
		draw_rect(Rect2(0, -hb, length, hb * 2.0), Color(0.34, 0.34, 0.4))
		draw_circle(Vector2.ZERO, hb, Color(0.34, 0.34, 0.4))
		draw_circle(Vector2(length, 0), hb, Color(0.34, 0.34, 0.4))
		# Pfeile laufen mit dem Band
		var step := 30.0
		var x := fposmod(_roll, step)
		while x < length:
			if x > 14.0 and x < length - 8.0:
				var fade := clampf(minf(x - 14.0, length - 8.0 - x) / 16.0, 0.0, 1.0)
				var col := Color(1.0, 0.8, 0.18, fade)
				draw_polyline(PackedVector2Array([Vector2(x - 7, -6), Vector2(x, 0), Vector2(x - 7, 6)]), col, 3.5, true)
			x += step
		# Lichtkante oben
		var ty := -h + 1.5 if _top_neg else h - 1.5
		draw_line(Vector2(0, ty), Vector2(length, ty), Color(0.6, 0.6, 0.68), 2.0)
		# Rollen an beiden Enden drehen sich mit
		var spin := _roll / 9.0 * (1.0 if _top_neg else -1.0)
		for cx in [0.0, length]:
			var c := Vector2(cx, 0)
			draw_circle(c, 8.5, Color(0.82, 0.83, 0.88))
			for i in 3:
				var dv := Vector2(7.0, 0).rotated(spin + TAU * i / 3.0)
				draw_line(c, c + dv, Color(0.4, 0.41, 0.48), 2.5)
			draw_circle(c, 2.5, Color(0.3, 0.3, 0.36))


# --- Wippe: Brett auf einem Gestell ------------------------------------------

## Dreiecksgestell unter der Wippe (fest wie Stein).
class Stand extends StaticBody2D:
	var pivot := Vector2.ZERO
	var height := 60.0

	static func triangle(p: Vector2, h: float) -> PackedVector2Array:
		var w := maxf(26.0, h * 0.5)
		return PackedVector2Array([p + Vector2(0, 12), p + Vector2(w, h), p + Vector2(-w, h)])

	func _ready() -> void:
		collision_layer = 1 | 4
		var cp := CollisionPolygon2D.new()
		cp.polygon = triangle(pivot, height)
		add_child(cp)

	func _draw() -> void:
		var tri := triangle(pivot, height)
		var grown := PackedVector2Array()
		var c := (tri[0] + tri[1] + tri[2]) / 3.0
		for v in tri:
			grown.append(c + (v - c) * 1.12)
		draw_colored_polygon(grown, Color(0.12, 0.2, 0.45))
		draw_colored_polygon(tri, Color(0.25, 0.5, 0.92))
		draw_line(tri[0] + Vector2(-3, 8), tri[2] + Vector2(10, -4), Color(0.6, 0.78, 1.0, 0.8), 3.0)
		# Fuss
		draw_rect(Rect2(tri[2] + Vector2(-6, -6), Vector2(tri[1].x - tri[2].x + 12.0, 8)), Color(0.12, 0.2, 0.45))


class Seesaw extends RigidBody2D:
	var length := 300.0
	var max_deg := 20.0
	var start_deg := 20.0
	var on_klonk: Callable # wird mit der Wucht aufgerufen, wenn das Brett anschlaegt
	var _home := Vector2.ZERO
	var _lim := 0.35

	func _ready() -> void:
		_home = position
		_lim = deg_to_rad(max_deg)
		rotation = clampf(deg_to_rad(start_deg), -_lim, _lim)
		# Kugeln (Ebene 2) brauchen Ebene 1 in ihrer Maske, sonst fallen sie durch.
		# Das Brett selbst reagiert nur auf Kugeln, Felsen und Steine, nicht auf Sand.
		collision_layer = 1 | 4
		collision_mask = 2 | 4
		gravity_scale = 0.0
		can_sleep = false
		mass = 2.5
		angular_damp = 0.5
		var pm := PhysicsMaterial.new()
		pm.friction = 0.9
		physics_material_override = pm
		var cs := CollisionShape2D.new()
		var rs := RectangleShape2D.new()
		rs.size = Vector2(length, 18.0)
		cs.shape = rs
		add_child(cs)
		# Griffe an den Enden halten die Kugeln auf dem Brett
		for s in [-1.0, 1.0]:
			var c2 := CollisionShape2D.new()
			var r2 := RectangleShape2D.new()
			r2.size = Vector2(12.0, 30.0)
			c2.shape = r2
			c2.position = Vector2(s * (length * 0.5 - 6.0), -15.0)
			add_child(c2)

	func _integrate_forces(state: PhysicsDirectBodyState2D) -> void:
		var rot := state.transform.get_rotation()
		var av := state.angular_velocity
		if (rot >= _lim and av > 0.0) or (rot <= -_lim and av < 0.0):
			if absf(av) > 1.0 and on_klonk.is_valid():
				on_klonk.call(absf(av))
			av = 0.0
		state.angular_velocity = av
		state.linear_velocity = Vector2.ZERO
		state.transform = Transform2D(clampf(rot, -_lim, _lim), _home)

	func _process(_delta: float) -> void:
		queue_redraw()

	func _draw() -> void:
		var hl := length * 0.5
		draw_rect(Rect2(-hl, -10, length, 20), WOOD_DARK)
		draw_rect(Rect2(-hl + 2, -7, length - 4, 14), WOOD)
		draw_line(Vector2(-hl + 6, -3), Vector2(hl - 6, -3), WOOD_LIGHT, 2.0)
		for s in [-1.0, 1.0]:
			var x: float = s * (hl - 6.0)
			draw_rect(Rect2(x - 6, -30, 12, 22), Color(0.6, 0.08, 0.12))
			draw_rect(Rect2(x - 4, -28, 8, 20), Color(0.92, 0.22, 0.25))
			draw_circle(Vector2(x, -31), 8.0, Color(0.6, 0.08, 0.12))
			draw_circle(Vector2(x, -31), 6.0, Color(1.0, 0.8, 0.2))
		draw_circle(Vector2.ZERO, 9.0, METAL_DARK)
		draw_circle(Vector2.ZERO, 6.0, METAL)


# --- Kanone: schluckt eine Kugel und schiesst sie in Rohrrichtung weg ---------

class Cannon extends Node2D:
	const CATCH := 40.0
	const LENGTH := 74.0 # Drehpunkt bis Muendung
	const LOAD_TIME := 0.8
	var angle := 40.0
	var power := 900.0
	var kullis: Array = []
	var on_load: Callable
	var on_fire: Callable
	var _dir := Vector2.UP
	var _ball = null
	var _hold := 0.0
	var _cool := {}
	var _recoil := 0.0
	var _t := 0.0

	func _ready() -> void:
		_dir = Vector2.UP.rotated(deg_to_rad(angle))

	func _catch_point() -> Vector2:
		return global_position + _dir * (LENGTH * 0.45)

	func _physics_process(delta: float) -> void:
		for k in _cool.keys():
			_cool[k] -= delta
			if _cool[k] <= 0.0:
				_cool.erase(k)
		if _ball == null:
			var c := _catch_point()
			for k in kullis:
				if not is_instance_valid(k) or k.eaten or k.held or _cool.has(k) or (k.is_giant and k.radius > MAX_FIT):
					continue
				var dist: float = k.global_position.distance_to(c)
				if dist < CATCH + k.radius * 0.5:
					_ball = k
					_hold = LOAD_TIME
					k.hold_in(c)
					if on_load.is_valid():
						on_load.call(k)
					break
				if dist < CATCH + k.radius + 70.0:
					# saugt Kugeln in der Naehe sanft an, damit keine davor liegen bleibt
					k.linear_velocity += (c - k.global_position).normalized() * 900.0 * delta
			return
		if not is_instance_valid(_ball) or _ball.eaten:
			_ball = null
			return
		_hold -= delta
		if _hold <= 0.0:
			var k = _ball
			_ball = null
			_cool[k] = 0.7
			var mouth: Vector2 = global_position + _dir * (LENGTH + float(k.radius) * 0.5)
			k.shoot_out(mouth, _dir * power)
			_recoil = 1.0
			_smoke(global_position + _dir * (LENGTH + 6.0))
			if on_fire.is_valid():
				on_fire.call(k)

	func _process(delta: float) -> void:
		_t += delta
		_recoil = maxf(0.0, _recoil - delta * 3.5)
		queue_redraw()

	func _smoke(at: Vector2) -> void:
		var p := CPUParticles2D.new()
		p.position = at
		p.one_shot = true
		p.amount = 18
		p.lifetime = 0.7
		p.explosiveness = 0.95
		p.direction = _dir
		p.spread = 35.0
		p.initial_velocity_min = 60.0
		p.initial_velocity_max = 200.0
		p.damping_min = 120.0
		p.damping_max = 200.0
		p.gravity = Vector2(0, -40)
		p.scale_amount_min = 7.0
		p.scale_amount_max = 14.0
		var g := Gradient.new()
		g.colors = PackedColorArray([Color(1, 1, 1, 0.95), Color(0.9, 0.9, 0.95, 0.0)])
		p.color_ramp = g
		get_parent().add_child(p)
		p.emitting = true
		p.finished.connect(p.queue_free)
		# ein paar bunte Sterne
		var s := CPUParticles2D.new()
		s.position = at
		s.one_shot = true
		s.amount = 10
		s.lifetime = 0.6
		s.explosiveness = 1.0
		s.direction = _dir
		s.spread = 60.0
		s.initial_velocity_min = 150.0
		s.initial_velocity_max = 320.0
		s.gravity = Vector2(0, 500)
		s.scale_amount_min = 4.0
		s.scale_amount_max = 7.0
		var g2 := Gradient.new()
		g2.offsets = PackedFloat32Array([0.0, 0.5, 1.0])
		g2.colors = PackedColorArray([Color(1.0, 0.85, 0.2), Color(1.0, 0.4, 0.6), Color(0.4, 0.8, 1.0)])
		s.color_initial_ramp = g2
		get_parent().add_child(s)
		s.emitting = true
		s.finished.connect(s.queue_free)

	func _draw() -> void:
		# Lafette mit zwei Raedern (dreht sich nicht mit)
		draw_colored_polygon(PackedVector2Array([Vector2(-36, 2), Vector2(36, 2), Vector2(28, 30), Vector2(-28, 30)]), WOOD_DARK)
		draw_colored_polygon(PackedVector2Array([Vector2(-32, 5), Vector2(32, 5), Vector2(25, 27), Vector2(-25, 27)]), WOOD)
		# Rohr: wackelt beim Laden, springt beim Schuss zurueck
		var off := -_dir * 12.0 * _recoil
		if _ball != null:
			off += Vector2(sin(_t * 70.0), cos(_t * 55.0)) * 1.6
		draw_set_transform(off, deg_to_rad(angle), Vector2.ONE)
		var body := PackedVector2Array([Vector2(-25, 10), Vector2(25, 10), Vector2(20, -LENGTH), Vector2(-20, -LENGTH)])
		draw_circle(Vector2(0, 10), 25.0, Color(0.45, 0.04, 0.1))
		draw_colored_polygon(body, Color(0.45, 0.04, 0.1))
		draw_circle(Vector2(0, 10), 22.0, Color(0.88, 0.16, 0.22))
		draw_colored_polygon(PackedVector2Array([Vector2(-22, 10), Vector2(22, 10), Vector2(17, -LENGTH + 2), Vector2(-17, -LENGTH + 2)]), Color(0.88, 0.16, 0.22))
		draw_line(Vector2(-11, 4), Vector2(-9, -LENGTH + 8), Color(1.0, 0.55, 0.55, 0.8), 4.0)
		# goldene Ringe und ein Stern
		draw_rect(Rect2(-25, -LENGTH - 4, 50, 13), Color(0.62, 0.42, 0.05))
		draw_rect(Rect2(-23, -LENGTH - 2, 46, 9), Color(1.0, 0.8, 0.22))
		draw_rect(Rect2(-23, -34, 46, 8), Color(1.0, 0.8, 0.22))
		var star := PackedVector2Array()
		for i in 10:
			var rr := 9.0 if i % 2 == 0 else 4.0
			star.append(Vector2(0, -12) + Vector2(0, -rr).rotated(TAU * i / 10.0))
		draw_colored_polygon(star, Color(1.0, 0.85, 0.25))
		draw_line(Vector2(-14, -LENGTH - 4), Vector2(14, -LENGTH - 4), Color(0.15, 0.05, 0.05), 4.0)
		draw_set_transform(Vector2.ZERO, 0.0, Vector2.ONE)
		# Raeder vorne
		for wx in [-22.0, 22.0]:
			var c := Vector2(wx, 28)
			draw_circle(c, 15.0, WOOD_DARK)
			draw_circle(c, 11.0, WOOD)
			for i in 4:
				draw_line(c, c + Vector2(11, 0).rotated(TAU * i / 4.0 + 0.4), WOOD_DARK, 2.5)
			draw_circle(c, 4.0, Color(0.85, 0.7, 0.2))


# --- Aufzug: Plattform faehrt hoch, kippt oben aus und faehrt wieder runter -----

class Lift extends AnimatableBody2D:
	const SPEED := 120.0
	const WAIT := 1.4
	const TIP := 26.0 # Grad
	const TIP_TIME := 1.5
	const THICK := 16.0
	var x := 360.0
	var top := 400.0
	var bottom := 800.0
	var w := 150.0
	var dir := 1
	var phase := 0.0
	var kullis: Array = []
	var on_ding: Callable
	var _t := 0.0
	var _cycle := 1.0
	var _travel := 1.0
	var _except: Array = []
	var _was_top := false

	func _ready() -> void:
		collision_layer = 1 | 4
		sync_to_physics = true
		var pm := PhysicsMaterial.new()
		pm.friction = 0.9
		physics_material_override = pm
		var cs := CollisionShape2D.new()
		var rs := RectangleShape2D.new()
		rs.size = Vector2(w, THICK)
		cs.shape = rs
		add_child(cs)
		setup()

	## Vor dem Einfuegen aufrufen: Startlage berechnen (mit sync_to_physics muss
	## die Lage schon beim Eintritt in den Baum stimmen).
	func setup() -> void:
		_travel = maxf(0.5, (bottom - top) / SPEED)
		_cycle = WAIT + _travel + TIP_TIME + _travel
		_t = phase * _cycle
		if not is_inside_tree():
			var st := pose(_t)
			transform = Transform2D(st[1], st[0])

	func _smooth(u: float) -> float:
		u = clampf(u, 0.0, 1.0)
		return u * u * (3.0 - 2.0 * u)

	## Lage der Plattform zur Zeit t: [Mitte, Drehung]
	func pose(t: float) -> Array:
		t = fposmod(t, _cycle)
		var y := bottom
		var tilt := 0.0
		if t < WAIT:
			y = bottom
		elif t < WAIT + _travel:
			y = lerpf(bottom, top, _smooth((t - WAIT) / _travel))
		elif t < WAIT + _travel + TIP_TIME:
			y = top
			var u := (t - WAIT - _travel) / TIP_TIME
			tilt = _smooth(clampf(minf(u / 0.3, (1.0 - u) / 0.3), 0.0, 1.0)) * deg_to_rad(TIP)
		else:
			y = lerpf(top, bottom, _smooth((t - WAIT - _travel - TIP_TIME) / _travel))
		if dir == 0 or tilt <= 0.0:
			return [Vector2(x, y), 0.0]
		# kippen wie ein Kipplaster: Drehpunkt an der Ausstiegsseite
		var rot := tilt * dir
		var hinge := Vector2(x + dir * w * 0.5, y)
		return [hinge + Vector2(-dir * w * 0.5, 0).rotated(rot), rot]

	func _physics_process(delta: float) -> void:
		_t += delta
		var st := pose(_t)
		var new_pos: Vector2 = st[0]
		var going_down := new_pos.y > position.y + 0.01
		# Kugeln unter der Plattform: durchlassen statt zerquetschen; sie landen oben drauf
		if going_down:
			for k in kullis:
				if not is_instance_valid(k) or k.eaten or k in _except:
					continue
				var off: Vector2 = k.global_position - new_pos
				if absf(off.x) < w * 0.5 + k.radius * 0.7 and off.y > 0.0 and off.y < k.radius + THICK * 0.5 + 8.0:
					add_collision_exception_with(k)
					_except.append(k)
		for k in _except.duplicate():
			if not is_instance_valid(k):
				_except.erase(k)
				continue
			var off2: Vector2 = k.global_position - new_pos
			if off2.y < -THICK * 0.5 or absf(off2.x) > w * 0.5 + k.radius + 12.0:
				remove_collision_exception_with(k)
				_except.erase(k)
		# Nur eine Zuweisung: mit sync_to_physics setzt Godot den Knoten nach jeder
		# Aenderung zurueck, eine zweite Zuweisung wuerde die alte Lage weitergeben.
		transform = Transform2D(st[1], new_pos)
		var ct := fposmod(_t, _cycle)
		var at_top := ct >= WAIT + _travel and ct < WAIT + _travel + TIP_TIME
		if at_top and not _was_top and on_ding.is_valid() and _rider():
			on_ding.call()
		_was_top = at_top

	## Faehrt gerade eine Kugel mit?
	func _rider() -> bool:
		for k in kullis:
			if is_instance_valid(k) and not k.eaten:
				var off: Vector2 = k.global_position - global_position
				if absf(off.x) < w * 0.5 + 4.0 and off.y < 0.0 and off.y > -(k.radius + THICK * 0.5 + 10.0):
					return true
		return false

	func _process(_delta: float) -> void:
		queue_redraw()

	func _draw() -> void:
		var hw := w * 0.5
		# Haltebuegel zum Seil
		var hook := Vector2(0, -46)
		draw_line(Vector2(-hw + 10, -6), hook, Color(0.3, 0.3, 0.36), 3.0)
		draw_line(Vector2(hw - 10, -6), hook, Color(0.3, 0.3, 0.36), 3.0)
		draw_circle(hook, 5.0, Color(0.3, 0.3, 0.36))
		# Plattform mit gelb-schwarzen Streifen
		draw_rect(Rect2(-hw, -THICK * 0.5, w, THICK), Color(0.15, 0.15, 0.18))
		var inner := Rect2(-hw + 2, -THICK * 0.5 + 2, w - 4, THICK - 4)
		draw_rect(inner, Color(1.0, 0.8, 0.15))
		var sx := inner.position.x - 12.0
		while sx < inner.end.x:
			var p0 := maxf(sx, inner.position.x)
			var p1 := minf(sx + 6.0, inner.end.x)
			var q0 := maxf(sx + 10.0, inner.position.x)
			var q1 := minf(sx + 16.0, inner.end.x)
			if p1 > p0 and q1 > q0:
				draw_colored_polygon(PackedVector2Array([Vector2(p0 + 0.0, inner.end.y), Vector2(p1, inner.end.y), Vector2(q1, inner.position.y), Vector2(q0, inner.position.y)]), Color(0.15, 0.15, 0.18))
			sx += 20.0
		draw_line(Vector2(-hw + 2, -THICK * 0.5 + 1), Vector2(hw - 2, -THICK * 0.5 + 1), Color(1, 1, 1, 0.5), 2.0)


## Schacht des Aufzugs: Schienen, Seilrolle und Seil. Wird vor dem Aufzug
## eingefuegt, damit er dahinter liegt.
class Shaft extends Node2D:
	var lift: Lift

	func _process(_delta: float) -> void:
		queue_redraw()

	func _draw() -> void:
		var x := lift.x
		var hw := lift.w * 0.5 + 6.0
		var y0 := lift.top - 150.0
		var y1 := lift.bottom + 8.0
		for s in [-1.0, 1.0]:
			var rx: float = x + s * hw
			draw_line(Vector2(rx, y0 + 20), Vector2(rx, y1), Color(0.3, 0.31, 0.38, 0.9), 6.0)
			draw_line(Vector2(rx - s * 1.5, y0 + 20), Vector2(rx - s * 1.5, y1), Color(0.75, 0.77, 0.84, 0.9), 2.0)
			var ry := y0 + 40.0
			while ry < y1:
				draw_circle(Vector2(rx, ry), 2.0, Color(0.25, 0.26, 0.32))
				ry += 48.0
		# Querbalken mit Seilrolle oben
		draw_rect(Rect2(x - hw - 4, y0 + 12, hw * 2.0 + 8, 10), Color(0.3, 0.31, 0.38))
		var wheel := Vector2(x, y0 + 14)
		var hook := lift.global_position + Vector2(0, -46).rotated(lift.rotation)
		draw_line(wheel, hook, Color(0.2, 0.2, 0.24), 2.5)
		draw_circle(wheel, 15.0, Color(0.3, 0.31, 0.38))
		draw_circle(wheel, 11.0, Color(0.8, 0.82, 0.88))
		var spin := lift.global_position.y / 11.0
		for i in 3:
			draw_line(wheel, wheel + Vector2(10, 0).rotated(spin + TAU * i / 3.0), Color(0.3, 0.31, 0.38), 2.5)
		draw_circle(wheel, 3.0, Color(0.3, 0.31, 0.38))
