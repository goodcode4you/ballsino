extends Node2D
## Mampf: der hungrige Freund. Sobald ein Kulli ihn beruehrt, wird gefuttert.

signal fed(kulli: RigidBody2D)

const RADIUS := 56.0

var mouth_open := 0.15
var happy := 0.0
var kullis: Array = []

var _area: Area2D
var _blink := 0.0


func _ready() -> void:
	_area = Area2D.new()
	var shape := CircleShape2D.new()
	shape.radius = RADIUS * 0.85
	var cs := CollisionShape2D.new()
	cs.shape = shape
	_area.add_child(cs)
	add_child(_area)
	_area.body_entered.connect(_on_body_entered)


func _on_body_entered(b) -> void:
	if b is RigidBody2D and b.has_method("reset_to_start") and not b.get("eaten"):
		fed.emit(b)


func celebrate() -> void:
	happy = 1.6


func _process(delta: float) -> void:
	var nearest := INF
	for k in kullis:
		if is_instance_valid(k) and not k.eaten:
			nearest = minf(nearest, k.global_position.distance_to(global_position))
	var target := 1.0 if nearest < 260.0 else 0.15
	mouth_open = lerpf(mouth_open, target, clampf(delta * 6.0, 0.0, 1.0))
	happy = maxf(0.0, happy - delta)
	_blink -= delta
	if _blink < -0.15:
		_blink = randf_range(2.0, 4.5)
	queue_redraw()


func _draw() -> void:
	var bounce := sin(Time.get_ticks_msec() / 1000.0 * 12.0) * 4.0 if happy > 0.0 else 0.0
	var o := Vector2(0, -bounce)
	var green := Color(0.42, 0.78, 0.38)
	draw_circle(o, RADIUS, green)
	draw_arc(o, RADIUS - 2, 0.0, TAU, 48, green.darkened(0.35), 4.0)
	draw_circle(o + Vector2(0, 18), RADIUS * 0.55, green.lightened(0.25))

	# Augen
	var eye_y := -20.0
	for ex in [-20.0, 20.0]:
		var eye := o + Vector2(ex, eye_y)
		if _blink < 0.0 or happy > 0.0:
			draw_arc(eye, 9.0, PI * 1.1, PI * 1.9, 10, Color(0.12, 0.1, 0.15), 4.0)
		else:
			draw_circle(eye, 11.0, Color.WHITE)
			draw_circle(eye + Vector2(0, 2), 5.5, Color(0.12, 0.1, 0.15))

	if happy > 0.0:
		# Zufriedenes Laecheln und rote Baeckchen
		draw_arc(o + Vector2(0, 6), 20.0, 0.15 * PI, 0.85 * PI, 16, Color(0.35, 0.12, 0.1), 5.0)
		draw_circle(o + Vector2(-36, 4), 8.0, Color(1.0, 0.45, 0.5, 0.6))
		draw_circle(o + Vector2(36, 4), 8.0, Color(1.0, 0.45, 0.5, 0.6))
	else:
		# Mund als Ellipse, oeffnet sich, wenn ein Kulli in der Naehe ist
		var mw := 24.0
		var mh := 5.0 + 22.0 * mouth_open
		var pts := PackedVector2Array()
		for i in range(24):
			var a := TAU * i / 24.0
			pts.append(o + Vector2(cos(a) * mw, 12.0 + sin(a) * mh))
		draw_colored_polygon(pts, Color(0.45, 0.1, 0.12))
		if mouth_open > 0.5:
			draw_circle(o + Vector2(0, 12.0 + mh * 0.5), mw * 0.45, Color(1.0, 0.5, 0.55))
