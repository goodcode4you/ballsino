extends RigidBody2D
## Kulli: eine runde Kugelfigur mit echter Physik.
## Die rote Kugel (hero) frisst kleinere Kullis und waechst dabei.
## Kullis, die gleich gross oder groesser sind als die rote Kugel, zeigen boese
## Augenbrauen und einen roten Ring: die fressen die rote Kugel.

signal bumped(strength: float)
signal touched(other: RigidBody2D)

const SKINS := {
	"yellow": preload("res://assets/sprites/kulli_yellow.png"),
	"blue": preload("res://assets/sprites/kulli_blue.png"),
	"red": preload("res://assets/sprites/kulli_red.png"),
	"green": preload("res://assets/sprites/kulli_green.png"),
}

var skin := "green"
var is_hero := false
var radius := 24.0: set = _set_radius
var danger := false # nur fuer Gruene: groesser als die rote Kugel?
var start_pos := Vector2.ZERO
var eaten := false
var draw_scale := 1.0

var _shape: CircleShape2D
var _sprite: Sprite2D
var _brows: Node2D
var _reset_requested := false
var _prev_vel := Vector2.ZERO
var _wob_t := 10.0
var _wob_amp := 0.0
var _t := 0.0


func _ready() -> void:
	can_sleep = false # sonst merkt der Kulli nicht, dass unter ihm Sand fehlt
	continuous_cd = RigidBody2D.CCD_MODE_CAST_SHAPE
	gravity_scale = 1.35
	angular_damp = 0.4

	_shape = CircleShape2D.new()
	var cs := CollisionShape2D.new()
	cs.shape = _shape
	add_child(cs)

	var mat := PhysicsMaterial.new()
	mat.bounce = 0.25
	mat.friction = 0.45
	physics_material_override = mat

	_sprite = Sprite2D.new()
	_sprite.texture = SKINS.get(skin, SKINS["green"])
	_sprite.texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR
	add_child(_sprite)

	# Boese Augenbrauen (in Bildkoordinaten des Sprites, 128 x 128)
	_brows = Node2D.new()
	for side in [-1.0, 1.0]:
		var l := Line2D.new()
		l.points = PackedVector2Array([Vector2(side * 36, -36), Vector2(side * 12, -26)])
		l.width = 8.0
		l.default_color = Color(0.15, 0.25, 0.1)
		l.begin_cap_mode = Line2D.LINE_CAP_ROUND
		l.end_cap_mode = Line2D.LINE_CAP_ROUND
		_brows.add_child(l)
	_brows.visible = false
	_sprite.add_child(_brows)

	if is_hero:
		contact_monitor = true
		max_contacts_reported = 8
		body_entered.connect(_on_body_entered)

	_set_radius(radius)
	start_pos = global_position
	_t = randf() * TAU


func _set_radius(r: float) -> void:
	radius = r
	if _shape == null:
		return
	_shape.radius = r
	mass = pow(r / 24.0, 2.0)


func _on_body_entered(b: Node) -> void:
	if b is RigidBody2D and b.has_method("reset_to_start"):
		touched.emit(b)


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


func _physics_process(_delta: float) -> void:
	if eaten:
		return
	var change := (_prev_vel - linear_velocity).length()
	if change > 220.0:
		var amt := clampf(change / 1500.0, 0.07, 0.3)
		if amt > _wob_amp * exp(-_wob_t * 7.0):
			_wob_amp = amt
			_wob_t = 0.0
		bumped.emit(change)
	_prev_vel = linear_velocity


func _process(delta: float) -> void:
	_wob_t += delta
	_t += delta
	var w := _wob_amp * cos(_wob_t * 26.0) * exp(-_wob_t * 7.0)
	var calm := 1.0 - clampf(linear_velocity.length() / 120.0, 0.0, 1.0)
	w += 0.025 * sin(_t * 3.0) * calm
	if danger and not eaten:
		w += 0.03 * sin(_t * 10.0) # zittert vor Hunger
	var base := (radius * 2.0 + 4.0) / _sprite.texture.get_width()
	var s := base * draw_scale
	_sprite.scale = Vector2(s * (1.0 + w), s * (1.0 - w))
	var lean := clampf(linear_velocity.x * 0.0009, -0.28, 0.28)
	_sprite.rotation = -rotation + lean
	_sprite.position = Vector2(0, radius * w).rotated(-rotation)
	_brows.visible = danger and not eaten
	queue_redraw()


func _draw() -> void:
	if danger and not eaten and draw_scale > 0.5:
		var a := 0.45 + 0.35 * sin(_t * 6.0)
		draw_arc(Vector2.ZERO, radius + 6.0, 0.0, TAU, 48, Color(1.0, 0.2, 0.2, a), 5.0)
	elif is_hero and not eaten:
		draw_arc(Vector2.ZERO, radius + 5.0, 0.0, TAU, 48, Color(1, 1, 1, 0.55), 3.0)
