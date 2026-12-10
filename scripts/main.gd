extends Node2D
## Hauptszene: baut Level, Knoepfe, Steuerung, Geraeusche und Effekte auf.

const KneteScript := preload("res://scripts/knete.gd")
const KulliScript := preload("res://scripts/kulli.gd")
const Levels := preload("res://scripts/levels.gd")

const TEX_BG := preload("res://assets/sprites/garten.jpg")
const TEX_STONE := preload("res://assets/textures/stone.png")
const SND_DIG := preload("res://assets/sounds/dig.wav")
const SND_PLOP := preload("res://assets/sounds/plop.wav")
const SND_CHOMP := preload("res://assets/sounds/chomp.wav")
const SND_YAY := preload("res://assets/sounds/yay.wav")
const SND_TAP := preload("res://assets/sounds/tap.wav")

const FIELD := Vector2i(720, 1280)
const WALL := 20.0
const FLOOR_Y := 1240.0

var level_index := 0
var level_root: Node2D
var knete
var hero
var kullis: Array = [] # alle Kugeln, die rote zuerst
var greens: Array = []
var level_done := false
var _load_id := 0

var _dragging := false
var _last_pos := Vector2.ZERO
var _stones: Array = []
var _crumbs: CPUParticles2D
var _crumb_timer := 0.0
var _dig_sound_cd := 0.0
var _buzz_cd := 0.0
var _plop_cd := 0.0
var _players: Array = []

var _ui: CanvasLayer
var _level_label: Label
var _hint_label: Label
var _win_box: Control
var _win_title: Label
var _lose_label: Label
var _hint_time := 0.0


func _ready() -> void:
	RenderingServer.set_default_clear_color(Color(0.62, 0.85, 0.98))
	for i in range(6):
		var p := AudioStreamPlayer.new()
		add_child(p)
		_players.append(p)
	_build_ui()
	_load_level(0)
	_maybe_screenshot()


## Nur fuer die automatische Pruefung: `-- --screenshot=pfad.png [--level=N]`
## wischt einen Weg frei, wartet kurz und speichert ein Bildschirmfoto.
func _maybe_screenshot() -> void:
	var path := ""
	for arg in OS.get_cmdline_user_args():
		if arg.begins_with("--screenshot="):
			path = arg.trim_prefix("--screenshot=")
		elif arg.begins_with("--level="):
			_load_level(int(arg.trim_prefix("--level=")))
	if path == "":
		return
	await get_tree().create_timer(0.5).timeout
	var k = kullis[0]
	_dig(k.position + Vector2(0, 30), k.position + Vector2(40, 260))
	_dig(k.position + Vector2(40, 260), k.position + Vector2(120, 420))
	await get_tree().create_timer(1.2).timeout
	get_viewport().get_texture().get_image().save_png(path)
	get_tree().quit()


# ---------------------------------------------------------------- Ton und Vibration

func _play(stream: AudioStream, volume_db := 0.0, pitch := 1.0) -> void:
	for p in _players:
		if not p.playing:
			p.stream = stream
			p.volume_db = volume_db
			p.pitch_scale = pitch
			p.play()
			return


func _buzz(ms: int) -> void:
	if OS.has_feature("mobile"):
		Input.vibrate_handheld(ms)


# ---------------------------------------------------------------- Level

func _load_level(index: int) -> void:
	if level_root:
		level_root.queue_free()
	level_index = index
	_load_id += 1
	level_done = false
	kullis.clear()
	greens.clear()
	_dragging = false
	var data: Dictionary = Levels.ALL[index]

	level_root = Node2D.new()
	add_child(level_root)
	move_child(level_root, 0)

	var bg := Sprite2D.new()
	bg.texture = TEX_BG
	bg.centered = false
	level_root.add_child(bg)

	_stones.clear()
	for s in data["stones"]:
		_stones.append(PackedVector2Array(s))

	var holes := [[Vector2(data["hero"]["pos"]), float(data["hero"]["r"]) + 5.0]]
	for g in data["greens"]:
		holes.append([Vector2(g["pos"]), float(g["r"]) + 5.0])
	knete = KneteScript.new()
	level_root.add_child(knete)
	knete.setup(FIELD, data["dough"], _stones, data["dough_color"], holes)

	_add_walls_and_stones()

	_crumbs = _make_crumbs(data["dough_color"])
	level_root.add_child(_crumbs)

	for g in data["greens"]:
		var k = KulliScript.new()
		k.position = g["pos"]
		k.radius = g["r"]
		k.skin = "red"
		level_root.add_child(k)
		k.bumped.connect(_on_bumped)
		greens.append(k)

	hero = KulliScript.new()
	hero.position = data["hero"]["pos"]
	hero.radius = data["hero"]["r"]
	hero.skin = "green"
	hero.is_hero = true
	level_root.add_child(hero)
	hero.bumped.connect(_on_bumped)
	hero.touched.connect(_on_touched)
	kullis.append(hero)
	kullis.append_array(greens)
	_update_danger()

	_level_label.text = "Level %d / %d" % [index + 1, Levels.ALL.size()]
	_hint_label.text = data["hint"]
	_hint_label.visible = true
	_hint_time = 0.0
	_win_box.visible = false
	_lose_label.visible = false


func _add_walls_and_stones() -> void:
	var walls := StaticBody2D.new()
	var pm := PhysicsMaterial.new()
	pm.friction = 0.6
	walls.physics_material_override = pm
	level_root.add_child(walls)
	# unsichtbare Grenzen: links, rechts, Boden, Decke
	_add_rect_shape(walls, Rect2(-100, -200, 100 + WALL, FIELD.y + 400))
	_add_rect_shape(walls, Rect2(FIELD.x - WALL, -200, 100 + WALL, FIELD.y + 400))
	_add_rect_shape(walls, Rect2(-100, FLOOR_Y, FIELD.x + 200, 200))
	_add_rect_shape(walls, Rect2(-100, -300, FIELD.x + 200, 300))

	# sichtbarer Rahmen und Steine mit Steintextur
	var frame := [
		PackedVector2Array([Vector2(0, 120), Vector2(WALL, 120), Vector2(WALL, FIELD.y), Vector2(0, FIELD.y)]),
		PackedVector2Array([Vector2(FIELD.x - WALL, 120), Vector2(FIELD.x, 120), Vector2(FIELD.x, FIELD.y), Vector2(FIELD.x - WALL, FIELD.y)]),
		PackedVector2Array([Vector2(0, FLOOR_Y), Vector2(FIELD.x, FLOOR_Y), Vector2(FIELD.x, FIELD.y), Vector2(0, FIELD.y)]),
	]
	for poly in frame:
		_add_stone_visual(poly, false)
	for poly in _stones:
		var cp := CollisionPolygon2D.new()
		cp.polygon = poly
		walls.add_child(cp)
		_add_stone_visual(poly, true)


func _add_stone_visual(poly: PackedVector2Array, with_shadow: bool) -> void:
	if with_shadow:
		var sh := Polygon2D.new()
		sh.polygon = poly
		sh.color = Color(0.1, 0.05, 0.2, 0.22)
		sh.position = Vector2(0, 7)
		level_root.add_child(sh)
	var p := Polygon2D.new()
	p.polygon = poly
	p.uv = poly
	p.texture = TEX_STONE
	p.texture_repeat = CanvasItem.TEXTURE_REPEAT_ENABLED
	level_root.add_child(p)
	var line := Line2D.new()
	var pts := poly.duplicate()
	pts.append(poly[0])
	line.points = pts
	line.width = 4.0
	line.default_color = Color(0.32, 0.28, 0.42)
	line.joint_mode = Line2D.LINE_JOINT_ROUND
	line.begin_cap_mode = Line2D.LINE_CAP_ROUND
	line.end_cap_mode = Line2D.LINE_CAP_ROUND
	level_root.add_child(line)


func _add_rect_shape(body: StaticBody2D, r: Rect2) -> void:
	var shape := RectangleShape2D.new()
	shape.size = r.size
	var cs := CollisionShape2D.new()
	cs.shape = shape
	cs.position = r.get_center()
	body.add_child(cs)


func _make_crumbs(color: Color) -> CPUParticles2D:
	var p := CPUParticles2D.new()
	p.emitting = false
	p.local_coords = false
	p.amount = 48
	p.lifetime = 0.7
	p.emission_shape = CPUParticles2D.EMISSION_SHAPE_SPHERE
	p.emission_sphere_radius = 18.0
	p.direction = Vector2(0, -1)
	p.spread = 70.0
	p.initial_velocity_min = 60.0
	p.initial_velocity_max = 190.0
	p.gravity = Vector2(0, 1100)
	p.scale_amount_min = 3.0
	p.scale_amount_max = 6.0
	var g := Gradient.new()
	g.offsets = PackedFloat32Array([0.0, 1.0])
	g.colors = PackedColorArray([color.darkened(0.05), color.lightened(0.25)])
	p.color_initial_ramp = g
	var fade := Gradient.new()
	fade.offsets = PackedFloat32Array([0.0, 0.7, 1.0])
	fade.colors = PackedColorArray([Color.WHITE, Color.WHITE, Color(1, 1, 1, 0)])
	p.color_ramp = fade
	return p


func _process(delta: float) -> void:
	_dig_sound_cd -= delta
	_buzz_cd -= delta
	_plop_cd -= delta
	_crumb_timer -= delta
	if _crumbs and _crumb_timer <= 0.0:
		_crumbs.emitting = false
	# Sicherheitsnetz: faellt ein Kulli aus dem Feld, huepft er zurueck zum Start.
	for k in kullis:
		if is_instance_valid(k) and not k.eaten:
			if k.global_position.y > FIELD.y + 60 or k.global_position.x < -60 or k.global_position.x > FIELD.x + 60:
				k.reset_to_start()
	if hero and is_instance_valid(hero) and not hero.eaten:
		_update_danger()
		knete.brush_radius = maxf(KneteScript.BRUSH_RADIUS, hero.radius + 16.0)
	# Hinweis sanft pulsieren lassen
	if _hint_label.visible:
		_hint_time += delta
		var s := 1.0 + 0.05 * sin(_hint_time * 4.0)
		_hint_label.scale = Vector2(s, s)


# ---------------------------------------------------------------- Kippen

const MAX_TILT := 0.96 # etwa 55 Grad
var _tilt := 0.0


## Die Schwerkraft folgt der Neigung des Handys (nur seitlich, hoechstens 45 Grad).
func _physics_process(_delta: float) -> void:
	var g := Input.get_gravity()
	if g.length() < 0.5:
		g = Input.get_accelerometer()
	var target := 0.0
	if g.length() > 0.5:
		target = asin(clampf(g.x / 9.81, -1.0, 1.0)) * 1.3 # schon leichtes Kippen wirkt
		if absf(target) < deg_to_rad(4.0):
			target = 0.0
		target = clampf(target, -MAX_TILT, MAX_TILT)
	_tilt = lerpf(_tilt, target, 0.12)
	var dir := Vector2(sin(_tilt), cos(_tilt))
	PhysicsServer2D.area_set_param(get_world_2d().space, PhysicsServer2D.AREA_PARAM_GRAVITY_VECTOR, dir)
	_check_touches()


## Beruehren per Abstand pruefen: zuverlaessiger als die Kontaktmeldungen der
## Physik, die bei viel Sand rundherum Kontakte verpassen koennen.
func _check_touches() -> void:
	if level_done or hero == null or not is_instance_valid(hero) or hero.eaten:
		return
	for g in greens.duplicate():
		if level_done:
			return
		if is_instance_valid(g) and not g.eaten:
			if hero.global_position.distance_to(g.global_position) <= hero.radius + g.radius + 3.0:
				_on_touched(g)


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
			_dig(_last_pos, _last_pos)
		else:
			_dragging = false
	elif event is InputEventScreenDrag and _dragging:
		var drag := event as InputEventScreenDrag
		if drag.index != 0:
			return
		_dig(_last_pos, drag.position)
		_last_pos = drag.position


func _dig(a: Vector2, b: Vector2) -> void:
	var removed: int = knete.dig_line(a, b)
	if removed <= 0:
		return
	_hint_label.visible = false
	_crumbs.global_position = b
	_crumbs.emitting = true
	_crumb_timer = 0.08
	if _dig_sound_cd <= 0.0:
		_play(SND_DIG, -6.0, randf_range(0.85, 1.2))
		_dig_sound_cd = 0.09
	if _buzz_cd <= 0.0:
		_buzz(8)
		_buzz_cd = 0.12


func _on_bumped(strength: float) -> void:
	if strength > 320.0 and _plop_cd <= 0.0:
		_play(SND_PLOP, clampf(-14.0 + strength / 120.0, -14.0, 0.0), randf_range(0.9, 1.15))
		_plop_cd = 0.12


# ---------------------------------------------------------------- Fressen

const GROWTH := 0.7


func _update_danger() -> void:
	for g in greens:
		if is_instance_valid(g) and not g.eaten:
			g.danger = g.radius >= hero.size()


func _on_touched(other) -> void:
	if level_done or hero.eaten or other.eaten:
		return
	if hero.size() > other.radius:
		_eat(hero, other)
		greens.erase(other)
		_update_danger()
		if greens.is_empty():
			level_done = true
			_burst_confetti(hero.global_position + Vector2(0, -20))
			get_tree().create_timer(0.35).timeout.connect(_play.bind(SND_YAY, 0.0, 1.0))
			get_tree().create_timer(1.1).timeout.connect(_show_win_if_same.bind(_load_id))
	else:
		_eat(other, hero)
		level_done = true
		_lose_label.visible = true
		_lose_label.scale = Vector2(0.3, 0.3)
		var tw := create_tween()
		tw.tween_property(_lose_label, "scale", Vector2.ONE, 0.45).set_trans(Tween.TRANS_ELASTIC).set_ease(Tween.EASE_OUT)
		get_tree().create_timer(1.8).timeout.connect(_restart_if_same.bind(_load_id))


## eater frisst food: food wird eingesaugt, eater waechst.
func _eat(eater, food) -> void:
	food.eaten = true
	food.set_deferred("freeze", true)
	food.set_deferred("collision_layer", 0)
	food.set_deferred("collision_mask", 0)
	_play(SND_CHOMP, 0.0, randf_range(0.95, 1.1))
	_buzz(40)
	var tw := create_tween()
	tw.set_parallel(true)
	tw.tween_property(food, "global_position", eater.global_position, 0.22).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_IN)
	tw.tween_property(food, "draw_scale", 0.0, 0.22).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_IN)
	tw.chain().tween_callback(food.queue_free)
	# Mehrere Happen kurz nacheinander zaehlen alle (Zielradius statt aktueller Radius).
	var base: float = eater.size()
	var new_r := sqrt(base * base + GROWTH * food.radius * food.radius)
	eater.grow_to = new_r
	if eater._grow_tw and eater._grow_tw.is_valid():
		eater._grow_tw.kill()
	var grow := create_tween()
	eater._grow_tw = grow
	grow.tween_property(eater, "radius", new_r, 0.35).set_delay(0.15).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)


func _burst_confetti(at: Vector2) -> void:
	var p := CPUParticles2D.new()
	p.position = at
	p.one_shot = true
	p.amount = 110
	p.lifetime = 2.2
	p.explosiveness = 0.95
	p.direction = Vector2(0, -1)
	p.spread = 60.0
	p.initial_velocity_min = 500.0
	p.initial_velocity_max = 900.0
	p.gravity = Vector2(0, 900)
	p.damping_min = 40.0
	p.damping_max = 90.0
	p.angular_velocity_min = -360.0
	p.angular_velocity_max = 360.0
	p.scale_amount_min = 7.0
	p.scale_amount_max = 13.0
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

	var bar := Panel.new()
	bar.position = Vector2(0, 0)
	bar.size = Vector2(FIELD.x, 120)
	var bar_style := StyleBoxFlat.new()
	bar_style.bg_color = Color(1, 1, 1, 0.55)
	bar_style.corner_radius_bottom_left = 36
	bar_style.corner_radius_bottom_right = 36
	bar.add_theme_stylebox_override("panel", bar_style)
	bar.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_ui.add_child(bar)

	_level_label = _make_label(40, Color(0.2, 0.3, 0.55), Color.WHITE, 10)
	_level_label.position = Vector2(30, 32)
	_ui.add_child(_level_label)

	var restart := _make_button("Nochmal", Vector2(470, 22), Vector2(220, 80))
	restart.pressed.connect(_on_restart)
	_ui.add_child(restart)

	# Zum Testen: naechstes Level ohne es zu loesen
	var skip := _make_button("»", Vector2(350, 22), Vector2(100, 80))
	skip.pressed.connect(_on_next)
	_ui.add_child(skip)

	_hint_label = _make_label(52, Color.WHITE, Color(0.25, 0.35, 0.6), 14)
	_hint_label.position = Vector2(0, 150)
	_hint_label.size = Vector2(FIELD.x, 80)
	_hint_label.pivot_offset = Vector2(FIELD.x / 2.0, 40)
	_hint_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_ui.add_child(_hint_label)

	_lose_label = _make_label(84, Color.WHITE, Color(0.55, 0.3, 0.75), 18)
	_lose_label.text = "Oh nein!"
	_lose_label.position = Vector2(0, 500)
	_lose_label.size = Vector2(FIELD.x, 110)
	_lose_label.pivot_offset = Vector2(FIELD.x / 2.0, 55)
	_lose_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_lose_label.visible = false
	_ui.add_child(_lose_label)

	_win_box = Control.new()
	_win_box.size = Vector2(FIELD)
	_win_box.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_ui.add_child(_win_box)
	var shade := ColorRect.new()
	shade.color = Color(0.1, 0.1, 0.3, 0.3)
	shade.size = Vector2(FIELD)
	shade.mouse_filter = Control.MOUSE_FILTER_STOP
	_win_box.add_child(shade)
	_win_title = _make_label(84, Color.WHITE, Color(0.95, 0.45, 0.55), 18)
	_win_title.text = "Super gemacht!"
	_win_title.position = Vector2(0, 460)
	_win_title.size = Vector2(FIELD.x, 110)
	_win_title.pivot_offset = Vector2(FIELD.x / 2.0, 55)
	_win_title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_win_box.add_child(_win_title)
	var next := _make_button("Weiter", Vector2(210, 620), Vector2(300, 120))
	next.pressed.connect(_on_next)
	_win_box.add_child(next)
	_win_box.visible = false


func _make_label(font_size: int, color: Color, outline: Color, outline_size: int) -> Label:
	var l := Label.new()
	l.add_theme_font_size_override("font_size", font_size)
	l.add_theme_color_override("font_color", color)
	l.add_theme_color_override("font_outline_color", outline)
	l.add_theme_constant_override("outline_size", outline_size)
	l.mouse_filter = Control.MOUSE_FILTER_IGNORE
	return l


func _make_button(text: String, pos: Vector2, btn_size: Vector2) -> Button:
	var b := Button.new()
	b.text = text
	b.position = pos
	b.size = btn_size
	b.add_theme_font_size_override("font_size", 40)
	var normal := StyleBoxFlat.new()
	normal.bg_color = Color(1.0, 0.76, 0.22)
	normal.set_corner_radius_all(40)
	normal.border_color = Color(0.85, 0.5, 0.08)
	normal.set_border_width_all(4)
	normal.border_width_bottom = 10
	normal.shadow_color = Color(0, 0, 0, 0.15)
	normal.shadow_size = 6
	normal.shadow_offset = Vector2(0, 4)
	var pressed := normal.duplicate() as StyleBoxFlat
	pressed.bg_color = Color(1.0, 0.68, 0.15)
	pressed.border_width_bottom = 4
	b.add_theme_stylebox_override("normal", normal)
	b.add_theme_stylebox_override("hover", normal)
	b.add_theme_stylebox_override("pressed", pressed)
	b.add_theme_stylebox_override("focus", normal)
	b.add_theme_color_override("font_color", Color(0.4, 0.22, 0.05))
	b.add_theme_color_override("font_hover_color", Color(0.4, 0.22, 0.05))
	b.add_theme_color_override("font_pressed_color", Color(0.4, 0.22, 0.05))
	return b


func _on_restart() -> void:
	_play(SND_TAP)
	_load_level(level_index)


func _on_next() -> void:
	_play(SND_TAP)
	_load_level((level_index + 1) % Levels.ALL.size())


func _restart_if_same(id: int) -> void:
	if id == _load_id:
		_load_level(level_index)


func _show_win_if_same(id: int) -> void:
	if id == _load_id:
		_show_win()


func _show_win() -> void:
	_win_box.visible = true
	_win_title.scale = Vector2(0.3, 0.3)
	var tw := create_tween()
	tw.tween_property(_win_title, "scale", Vector2.ONE, 0.5).set_trans(Tween.TRANS_ELASTIC).set_ease(Tween.EASE_OUT)
