extends Node2D
## Hauptszene: baut Level, Knoepfe und Steuerung auf.

const KneteScript := preload("res://scripts/knete.gd")
const KulliScript := preload("res://scripts/kulli.gd")
const MampfScript := preload("res://scripts/mampf.gd")
const Levels := preload("res://scripts/levels.gd")

const FIELD := Vector2i(720, 1280)
const WALL := 20.0
const FLOOR_Y := 1240.0
const BG_COLOR := Color(0.62, 0.85, 0.98)
const STONE_COLOR := Color(0.58, 0.55, 0.66)
const FRAME_COLOR := Color(0.55, 0.38, 0.25)

var level_index := 0
var level_root: Node2D
var knete
var mampf
var kullis: Array = []
var fed_count := 0
var level_done := false

var _dragging := false
var _last_pos := Vector2.ZERO
var _stones: Array = []

var _ui: CanvasLayer
var _level_label: Label
var _hint_label: Label
var _win_box: Control
var _hint_time := 0.0


func _ready() -> void:
	RenderingServer.set_default_clear_color(BG_COLOR)
	_build_ui()
	_load_level(0)


# ---------------------------------------------------------------- Level

func _load_level(index: int) -> void:
	if level_root:
		level_root.queue_free()
	level_index = index
	fed_count = 0
	level_done = false
	kullis.clear()
	_dragging = false
	var data: Dictionary = Levels.ALL[index]

	level_root = Node2D.new()
	add_child(level_root)
	move_child(level_root, 0)

	_stones.clear()
	for s in data["stones"]:
		_stones.append(PackedVector2Array(s))

	knete = KneteScript.new()
	level_root.add_child(knete)
	knete.setup(FIELD, data["dough"], _stones, data["dough_color"])

	_add_walls_and_stones()

	mampf = MampfScript.new()
	mampf.position = data["mampf"]
	level_root.add_child(mampf)
	mampf.fed.connect(_on_fed)

	for k in data["kullis"]:
		var kulli = KulliScript.new()
		kulli.position = k["pos"]
		kulli.color = k["color"]
		kulli.look_target = mampf.position
		level_root.add_child(kulli)
		kullis.append(kulli)
	mampf.kullis = kullis

	_level_label.text = "Level %d / %d" % [index + 1, Levels.ALL.size()]
	_hint_label.text = data["hint"]
	_hint_label.visible = true
	_hint_time = 0.0
	_win_box.visible = false
	queue_redraw()


func _add_walls_and_stones() -> void:
	var walls := StaticBody2D.new()
	var mat := PhysicsMaterial.new()
	mat.friction = 0.6
	walls.physics_material_override = mat
	level_root.add_child(walls)
	# links, rechts, Boden, Decke
	_add_rect_shape(walls, Rect2(-100, -200, 100 + WALL, FIELD.y + 400))
	_add_rect_shape(walls, Rect2(FIELD.x - WALL, -200, 100 + WALL, FIELD.y + 400))
	_add_rect_shape(walls, Rect2(-100, FLOOR_Y, FIELD.x + 200, 200))
	_add_rect_shape(walls, Rect2(-100, -300, FIELD.x + 200, 300))
	for poly in _stones:
		var cp := CollisionPolygon2D.new()
		cp.polygon = poly
		walls.add_child(cp)


func _add_rect_shape(body: StaticBody2D, r: Rect2) -> void:
	var shape := RectangleShape2D.new()
	shape.size = r.size
	var cs := CollisionShape2D.new()
	cs.shape = shape
	cs.position = r.get_center()
	body.add_child(cs)


func _draw() -> void:
	# Steine und Holzrahmen. Die Knete zeichnet sich selbst.
	for poly in _stones:
		draw_colored_polygon(poly, STONE_COLOR)
		var outline: PackedVector2Array = poly.duplicate()
		outline.append(poly[0])
		draw_polyline(outline, STONE_COLOR.darkened(0.3), 4.0)
	draw_rect(Rect2(0, 0, WALL, FIELD.y), FRAME_COLOR)
	draw_rect(Rect2(FIELD.x - WALL, 0, WALL, FIELD.y), FRAME_COLOR)
	draw_rect(Rect2(0, FLOOR_Y, FIELD.x, FIELD.y - FLOOR_Y), Color(0.45, 0.72, 0.35))


func _process(delta: float) -> void:
	# Sicherheitsnetz: faellt ein Kulli aus dem Feld, huepft er zurueck zum Start.
	for k in kullis:
		if is_instance_valid(k) and not k.eaten:
			if k.global_position.y > FIELD.y + 60 or k.global_position.x < -60 or k.global_position.x > FIELD.x + 60:
				k.reset_to_start()
	# Hinweis sanft pulsieren lassen
	if _hint_label.visible:
		_hint_time += delta
		_hint_label.modulate.a = 0.65 + 0.35 * sin(_hint_time * 4.0)


# ---------------------------------------------------------------- Steuerung

func _unhandled_input(event: InputEvent) -> void:
	if level_done or knete == null:
		return
	if event is InputEventScreenTouch:
		var touch := event as InputEventScreenTouch
		if touch.index != 0:
			return
		if touch.pressed:
			_dragging = true
			_last_pos = touch.position
			if knete.dig_line(_last_pos, _last_pos):
				_hint_label.visible = false
		else:
			_dragging = false
	elif event is InputEventScreenDrag and _dragging:
		var drag := event as InputEventScreenDrag
		if drag.index != 0:
			return
		if knete.dig_line(_last_pos, drag.position):
			_hint_label.visible = false
		_last_pos = drag.position


# ---------------------------------------------------------------- Futtern

func _on_fed(kulli) -> void:
	if kulli.eaten:
		return
	kulli.eaten = true
	kulli.set_deferred("freeze", true)
	kulli.set_deferred("collision_layer", 0)
	kulli.set_deferred("collision_mask", 0)
	mampf.celebrate()
	var tw := create_tween()
	tw.set_parallel(true)
	tw.tween_property(kulli, "global_position", mampf.global_position + Vector2(0, 12), 0.35)
	tw.tween_property(kulli, "draw_scale", 0.0, 0.35)
	tw.chain().tween_callback(kulli.queue_free)

	fed_count += 1
	if fed_count >= kullis.size():
		level_done = true
		_burst_confetti(mampf.global_position)
		get_tree().create_timer(1.2).timeout.connect(_show_win)


func _burst_confetti(at: Vector2) -> void:
	var p := CPUParticles2D.new()
	p.position = at
	p.one_shot = true
	p.amount = 90
	p.lifetime = 2.0
	p.explosiveness = 0.95
	p.direction = Vector2(0, -1)
	p.spread = 55.0
	p.initial_velocity_min = 450.0
	p.initial_velocity_max = 800.0
	p.gravity = Vector2(0, 900)
	p.angular_velocity_min = -360.0
	p.angular_velocity_max = 360.0
	p.scale_amount_min = 6.0
	p.scale_amount_max = 11.0
	var g := Gradient.new()
	g.offsets = PackedFloat32Array([0.0, 0.25, 0.5, 0.75, 1.0])
	g.colors = PackedColorArray([
		Color(1.0, 0.4, 0.5), Color(1.0, 0.83, 0.2), Color(0.4, 0.85, 0.45),
		Color(0.35, 0.65, 1.0), Color(0.75, 0.5, 1.0)])
	p.color_initial_ramp = g
	level_root.add_child(p)
	p.emitting = true


# ---------------------------------------------------------------- Oberflaeche

func _build_ui() -> void:
	_ui = CanvasLayer.new()
	add_child(_ui)

	_level_label = Label.new()
	_level_label.position = Vector2(30, 40)
	_level_label.add_theme_font_size_override("font_size", 36)
	_level_label.add_theme_color_override("font_color", Color(0.15, 0.25, 0.4))
	_ui.add_child(_level_label)

	var restart := _make_button("Nochmal", Vector2(470, 28), Vector2(220, 80))
	restart.pressed.connect(func(): _load_level(level_index))
	_ui.add_child(restart)

	_hint_label = Label.new()
	_hint_label.position = Vector2(0, 150)
	_hint_label.size = Vector2(FIELD.x, 80)
	_hint_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_hint_label.add_theme_font_size_override("font_size", 48)
	_hint_label.add_theme_color_override("font_color", Color.WHITE)
	_hint_label.add_theme_color_override("font_outline_color", Color(0.2, 0.3, 0.5))
	_hint_label.add_theme_constant_override("outline_size", 12)
	_hint_label.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_ui.add_child(_hint_label)

	_win_box = Control.new()
	_win_box.size = Vector2(FIELD)
	_win_box.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_ui.add_child(_win_box)
	var shade := ColorRect.new()
	shade.color = Color(0, 0, 0, 0.25)
	shade.size = Vector2(FIELD)
	shade.mouse_filter = Control.MOUSE_FILTER_STOP
	_win_box.add_child(shade)
	var title := Label.new()
	title.text = "Super gemacht!"
	title.position = Vector2(0, 470)
	title.size = Vector2(FIELD.x, 100)
	title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	title.add_theme_font_size_override("font_size", 72)
	title.add_theme_color_override("font_color", Color.WHITE)
	title.add_theme_color_override("font_outline_color", Color(0.9, 0.4, 0.5))
	title.add_theme_constant_override("outline_size", 16)
	_win_box.add_child(title)
	var next := _make_button("Weiter", Vector2(210, 620), Vector2(300, 120))
	next.pressed.connect(func(): _load_level((level_index + 1) % Levels.ALL.size()))
	_win_box.add_child(next)
	_win_box.visible = false


func _make_button(text: String, pos: Vector2, size: Vector2) -> Button:
	var b := Button.new()
	b.text = text
	b.position = pos
	b.size = size
	b.add_theme_font_size_override("font_size", 40)
	var normal := StyleBoxFlat.new()
	normal.bg_color = Color(1.0, 0.75, 0.25)
	normal.set_corner_radius_all(40)
	normal.border_color = Color(0.8, 0.5, 0.1)
	normal.set_border_width_all(4)
	var pressed := normal.duplicate()
	pressed.bg_color = Color(1.0, 0.65, 0.15)
	b.add_theme_stylebox_override("normal", normal)
	b.add_theme_stylebox_override("hover", normal)
	b.add_theme_stylebox_override("pressed", pressed)
	b.add_theme_stylebox_override("focus", normal)
	b.add_theme_color_override("font_color", Color(0.35, 0.2, 0.05))
	b.add_theme_color_override("font_hover_color", Color(0.35, 0.2, 0.05))
	b.add_theme_color_override("font_pressed_color", Color(0.35, 0.2, 0.05))
	return b


func _show_win() -> void:
	_win_box.visible = true
