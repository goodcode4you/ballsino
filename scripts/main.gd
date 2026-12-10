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
var _lasers: Array = []
var _bees: Array = []
var _spikes: Array = []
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
	for sp in data.get("springs", []):
		holes.append([Vector2(sp["pos"]) + Vector2.UP.rotated(deg_to_rad(sp.get("angle", 0.0))) * 20.0, 62.0])
	for bo in data.get("boulders", []):
		holes.append([Vector2(bo["pos"]), float(bo["r"]) + 4.0])
	for sk in data.get("spikes", []):
		holes.append([Vector2(sk["pos"]), float(sk["r"]) + 8.0])
	for po in data.get("portals", []):
		holes.append([Vector2(po["a"]), 44.0])
		holes.append([Vector2(po["b"]), 44.0])
	knete = KneteScript.new()
	level_root.add_child(knete)
	knete.setup(FIELD, data["dough"], _stones, data["dough_color"], holes)

	_add_walls_and_stones()
	for sp in data.get("springs", []):
		_add_spring(Vector2(sp["pos"]), sp.get("angle", 0.0), sp.get("power", 1250.0))
	for po in data.get("portals", []):
		_add_portal(Vector2(po["a"]), Vector2(po["b"]))
	_lasers.clear()
	_bees.clear()
	_spikes.clear()
	for fa in data.get("fans", []):
		_add_fan(Vector2(fa["pos"]), fa.get("angle", 0.0), fa.get("length", 420.0), fa.get("strength", 1900.0))
	for bo in data.get("boulders", []):
		var bd := Boulder.new()
		bd.position = bo["pos"]
		bd.radius = bo["r"]
		level_root.add_child(bd)
	for sk in data.get("spikes", []):
		var sp := SpikeBall.new()
		sp.position = sk["pos"]
		sp.radius = sk["r"]
		sp.freeze = sk.get("fixed", false)
		level_root.add_child(sp)
		_spikes.append(sp)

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
	for la in data.get("lasers", []):
		var l := LaserBeam.new()
		l.a = Vector2(la["a"])
		l.b = Vector2(la["b"])
		l.end = l.b
		l.on_time = la.get("on", 0.0)
		l.off_time = la.get("off", 0.0)
		l.t = la.get("phase", 0.0)
		level_root.add_child(l)
		_lasers.append(l)
	for be in data.get("bees", []):
		var bee := Bee.new()
		bee.home = Vector2(be["pos"])
		bee.position = bee.home
		bee.sight = be.get("sight", 230.0)
		bee.speed = be.get("speed", 95.0)
		bee.main = self
		level_root.add_child(bee)
		_bees.append(bee)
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
	# Steine: eigener Koerper auf Ebene 1 + 3 (Ebene 3 blockiert Laser)
	var rocks := StaticBody2D.new()
	rocks.collision_layer = 1 | 4
	rocks.physics_material_override = pm
	level_root.add_child(rocks)
	for poly in _stones:
		var cp := CollisionPolygon2D.new()
		cp.polygon = poly
		rocks.add_child(cp)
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
	# Gefahren: Laser und Bienen
	var hr: float = hero.radius * hero.squeeze
	for l in _lasers:
		if l.is_on() and Geometry2D.get_closest_point_to_segment(hero.global_position, l.a, l.end).distance_to(hero.global_position) < hr * 0.9 + 3.0:
			_zap_hero()
			return
	for sp in _spikes:
		if is_instance_valid(sp) and sp.global_position.distance_to(hero.global_position) < hr + sp.radius * 0.92:
			_zap_hero()
			return
	for bee in _bees:
		if bee.global_position.distance_to(hero.global_position) < hr + 20.0:
			bee.got_you = true
			_zap_hero()
			return


## Die gruene Kugel wird von einer Gefahr erwischt: sie zappelt und verpufft.
func _zap_hero() -> void:
	hero.eaten = true
	hero.set_deferred("freeze", true)
	hero.set_deferred("collision_layer", 0)
	hero.set_deferred("collision_mask", 0)
	_play(SND_PLOP, 0.0, 0.6)
	_buzz(120)
	var tw := create_tween()
	tw.tween_property(hero, "modulate", Color(1.6, 1.6, 1.6), 0.08)
	tw.tween_property(hero, "modulate", Color(1, 1, 1), 0.08)
	tw.tween_property(hero, "modulate", Color(1.6, 1.6, 1.6), 0.08)
	tw.tween_property(hero, "draw_scale", 0.0, 0.3).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_IN)
	_lose()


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
		_lose()


## Verloren: Hinweis zeigen und Level neu starten.
func _lose() -> void:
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


# --- Trampolin -------------------------------------------------------------

class SpringPad extends Node2D:
	var squash := 0.0

	func _process(delta: float) -> void:
		if squash > 0.0:
			squash = move_toward(squash, 0.0, delta * 3.0)
			queue_redraw()

	func _draw() -> void:
		var bounce := sin(squash * PI * 3.0) * squash
		var top := -26.0 + 10.0 * bounce
		# Sockel
		draw_rect(Rect2(-52, 0, 104, 16), Color(0.36, 0.32, 0.45))
		draw_rect(Rect2(-52, 0, 104, 4), Color(0.5, 0.46, 0.6))
		# Feder als Zickzack
		var pts := PackedVector2Array()
		for i in 9:
			var y := lerpf(0.0, top + 6.0, i / 8.0)
			pts.append(Vector2(-30 if i % 2 == 0 else 30, y))
		draw_polyline(pts, Color(0.75, 0.75, 0.8), 5.0, true)
		# Sprungflaeche
		draw_rect(Rect2(-48, top - 4, 96, 12), Color(1.0, 0.45, 0.25))
		draw_rect(Rect2(-48, top - 4, 96, 4), Color(1.0, 0.75, 0.45))


func _add_spring(pos: Vector2, angle_deg: float, power: float) -> void:
	var rot := deg_to_rad(angle_deg)
	var normal := Vector2.UP.rotated(rot)
	var pad := SpringPad.new()
	pad.position = pos
	pad.rotation = rot
	level_root.add_child(pad)
	var body := StaticBody2D.new()
	body.position = pos
	body.rotation = rot
	var cs := CollisionShape2D.new()
	var rs := RectangleShape2D.new()
	rs.size = Vector2(104, 16)
	cs.shape = rs
	cs.position = Vector2(0, 8)
	body.add_child(cs)
	level_root.add_child(body)
	var area := Area2D.new()
	area.position = pos
	area.rotation = rot
	area.collision_layer = 0
	area.collision_mask = 2
	var acs := CollisionShape2D.new()
	var ars := RectangleShape2D.new()
	ars.size = Vector2(96, 30)
	acs.shape = ars
	acs.position = Vector2(0, -12)
	area.add_child(acs)
	level_root.add_child(area)
	area.body_entered.connect(func(b: Node) -> void:
		if b.has_method("launch") and not b.eaten:
			var v: Vector2 = b.linear_velocity
			var tangential := v - normal * v.dot(normal)
			b.launch(tangential * 0.6 + normal * power)
			pad.squash = 1.0
			pad.queue_redraw()
			_play(SND_TAP, 0.0, 0.7)
			_buzz(25))


# --- Portal ----------------------------------------------------------------

class PortalFx extends Node2D:
	var col := Color(0.6, 0.35, 1.0)
	var t := 0.0
	var flash := 0.0

	func _process(delta: float) -> void:
		t += delta
		flash = move_toward(flash, 0.0, delta * 2.5)
		queue_redraw()

	func _draw() -> void:
		draw_circle(Vector2.ZERO, 34.0, Color(col.r * 0.3, col.g * 0.3, col.b * 0.4, 0.85))
		for i in 3:
			var r := 34.0 - i * 9.0
			var a0 := t * (2.5 + i) * (1.0 if i % 2 == 0 else -1.0)
			draw_arc(Vector2.ZERO, r, a0, a0 + PI * 1.3, 24, col.lightened(0.2 * i), 4.0, true)
		if flash > 0.0:
			draw_circle(Vector2.ZERO, 34.0 + 20.0 * (1.0 - flash), Color(1, 1, 1, flash * 0.5))


func _add_portal(a: Vector2, b: Vector2) -> void:
	var fx_a := PortalFx.new()
	fx_a.position = a
	level_root.add_child(fx_a)
	var fx_b := PortalFx.new()
	fx_b.position = b
	fx_b.col = Color(0.25, 0.75, 1.0)
	level_root.add_child(fx_b)
	for pair in [[a, b, fx_a, fx_b], [b, a, fx_b, fx_a]]:
		var area := Area2D.new()
		area.position = pair[0]
		area.collision_layer = 0
		area.collision_mask = 2
		var cs := CollisionShape2D.new()
		var cc := CircleShape2D.new()
		cc.radius = 22.0
		cs.shape = cc
		area.add_child(cs)
		level_root.add_child(area)
		var target: Vector2 = pair[1]
		var fx_in: PortalFx = pair[2]
		var fx_out: PortalFx = pair[3]
		area.body_entered.connect(func(body: Node) -> void:
			if not body.has_method("teleport") or body.eaten:
				return
			var now := Time.get_ticks_msec() / 1000.0
			if now < body.portal_ready_at:
				return
			body.portal_ready_at = now + 0.8
			body.teleport(target)
			fx_in.flash = 1.0
			fx_out.flash = 1.0
			_play(SND_PLOP, 0.0, 1.4)
			_buzz(20))


# --- Laser -----------------------------------------------------------------

class LaserBeam extends Node2D:
	var a := Vector2.ZERO
	var b := Vector2.ZERO
	var end := Vector2.ZERO # wo der Strahl endet (Steine und Felsen blockieren)
	var _ray := PhysicsRayQueryParameters2D.new()
	var on_time := 0.0 # 0 = immer an
	var off_time := 0.0
	var t := 0.0

	func is_on() -> bool:
		if on_time <= 0.0 or off_time <= 0.0:
			return true
		return fmod(t, on_time + off_time) < on_time

	func _process(delta: float) -> void:
		t += delta
		queue_redraw()

	func _physics_process(_delta: float) -> void:
		_ray.from = a
		_ray.to = b
		_ray.collision_mask = 4
		var hit := get_world_2d().direct_space_state.intersect_ray(_ray)
		end = hit["position"] if hit else b

	func _draw() -> void:
		var cycle := on_time + off_time
		var warn := false
		if on_time > 0.0 and off_time > 0.0:
			var ph := fmod(t, cycle)
			warn = ph > cycle - 0.5 # kurz vor dem Einschalten blinkt er
		if is_on():
			var flick := 0.85 + 0.15 * sin(t * 40.0)
			draw_line(a, end, Color(1.0, 0.1, 0.2, 0.25 * flick), 22.0)
			draw_line(a, end, Color(1.0, 0.15, 0.25, 0.8 * flick), 9.0)
			draw_line(a, end, Color(1.0, 0.85, 0.9, flick), 3.0)
			if end.distance_to(b) > 2.0:
				draw_circle(end, 9.0 + 2.0 * sin(t * 30.0), Color(1.0, 0.7, 0.75, 0.8))
		else:
			var alpha := 0.5 if warn and fmod(t * 8.0, 1.0) < 0.5 else 0.18
			draw_dashed_line(a, end, Color(1.0, 0.2, 0.3, alpha), 3.0, 10.0)
		var dir := (b - a).normalized()
		for p in [a, b]:
			var tr := Transform2D(dir.angle(), p)
			draw_set_transform_matrix(tr)
			draw_rect(Rect2(-12, -12, 24, 24), Color(0.3, 0.3, 0.38))
			draw_rect(Rect2(-12, -12, 24, 6), Color(0.48, 0.48, 0.58))
			draw_circle(Vector2.ZERO, 5.0, Color(1.0, 0.25, 0.3) if is_on() else Color(0.4, 0.15, 0.2))
		draw_set_transform_matrix(Transform2D.IDENTITY)


# --- Biene -----------------------------------------------------------------

class Bee extends Node2D:
	var home := Vector2.ZERO
	var sight := 230.0
	var speed := 95.0
	var leash := 320.0
	var main: Node
	var got_you := false
	var _t := randf() * TAU
	var _vel := Vector2.ZERO
	var _hunting := false

	func _process(delta: float) -> void:
		_t += delta
		var target := home + Vector2(cos(_t * 0.9) * 70.0, sin(_t * 1.7) * 18.0)
		_hunting = false
		var h = main.hero
		if not main.level_done and h != null and is_instance_valid(h) and not h.eaten:
			var hp: Vector2 = h.global_position
			if hp.distance_to(position) < sight and hp.distance_to(home) < leash:
				target = hp
				_hunting = true
		var want := (target - position).limit_length(speed * (1.0 if _hunting else 0.8))
		if main.level_done and not got_you:
			want = Vector2.ZERO
		_vel = _vel.lerp(want, 0.06)
		position += _vel * delta + Vector2(0, sin(_t * 9.0) * 0.4)
		queue_redraw()

	func _ready() -> void:
		scale = Vector2(1.5, 1.5)

	func _draw() -> void:
		var face := -1.0 if _vel.x < -5.0 else 1.0
		draw_set_transform(Vector2.ZERO, 0.0, Vector2(face, 1.0))
		# Fluegel (flattern)
		var flap := absf(sin(_t * 30.0))
		draw_set_transform(Vector2(-2 * face, -12), 0.0, Vector2(face, 0.4 + 0.6 * flap))
		draw_circle(Vector2(-6, -8), 11.0, Color(0.85, 0.95, 1.0, 0.75))
		draw_circle(Vector2(6, -8), 9.0, Color(0.85, 0.95, 1.0, 0.75))
		draw_set_transform(Vector2.ZERO, 0.0, Vector2(face, 1.0))
		# Koerper mit Streifen
		draw_set_transform(Vector2.ZERO, 0.0, Vector2(face * 1.35, 1.0))
		draw_circle(Vector2.ZERO, 14.0, Color(1.0, 0.8, 0.1))
		draw_set_transform(Vector2.ZERO, 0.0, Vector2(face, 1.0))
		draw_rect(Rect2(-8, -13, 6, 26), Color(0.15, 0.1, 0.1))
		draw_rect(Rect2(2, -13, 5, 26), Color(0.15, 0.1, 0.1))
		draw_colored_polygon(PackedVector2Array([Vector2(-18, -3), Vector2(-27, 0), Vector2(-18, 3)]), Color(0.15, 0.1, 0.1))
		# Auge, boese wenn sie jagt
		draw_circle(Vector2(12, -3), 4.5, Color.WHITE)
		draw_circle(Vector2(13.5, -3), 2.3, Color.BLACK)
		if _hunting:
			draw_line(Vector2(7, -10), Vector2(16, -7), Color(0.15, 0.1, 0.1), 2.5)
		draw_set_transform_matrix(Transform2D.IDENTITY)


# --- Ventilator ------------------------------------------------------------

class FanFx extends Node2D:
	var length := 420.0
	var t := 0.0
	var streaks := []

	func _ready() -> void:
		for i in 10:
			streaks.append(Vector2(randf_range(-40, 40), randf() * length))

	func _process(delta: float) -> void:
		t += delta
		for i in streaks.size():
			var st: Vector2 = streaks[i]
			st.y += delta * 520.0
			if st.y > length:
				st = Vector2(randf_range(-40, 40), 0.0)
			streaks[i] = st
		queue_redraw()

	func _draw() -> void:
		# Windstreifen (lokal nach oben = -y)
		for st in streaks:
			var a: float = 1.0 - st.y / length
			draw_line(Vector2(st.x, -st.y - 20), Vector2(st.x, -st.y - 48), Color(1, 1, 1, 0.45 * a), 3.0)
		# Gehaeuse
		draw_rect(Rect2(-56, -10, 112, 26), Color(0.3, 0.45, 0.6))
		draw_rect(Rect2(-56, -10, 112, 6), Color(0.5, 0.7, 0.85))
		# Fluegel von der Seite: drehen sich
		for i in 3:
			var ph := t * 18.0 + i * TAU / 3.0
			var w := 44.0 * cos(ph)
			draw_line(Vector2(0, -2), Vector2(w, -2), Color(0.9, 0.95, 1.0, 0.9), 7.0)
		draw_circle(Vector2(0, -2), 6.0, Color(0.25, 0.3, 0.4))


func _add_fan(pos: Vector2, angle_deg: float, length: float, strength: float) -> void:
	var rot := deg_to_rad(angle_deg)
	var fx := FanFx.new()
	fx.position = pos
	fx.rotation = rot
	fx.length = length
	level_root.add_child(fx)
	var body := StaticBody2D.new()
	body.position = pos
	body.rotation = rot
	var bcs := CollisionShape2D.new()
	var brs := RectangleShape2D.new()
	brs.size = Vector2(112, 26)
	bcs.shape = brs
	bcs.position = Vector2(0, 3)
	body.add_child(bcs)
	level_root.add_child(body)
	var area := Area2D.new()
	area.position = pos
	area.rotation = rot
	area.collision_layer = 0
	area.collision_mask = 2
	area.gravity_space_override = Area2D.SPACE_OVERRIDE_COMBINE
	area.gravity_direction = Vector2.UP.rotated(rot)
	area.gravity = strength
	var cs := CollisionShape2D.new()
	var rs := RectangleShape2D.new()
	rs.size = Vector2(100, length)
	cs.shape = rs
	cs.position = Vector2(0, -length * 0.5 - 10.0)
	area.add_child(cs)
	level_root.add_child(area)


# --- Felsbrocken (schiebbar, blockiert Laser) -------------------------------

class Boulder extends RigidBody2D:
	var radius := 40.0

	func _ready() -> void:
		collision_layer = 1 | 4
		collision_mask = 1 | 2 | 4
		can_sleep = false
		mass = pow(radius / 24.0, 2.0) * 1.5
		gravity_scale = 0.9
		linear_damp = 0.8
		angular_damp = 0.8
		var mat := PhysicsMaterial.new()
		mat.friction = 0.8
		mat.bounce = 0.05
		physics_material_override = mat
		var cs := CollisionShape2D.new()
		var c := CircleShape2D.new()
		c.radius = radius
		cs.shape = c
		add_child(cs)

	func _draw() -> void:
		draw_circle(Vector2(4, 6), radius, Color(0, 0, 0, 0.18))
		draw_circle(Vector2.ZERO, radius, Color(0.5, 0.48, 0.58))
		draw_circle(Vector2(-radius * 0.15, -radius * 0.15), radius * 0.82, Color(0.6, 0.58, 0.68))
		draw_circle(Vector2(-radius * 0.35, -radius * 0.38), radius * 0.25, Color(0.75, 0.73, 0.82))
		draw_arc(Vector2.ZERO, radius - 1.5, 0.0, TAU, 40, Color(0.3, 0.28, 0.38), 3.0, true)
		# Risse, drehen sich mit
		draw_polyline(PackedVector2Array([Vector2(radius * 0.2, -radius * 0.7), Vector2(radius * 0.05, -radius * 0.2), Vector2(radius * 0.35, radius * 0.15)]), Color(0.35, 0.33, 0.43), 2.5)
		draw_polyline(PackedVector2Array([Vector2(-radius * 0.6, radius * 0.3), Vector2(-radius * 0.2, radius * 0.45), Vector2(-radius * 0.1, radius * 0.75)]), Color(0.35, 0.33, 0.43), 2.5)


# --- Stachelkugel (beruehren = verloren) ------------------------------------

class SpikeBall extends RigidBody2D:
	var radius := 22.0
	var _t := 0.0

	func _ready() -> void:
		collision_layer = 2
		collision_mask = 1 | 2
		can_sleep = false
		mass = pow(radius / 24.0, 2.0)
		gravity_scale = 0.9
		linear_damp = 0.8
		var mat := PhysicsMaterial.new()
		mat.friction = 0.5
		mat.bounce = 0.2
		physics_material_override = mat
		var cs := CollisionShape2D.new()
		var c := CircleShape2D.new()
		c.radius = radius
		cs.shape = c
		add_child(cs)

	func _process(delta: float) -> void:
		_t += delta
		if freeze:
			rotation += delta * 1.2
		queue_redraw()

	func _draw() -> void:
		var n := 12
		var spikes := PackedVector2Array()
		for i in n * 2:
			var ang := i * PI / n
			var rr := radius * (1.32 if i % 2 == 0 else 0.92)
			spikes.append(Vector2(cos(ang), sin(ang)) * rr)
		draw_colored_polygon(spikes, Color(0.75, 0.75, 0.82))
		draw_polyline(spikes + PackedVector2Array([spikes[0]]), Color(0.35, 0.35, 0.45), 2.0, true)
		draw_circle(Vector2.ZERO, radius * 0.92, Color(0.38, 0.22, 0.5))
		draw_circle(Vector2(-radius * 0.25, -radius * 0.3), radius * 0.35, Color(0.55, 0.38, 0.68))
		# Augen bleiben aufrecht
		draw_set_transform(Vector2.ZERO, -rotation, Vector2.ONE)
		for sx in [-1.0, 1.0]:
			draw_circle(Vector2(sx * radius * 0.33, -radius * 0.05), radius * 0.2, Color.WHITE)
			draw_circle(Vector2(sx * radius * 0.3, 0.0), radius * 0.1, Color.BLACK)
			draw_line(Vector2(sx * radius * 0.55, -radius * 0.4), Vector2(sx * radius * 0.12, -radius * 0.25), Color(0.15, 0.05, 0.15), 3.0)
		draw_set_transform_matrix(Transform2D.IDENTITY)
