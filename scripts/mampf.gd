extends Node2D
## Mampf: der hungrige Freund. Sobald ein Kulli ihn beruehrt, wird gefuttert.
## Der Ursprung dieses Knotens liegt in der Koerpermitte; FOOT ist der Abstand
## bis zum Boden.

signal fed(kulli: RigidBody2D)

const FOOT := 56.0
const HEIGHT := 150.0
const TEX_CLOSED := preload("res://assets/sprites/mampf_closed.png")
const TEX_OPEN := preload("res://assets/sprites/mampf_open.png")
const TEX_HAPPY := preload("res://assets/sprites/mampf_happy.png")

var kullis: Array = []
var happy := 0.0

var _area: Area2D
var _sprite: Sprite2D
var _t := 0.0
var _base := 1.0
var _pop := 0.0


func _ready() -> void:
	_area = Area2D.new()
	var shape := CircleShape2D.new()
	shape.radius = 52.0
	var cs := CollisionShape2D.new()
	cs.shape = shape
	cs.position = Vector2(0, 0)
	_area.add_child(cs)
	add_child(_area)
	_area.body_entered.connect(_on_body_entered)

	_sprite = Sprite2D.new()
	_sprite.texture = TEX_CLOSED
	_sprite.texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR
	_base = HEIGHT / TEX_CLOSED.get_height()
	# Skalieren und Huepfen rund um die Fuesse
	_sprite.offset = Vector2(0, -TEX_CLOSED.get_height() / 2.0)
	_sprite.position = Vector2(0, FOOT)
	add_child(_sprite)


func _on_body_entered(b) -> void:
	if b is RigidBody2D and b.has_method("reset_to_start") and not b.get("eaten"):
		fed.emit(b)


func celebrate() -> void:
	happy = 1.4
	_pop = 1.0


func _process(delta: float) -> void:
	_t += delta
	happy = maxf(0.0, happy - delta)
	_pop = maxf(0.0, _pop - delta * 3.0)

	var nearest := INF
	for k in kullis:
		if is_instance_valid(k) and not k.eaten:
			nearest = minf(nearest, k.global_position.distance_to(global_position))

	var sx := 1.0
	var sy := 1.0
	if happy > 0.0:
		_sprite.texture = TEX_HAPPY
		# Kauen: schnelles Quetschen
		var c := sin(_t * 18.0) * 0.06 * minf(happy, 1.0)
		sx += c
		sy -= c
	elif nearest < 240.0:
		_sprite.texture = TEX_OPEN
		var e := 0.04 * sin(_t * 9.0)
		sx -= e * 0.5
		sy += e
	else:
		_sprite.texture = TEX_CLOSED
		var b := 0.025 * sin(_t * 2.4)
		sx += b * 0.6
		sy -= b
	# Kurzes Aufploppen beim Futtern
	var pop := 0.18 * sin(_pop * PI) if _pop > 0.0 else 0.0
	_sprite.scale = Vector2(_base * (sx + pop), _base * (sy + pop))
