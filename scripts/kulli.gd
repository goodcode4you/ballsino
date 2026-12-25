extends RigidBody2D
## Kulli: eine runde Kugelfigur mit echter Physik.
## Die gruene Kugel (hero, das bist du) frisst kleinere rote Kullis und waechst.
## Rote, die gleich gross oder groesser sind, zeigen boese Augenbrauen und einen
## dunkelroten Ring: die fressen die gruene Kugel.

signal bumped(strength: float)
signal touched(other: RigidBody2D)

const SKINS := {
	"yellow": preload("res://assets/sprites/kulli_yellow.png"),
	"blue": preload("res://assets/sprites/kulli_blue.png"),
	# Rot und Gruen ohne gemaltes Gesicht: das zeichnet gesicht.gd
	"red": preload("res://assets/sprites/kulli_red_koerper.png"),
	"green": preload("res://assets/sprites/kulli_green_koerper.png"),
	"giant": preload("res://assets/sprites/riese_koerper.png"),
}
const Gesicht := preload("res://scripts/gesicht.gd")

var skin := "red"
var is_hero := false
var is_giant := false # Riesenkugel (riese.gd)
var hat := "" # Zubehoer der gruenen Kugel (siehe huete.gd)
var _hat_node: Node2D
var radius := 24.0: set = _set_radius
var grow_to := 0.0 # Zielradius, waehrend die Kugel noch waechst
var _grow_tw: Tween
var danger := false # nur fuer Rote: groesser als die gruene Kugel?
var start_pos := Vector2.ZERO
var eaten := false
var draw_scale := 1.0

var _shape: CircleShape2D
var _sprite: Sprite2D
var _brows: Node2D
var face: Node2D # Gesicht (nur Rot und Gruen)
var _reset_requested := false
var _prev_vel := Vector2.ZERO
var _wob_t := 10.0
var _wob_amp := 0.0
var _wob_dir := Vector2.DOWN
var _t := 0.0
# Trampolin und Portal
var _launch_vel := Vector2.ZERO
var _launch := false
var portal_ready_at := 0.0
var _tele_target := Vector2.ZERO
var _tele_frames := 0
var held := false # steckt gerade in einer Kanone


func _ready() -> void:
	can_sleep = false # sonst merkt der Kulli nicht, dass unter ihm Sand fehlt
	continuous_cd = RigidBody2D.CCD_MODE_CAST_SHAPE
	gravity_scale = 0.9
	linear_damp = 0.8 # sanfter fallen, maximal etwa 1000 px/s
	angular_damp = 0.4
	collision_layer = 2 # Kugeln; Sand, Steine und Waende liegen auf Ebene 1
	collision_mask = 3

	_shape = CircleShape2D.new()
	var cs := CollisionShape2D.new()
	cs.shape = _shape
	add_child(cs)

	var mat := PhysicsMaterial.new()
	mat.bounce = 0.35
	mat.friction = 0.45
	physics_material_override = mat

	_sprite = Sprite2D.new()
	_sprite.texture = SKINS.get(skin, SKINS["red"])
	_sprite.texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR
	add_child(_sprite)

	if skin in ["red", "green", "giant"]:
		face = Gesicht.new()
		face.skin = "green" if skin == "green" else "red"
		face.scale = Vector2.ONE * _sprite.texture.get_width() / 128.0
		_sprite.add_child(face)

	# Boese Augenbrauen (in Bildkoordinaten des Sprites, 128 x 128)
	_brows = Node2D.new()
	for side in [-1.0, 1.0]:
		var l := Line2D.new()
		l.points = PackedVector2Array([Vector2(side * 36, -36), Vector2(side * 12, -26)])
		l.width = 8.0
		l.default_color = Color(0.3, 0.04, 0.04)
		l.begin_cap_mode = Line2D.LINE_CAP_ROUND
		l.end_cap_mode = Line2D.LINE_CAP_ROUND
		_brows.add_child(l)
	_brows.visible = false
	_sprite.add_child(_brows)

	if is_hero and hat != "":
		wear(hat)

	if is_hero:
		contact_monitor = true
		max_contacts_reported = 32
		body_entered.connect(_on_body_entered)

	_set_radius(radius)
	start_pos = global_position
	_t = randf() * TAU


## Radius, den die Kugel gleich haben wird (zaehlt fuers Fressen).
func size() -> float:
	return maxf(radius, grow_to)


func _set_radius(r: float) -> void:
	radius = r
	if _shape == null:
		return
	_shape.radius = r
	mass = pow(r / 24.0, 2.0)


func _on_body_entered(b: Node) -> void:
	if b is RigidBody2D and b.has_method("reset_to_start"):
		touched.emit(b)


## Anderes Zubehoer aufsetzen.
func wear(id: String) -> void:
	if _hat_node:
		_hat_node.queue_free()
	_hat_node = load("res://scripts/huete.gd").new()
	_hat_node.kind = id
	_sprite.add_child(_hat_node)


## Setzt den Kulli an seinen Startpunkt zurueck (z. B. wenn er hinausfaellt).
func reset_to_start() -> void:
	_reset_requested = true


func _integrate_forces(state: PhysicsDirectBodyState2D) -> void:
	if _reset_requested:
		state.transform = Transform2D(0.0, start_pos)
		state.linear_velocity = Vector2.ZERO
		state.angular_velocity = 0.0
		_reset_requested = false
		call_deferred("reset_physics_interpolation")
	if _tele_frames > 0:
		_tele_frames -= 1
		if state.transform.origin.distance_to(_tele_target) > 250.0:
			state.transform = Transform2D(0.0, _tele_target)
			state.linear_velocity = Vector2(0, 60)
			state.angular_velocity = 0.0
			if OS.get_cmdline_user_args().size() > 0:
				print("TEST Portal-Wurf abgefangen")
	if _launch:
		state.linear_velocity = _launch_vel
		_launch = false


## Gesicht: kurze Stimmung (mampf, juhu, staunen, schwindlig)
func emote(m: String, dur: float) -> void:
	if face:
		face.emote(m, dur)


## Trampolin: Geschwindigkeit setzen (wird im naechsten Physikschritt uebernommen).
func launch(vel: Vector2) -> void:
	emote("juhu", 0.9)
	_launch_vel = vel
	_launch = true
	_wob_amp = -0.35
	_wob_dir = vel.normalized()
	_wob_t = 0.0


## Kanone: Die Kugel verschwindet im Rohr und haelt still, bis geschossen wird.
func hold_in(at: Vector2) -> void:
	held = true
	emote("staunen", 1.2)
	freeze = true
	collision_layer = 0
	collision_mask = 0
	_place(at)
	var tw := create_tween()
	tw.tween_property(self, "draw_scale", 0.0, 0.14).set_ease(Tween.EASE_IN)


## Kanone: Die Kugel fliegt aus dem Rohr.
func shoot_out(at: Vector2, vel: Vector2) -> void:
	_place(at)
	collision_layer = 2
	collision_mask = 3
	freeze = false
	held = false
	_prev_vel = vel
	draw_scale = 0.45
	var tw := create_tween()
	tw.tween_property(self, "draw_scale", 1.0, 0.2).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)
	launch(vel)


## Direkt beim Physik-Server versetzen (wie beim Portal, ohne Kollisionsvorhersage).
func _place(at: Vector2) -> void:
	PhysicsServer2D.body_set_state(get_rid(), PhysicsServer2D.BODY_STATE_TRANSFORM, Transform2D(rotation, at))
	PhysicsServer2D.body_set_state(get_rid(), PhysicsServer2D.BODY_STATE_LINEAR_VELOCITY, Vector2.ZERO)
	global_position = at
	reset_physics_interpolation()


## Portal: an eine andere Stelle springen, kommt sanft heraus.
func teleport(to: Vector2) -> void:
	emote("staunen", 0.8)
	# Direkt beim Physik-Server versetzen, nicht in _integrate_forces: dort haelt
	# die Kollisionsvorhersage (CCD) den Sprung fuer eine Bewegung durch Stein und
	# Sand und schleudert die Kugel weit aus dem Feld (sie landet dann am Start).
	PhysicsServer2D.body_set_state(get_rid(), PhysicsServer2D.BODY_STATE_TRANSFORM, Transform2D(rotation, to))
	PhysicsServer2D.body_set_state(get_rid(), PhysicsServer2D.BODY_STATE_LINEAR_VELOCITY, Vector2(0, 60))
	global_position = to
	reset_physics_interpolation()
	# Ein paar Schritte lang aufpassen: In seltenen Faellen wirft die Physik die
	# Kugel direkt nach dem Sprung tausende Pixel weit weg (dann landete sie am Start).
	_tele_target = to
	_tele_frames = 8


func _physics_process(_delta: float) -> void:
	if eaten:
		return
	if held:
		_prev_vel = Vector2.ZERO
		return
	if _launch:
		return # Abschuss wird erst im naechsten Physikschritt uebernommen
	var change := (_prev_vel - linear_velocity).length()
	if change > 220.0:
		var amt := clampf(change / 1200.0, 0.1, 0.38)
		if amt > absf(_wob_amp) * exp(-_wob_t * 5.0):
			_wob_amp = -amt # zuerst gestaucht in Aufprallrichtung
			_wob_dir = (_prev_vel - linear_velocity).normalized()
			_wob_t = 0.0
		bumped.emit(change)
		if change > 1150.0:
			emote("schwindlig", 0.9)
	_prev_vel = linear_velocity


func _process(delta: float) -> void:
	_wob_t += delta
	_t += delta
	var speed := linear_velocity.length()
	var calm := 1.0 - clampf(speed / 140.0, 0.0, 1.0)

	# Gummi-Verformung als Summe von Dehnungen: jede Dehnung streckt entlang
	# einer Richtung n um k und staucht quer dazu um k.
	var a := 1.0
	var b := 0.0
	var d := 1.0
	var parts := []
	# 1. Beim Rollen und Fallen in Bewegungsrichtung lang gezogen
	if speed > 30.0:
		parts.append([linear_velocity / speed, clampf(speed / 1600.0, 0.0, 0.2)])
	# 2. In Ruhe sackt die Kugel unter ihrem Gewicht etwas zusammen und atmet
	var g := get_gravity()
	var gn := g.normalized() if g.length() > 1.0 else Vector2.DOWN
	parts.append([gn, (-0.075 + 0.02 * sin(_t * 3.0)) * calm])
	# 3. Nach einem Aufprall wabbelt sie nach
	parts.append([_wob_dir, _wob_amp * cos(_wob_t * 19.0) * exp(-_wob_t * 5.0)])
	# 4. Gefaehrliche zittern vor Hunger
	if danger and not eaten:
		parts.append([Vector2.RIGHT, 0.035 * sin(_t * 11.0)])
	for p in parts:
		var n: Vector2 = p[0]
		var k: float = p[1]
		a += k * (2.0 * n.x * n.x - 1.0)
		b += k * (2.0 * n.x * n.y)
		d += k * (2.0 * n.y * n.y - 1.0)
	var deform := Transform2D(Vector2(a, b), Vector2(b, d), Vector2.ZERO)

	var base := (radius * 2.0 + 4.0) / _sprite.texture.get_width() * draw_scale
	var lean := clampf(linear_velocity.x * 0.0009, -0.28, 0.28)
	var face_tf := Transform2D(lean, Vector2(base, base), 0.0, Vector2.ZERO)
	# Gesicht bleibt aufrecht: Drehung des Koerpers wieder herausnehmen
	var local := Transform2D(-rotation, Vector2.ZERO) * deform * face_tf
	# Beim Zusammensacken bleibt die Unterseite am Boden
	local.origin = Vector2.ZERO
	_sprite.transform = local
	if face:
		face.angry = danger and not eaten
	else:
		_brows.visible = danger and not eaten
	queue_redraw()


func _draw() -> void:
	if danger and not eaten and draw_scale > 0.5:
		var a := 0.45 + 0.35 * sin(_t * 6.0)
		draw_arc(Vector2.ZERO, radius + 6.0, 0.0, TAU, 48, Color(0.55, 0.0, 0.1, a), 5.0)
