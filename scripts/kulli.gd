extends RigidBody2D
## Kulli: eine kleine runde Kugelfigur, die mit echter Physik rollt.
## Das Gesicht bleibt aufrecht, beim Aufprall quetscht und federt der Kulli.

signal bumped(strength: float)

const RADIUS := 26.0
const SKINS := {
	"yellow": preload("res://assets/sprites/kulli_yellow.png"),
	"blue": preload("res://assets/sprites/kulli_blue.png"),
	"red": preload("res://assets/sprites/kulli_red.png"),
	"green": preload("res://assets/sprites/kulli_green.png"),
}

var skin := "yellow"
var start_pos := Vector2.ZERO
var eaten := false
var draw_scale := 1.0

var _sprite: Sprite2D
var _shadow: Sprite2D
var _reset_requested := false
var _prev_vel := Vector2.ZERO
var _wob_t := 10.0
var _wob_amp := 0.0
var _idle_t := 0.0
var _base_scale := 1.0


func _ready() -> void:
	can_sleep = false # sonst merkt der Kulli nicht, dass unter ihm Sand fehlt
	continuous_cd = RigidBody2D.CCD_MODE_CAST_SHAPE
	mass = 1.0
	gravity_scale = 1.35
	angular_damp = 0.4

	var shape := CircleShape2D.new()
	shape.radius = RADIUS
	var cs := CollisionShape2D.new()
	cs.shape = shape
	add_child(cs)

	var mat := PhysicsMaterial.new()
	mat.bounce = 0.3
	mat.friction = 0.45
	physics_material_override = mat

	_sprite = Sprite2D.new()
	_sprite.texture = SKINS.get(skin, SKINS["yellow"])
	_base_scale = (RADIUS * 2.0 + 4.0) / _sprite.texture.get_width()
	_sprite.scale = Vector2.ONE * _base_scale
	_sprite.texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR
	add_child(_sprite)

	start_pos = global_position
	_idle_t = randf() * TAU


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
	_idle_t += delta
	# Feder-Quetschen nach einem Aufprall, sonst sanftes Atmen
	var w := _wob_amp * cos(_wob_t * 26.0) * exp(-_wob_t * 7.0)
	var calm := 1.0 - clampf(linear_velocity.length() / 120.0, 0.0, 1.0)
	w += 0.025 * sin(_idle_t * 3.0) * calm
	var s := _base_scale * draw_scale
	_sprite.scale = Vector2(s * (1.0 + w), s * (1.0 - w))
	# Gesicht bleibt aufrecht und lehnt sich leicht in die Rollrichtung
	var lean := clampf(linear_velocity.x * 0.0009, -0.28, 0.28)
	_sprite.rotation = -rotation + lean
	# Beim Quetschen bleibt die Unterseite am Boden
	_sprite.position = Vector2(0, RADIUS * w).rotated(-rotation)
