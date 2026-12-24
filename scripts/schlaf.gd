extends Control
## Die Spielzeit fuer heute ist um: Die gruene Kugel liegt im Bett und schlaeft,
## Mond und Sterne leuchten, ein Schlaflied spielt. Antippen laesst sie im Schlaf
## laecheln, sonst passiert hier nichts. Weiter geht es nur ueber "Eltern" oder
## am naechsten Tag. Bewusst ohne Text, den man lesen muesste.

const Kulli := preload("res://scripts/kulli.gd")
const Gesicht := preload("res://scripts/gesicht.gd")
const Huete := preload("res://scripts/huete.gd")
const FIELD := Vector2(720, 1280)
const BALL := Vector2(350, 690)

var main
var _t := 0.0
var _stars: Array = [] # [Ort, Groesse, Phase]
var _ball: Sprite2D
var _face: Node2D
var _front: Control # Decke und Zzz, vor der Kugel


func _ready() -> void:
	size = FIELD
	mouse_filter = Control.MOUSE_FILTER_STOP
	var rng := RandomNumberGenerator.new()
	rng.seed = 11
	for i in 70:
		_stars.append([Vector2(rng.randf_range(0, 720), rng.randf_range(0, 620)), rng.randf_range(1.5, 4.5), rng.randf() * TAU])
	_ball = Sprite2D.new()
	_ball.texture = Kulli.SKINS["green"]
	_ball.position = BALL
	add_child(_ball)
	_face = Gesicht.new()
	_face.skin = "green"
	_face.emote("schlaf", INF)
	_ball.add_child(_face)
	var cap := Huete.new()
	cap.kind = "schlafmuetze"
	_ball.add_child(cap)
	_front = Control.new()
	_front.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_front.draw.connect(_draw_front)
	add_child(_front)
	var b: Button = main._parents_button(Rect2(250, 1150, 220, 92))
	b.modulate = Color(1, 1, 1, 0.75)
	add_child(b)
	modulate.a = 0.0
	create_tween().tween_property(self, "modulate:a", 1.0, 1.2)


func _process(delta: float) -> void:
	_t += delta
	# ruhiges Atmen
	var br := sin(_t * 1.5)
	_ball.scale = Vector2(2.35 * (1.0 + 0.018 * br), 2.35 * (1.0 + 0.03 * br))
	_ball.position = BALL + Vector2(0, -4.5 * br)
	_ball.rotation = -0.12
	queue_redraw()
	_front.queue_redraw()


func _gui_input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.pressed and event.position.distance_to(BALL) < 170.0:
		_face.mood = "traum"
		_face._mood_left = 1.6
		_face.then = "schlaf"


func _draw() -> void:
	# Nachthimmel
	var hi := Color(0.06, 0.07, 0.22)
	var lo := Color(0.25, 0.2, 0.45)
	draw_polygon(PackedVector2Array([Vector2.ZERO, Vector2(720, 0), Vector2(720, 1280), Vector2(0, 1280)]), PackedColorArray([hi, hi, lo, lo]))
	for s in _stars:
		var a := 0.55 + 0.45 * sin(_t * 1.3 + s[2])
		draw_circle(s[0], s[1], Color(1, 1, 0.85, a))
	_moon(self, Vector2(560, 200), 92.0, _t)
	# Huegel im Hintergrund
	draw_circle(Vector2(120, 1420), 560.0, Color(0.13, 0.14, 0.33))
	draw_circle(Vector2(640, 1500), 640.0, Color(0.16, 0.16, 0.37))
	# Bett: Kopfteil, Matratze und Kissen
	var wood := Color(0.55, 0.36, 0.2)
	_box(self, Rect2(70, 560, 580, 440), wood, 60)
	_box(self, Rect2(96, 586, 528, 380), wood.lightened(0.15), 44)
	_box(self, Rect2(120, 640, 480, 250), Color(0.93, 0.94, 1.0), 90)
	_box(self, Rect2(120, 640, 480, 236), Color(1, 1, 1), 90)


func _draw_front() -> void:
	# Bettdecke mit Sternen, hebt sich beim Atmen
	var y := 800.0 - 5.0 * sin(_t * 1.5)
	var top := PackedVector2Array()
	for i in 25:
		var x := 50.0 + 620.0 * i / 24.0
		top.append(Vector2(x, y + 46.0 * pow(absf(x - 360.0) / 310.0, 2.0)))
	var blanket := top.duplicate()
	blanket.append_array(PackedVector2Array([Vector2(670, 1060), Vector2(50, 1060)]))
	_front.draw_colored_polygon(blanket, Color(0.36, 0.5, 0.9))
	var hem := top.duplicate()
	for i in range(top.size() - 1, -1, -1):
		hem.append(top[i] + Vector2(0, 44))
	_front.draw_colored_polygon(hem, Color(0.98, 0.98, 1.0))
	var k := 0
	for p in [Vector2(130, 930), Vector2(250, 990), Vector2(360, 915), Vector2(480, 985), Vector2(600, 935)]:
		_star(_front, p + Vector2(0, -3.0 * sin(_t * 1.5)), 26.0, Color(1.0, 0.88, 0.4), k * 0.4)
		k += 1
	_box(_front, Rect2(40, 1030, 640, 70), Color(0.47, 0.3, 0.16), 30)
	# Zzz steigt auf
	for i in 3:
		var f := fposmod(_t * 0.22 + i / 3.0, 1.0)
		var at := Vector2(520 + 70.0 * f + 14.0 * sin(f * 7.0), 560 - 210.0 * f)
		var s := 20.0 + 32.0 * f
		var a := sin(f * PI)
		var z := PackedVector2Array([at, at + Vector2(s, 0), at + Vector2(0, s), at + Vector2(s, s)])
		_front.draw_polyline(z, Color(1, 1, 1, a), 5.0 + 4.0 * f, true)


static func _box(ci: CanvasItem, r: Rect2, col: Color, radius: int) -> void:
	var st := StyleBoxFlat.new()
	st.bg_color = col
	st.set_corner_radius_all(radius)
	ci.draw_style_box(st, r)


static func _star(ci: CanvasItem, c: Vector2, r: float, col: Color, turn := 0.0) -> void:
	var pts := PackedVector2Array()
	for k in 10:
		pts.append(c + Vector2.from_angle(turn - PI / 2.0 + k * PI / 5.0) * (r if k % 2 == 0 else r * 0.48))
	ci.draw_colored_polygon(pts, col)


## Voller Mond mit schlafendem Gesicht.
static func _moon(ci: CanvasItem, c: Vector2, r: float, t: float) -> void:
	for i in 3:
		ci.draw_circle(c, r * (1.5 - i * 0.16), Color(1.0, 0.95, 0.7, 0.07 + 0.015 * sin(t * 0.8)))
	ci.draw_circle(c, r, Color(1.0, 0.93, 0.62))
	for k in [[-0.45, -0.5, 0.16], [0.5, 0.42, 0.13], [-0.55, 0.35, 0.09], [0.3, -0.62, 0.08]]:
		ci.draw_circle(c + Vector2(k[0], k[1]) * r, k[2] * r, Color(0.95, 0.84, 0.48))
	var ink := Color(0.5, 0.36, 0.12)
	for sx in [-1.0, 1.0]:
		ci.draw_arc(c + Vector2(sx * 0.34, -0.08) * r, r * 0.16, PI * 0.12, PI * 0.88, 12, ink, r * 0.055, true)
		ci.draw_circle(c + Vector2(sx * 0.52, 0.22) * r, r * 0.12, Color(1.0, 0.6, 0.45, 0.45))
	ci.draw_arc(c + Vector2(0, 0.14) * r, r * 0.2, PI * 0.2, PI * 0.8, 12, ink, r * 0.055, true)


## Kleiner Mond im Spiel: geht in den letzten Minuten der Spielzeit auf, damit
## das Ende nicht ueberrascht. "left" zaehlt von 1 (geht auf) bis 0 (Schluss).
class Rising extends Control:
	const Schlaf := preload("res://scripts/schlaf.gd")
	var left := 1.0
	var _t := 0.0

	func _ready() -> void:
		mouse_filter = Control.MOUSE_FILTER_IGNORE

	func _process(delta: float) -> void:
		if visible:
			_t += delta
			queue_redraw()

	func _draw() -> void:
		# kleines Stueck Nacht, damit er vor jedem Himmel auffaellt
		var up := clampf((1.0 - left) * 6.0, 0.0, 1.0)
		var c := Vector2(48, 48)
		draw_set_transform(c, 0.0, Vector2.ONE * (0.2 + 0.8 * up))
		draw_circle(Vector2.ZERO, 46.0, Color.WHITE)
		draw_circle(Vector2.ZERO, 42.0, Color(0.13, 0.14, 0.36))
		for s in [Vector2(-29, -18), Vector2(30, -14), Vector2(22, 27), Vector2(-24, 26)]:
			draw_circle(s, 2.4, Color(1, 1, 0.85, 0.6 + 0.4 * sin(_t * 2.0 + s.x)))
		Schlaf._moon(self, Vector2.ZERO, 24.0 + 1.5 * sin(_t * 2.0), _t)
