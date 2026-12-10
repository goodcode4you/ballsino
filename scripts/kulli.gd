extends RigidBody2D
## Kulli: eine kleine runde Kugelfigur, die mit echter Physik rollt.

const RADIUS := 22.0

var color := Color(1.0, 0.83, 0.2)
var look_target := Vector2.ZERO
var start_pos := Vector2.ZERO
var eaten := false
var draw_scale := 1.0

var _reset_requested := false


func _ready() -> void:
	can_sleep = false # sonst merkt der Kulli nicht, dass unter ihm Knete fehlt
	continuous_cd = RigidBody2D.CCD_MODE_CAST_SHAPE
	mass = 1.0

	var shape := CircleShape2D.new()
	shape.radius = RADIUS
	var cs := CollisionShape2D.new()
	cs.shape = shape
	add_child(cs)

	var mat := PhysicsMaterial.new()
	mat.bounce = 0.25
	mat.friction = 0.5
	physics_material_override = mat

	start_pos = global_position


## Setzt den Kulli an seinen Startpunkt zurueck (z. B. wenn er hinausfaellt).
func reset_to_start() -> void:
	_reset_requested = true


func _integrate_forces(state: PhysicsDirectBodyState2D) -> void:
	if _reset_requested:
		state.transform = Transform2D(0.0, start_pos)
		state.linear_velocity = Vector2.ZERO
		state.angular_velocity = 0.0
		_reset_requested = false


func _process(_delta: float) -> void:
	queue_redraw()


func _draw() -> void:
	var s := draw_scale
	if s <= 0.01:
		return
	# Der Koerper dreht sich mit, das Gesicht bleibt aufrecht.
	draw_set_transform(Vector2.ZERO, -rotation, Vector2(s, s))
	draw_circle(Vector2.ZERO, RADIUS, color)
	draw_arc(Vector2.ZERO, RADIUS - 1.5, 0.0, TAU, 40, color.darkened(0.35), 3.0)
	# Glanzpunkt
	draw_circle(Vector2(-8, -11), 5.0, Color(1, 1, 1, 0.45))

	var dir := (look_target - global_position)
	dir = dir.normalized() if dir.length() > 1.0 else Vector2.ZERO
	for ex in [-8.0, 8.0]:
		var eye := Vector2(ex, -4)
		draw_circle(eye, 6.5, Color.WHITE)
		draw_circle(eye + dir * 2.5, 3.2, Color(0.12, 0.1, 0.15))
	draw_arc(Vector2(0, 3), 9.0, 0.2 * PI, 0.8 * PI, 14, color.darkened(0.6), 2.5)
	draw_set_transform(Vector2.ZERO, 0.0, Vector2.ONE)
