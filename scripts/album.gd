extends Control
## Sticker-Album: Seiten zum Blaettern. Gesammelte Sticker sind bunt, fehlende
## nur als Schatten zu sehen, damit man weiss, was noch kommt. Antippen laesst
## einen Sticker huepfen, Wischen oder die Pfeile blaettern. Neue Sticker
## werden beim Oeffnen mit einem "Plopp" eingeklebt. Kein Text noetig.

const Sticker := preload("res://scripts/sticker.gd")
const FIELD := Vector2(720, 1280)
const CELLS := [
	Vector2(130, 330), Vector2(360, 330), Vector2(590, 330),
	Vector2(130, 610), Vector2(360, 610), Vector2(590, 610),
	Vector2(130, 890), Vector2(360, 890), Vector2(590, 890),
]
const HALF := 100.0 # halbe Stickergroesse
const DOT_Y := 1080.0
const DOT_GAP := 64.0

var main # Hauptszene: Toene, Knoepfe, Rueckweg
var earned := 0 # so viele Sticker hat man
var fresh_from := 0 # ab diesem Sticker sind sie neu
var page := 0

var _tex := {} # Index -> Texture2D
var _anim := {} # Index -> [Art, Zeit]
var _stuck := {} # neue Sticker, die schon eingeklebt wurden
var _slide := 0.0 # Blaettern: Versatz in Bildschirmbreiten
var _down := false
var _down_pos := Vector2.ZERO
var _sparks: Array = [] # [Ort, Tempo, Leben, Farbe]
var _title: Label
var _count: Label


func _ready() -> void:
	size = FIELD
	mouse_filter = Control.MOUSE_FILTER_STOP
	_title = main._make_label(52, Color(0.25, 0.25, 0.45), Color.WHITE, 12)
	_title.position = Vector2(0, 36)
	_title.size = Vector2(FIELD.x, 70)
	_title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	add_child(_title)
	_count = main._make_label(30, Color(0.35, 0.35, 0.55), Color.WHITE, 6)
	_count.position = Vector2(0, 108)
	_count.size = Vector2(FIELD.x, 44)
	_count.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	add_child(_count)
	var prev: Button = main._make_button("«", Vector2(14, 1160), Vector2(150, 90))
	prev.pressed.connect(func() -> void: _turn(-1))
	add_child(prev)
	var back: Button = main._make_button("Zurück", Vector2(230, 1160), Vector2(260, 90))
	back.pressed.connect(main._open_worlds)
	add_child(back)
	var next: Button = main._make_button("»", Vector2(556, 1160), Vector2(150, 90))
	next.pressed.connect(func() -> void: _turn(1))
	add_child(next)
	# Aufschlagen, wo der erste neue Sticker klebt (sonst beim neusten)
	var target := fresh_from if fresh_from < earned else maxi(0, earned - 1)
	page = clampi(target / Sticker.PER_PAGE, 0, Sticker.PAGES.size() - 1)
	_show_page()


## Android-Zurueck
func go_back() -> void:
	main._open_worlds()


func _show_page() -> void:
	var first := page * Sticker.PER_PAGE
	var have := clampi(earned - first, 0, Sticker.PER_PAGE)
	_title.text = Sticker.PAGES[page]["name"]
	_count.text = "%d / %d" % [have, Sticker.PER_PAGE]
	# neue Sticker auf dieser Seite nacheinander einkleben
	var k := 0
	for i in range(first, first + Sticker.PER_PAGE):
		if i >= fresh_from and i < earned and not _stuck.has(i):
			_stuck[i] = true
			_anim[i] = ["neu", -0.25 - 0.4 * k]
			k += 1
	queue_redraw()


func _turn(dir: int) -> void:
	var p := clampi(page + dir, 0, Sticker.PAGES.size() - 1)
	if p == page:
		main._play(main.SND_TAP, -8.0, 0.8)
		return
	_go(p)


func _go(p: int) -> void:
	var dir := signf(p - page)
	page = p
	_slide = dir
	_sparks.clear()
	main._play(main.SND_WHOOSH, -10.0, 1.4)
	_show_page()


func _tex_for(i: int) -> Texture2D:
	if not _tex.has(i):
		_tex[i] = Sticker.tex(i)
	return _tex[i]


## Jeder Sticker klebt ein bisschen schief, aber immer gleich.
func _jitter(i: int) -> Array:
	var h := hash(Sticker.id_at(i))
	var rot := ((h % 1000) / 1000.0 - 0.5) * deg_to_rad(16.0)
	var off := Vector2(((h / 1000) % 21) - 10, ((h / 21000) % 21) - 10)
	return [rot, off]


func _process(delta: float) -> void:
	var busy := false
	if _slide != 0.0:
		_slide = move_toward(_slide, 0.0, delta * 4.0)
		busy = true
	for i in _anim.keys():
		var a: Array = _anim[i]
		var before: float = a[1]
		a[1] += delta / (0.45 if a[0] == "neu" else 0.5)
		if a[0] == "neu" and before < 1.0 and a[1] >= 1.0:
			_landed(i)
		if a[1] >= 1.0:
			_anim.erase(i)
		busy = true
	for s in _sparks:
		s[0] += s[1] * delta
		s[1] += Vector2(0, 600) * delta
		s[2] -= delta
	_sparks = _sparks.filter(func(s): return s[2] > 0.0)
	if busy or not _sparks.is_empty():
		queue_redraw()


func _cell(i: int) -> Vector2:
	return CELLS[i % Sticker.PER_PAGE] + _jitter(i)[1]


## Ein neuer Sticker ist aufgeklebt: Plopp und Sternchen.
func _landed(i: int) -> void:
	if i / Sticker.PER_PAGE != page:
		return # schon weitergeblaettert
	main._play(main.SND_PLOP, -3.0, randf_range(1.0, 1.25))
	_burst(_cell(i), 14)


func _burst(at: Vector2, n: int) -> void:
	var cols := [Color(1, 0.85, 0.2), Color(1, 0.45, 0.6), Color(0.45, 0.8, 1), Color(0.6, 0.95, 0.45)]
	for j in n:
		var ang := randf() * TAU
		var spd := randf_range(220, 460)
		_sparks.append([at, Vector2.from_angle(ang) * spd + Vector2(0, -160), randf_range(0.5, 0.9), cols[j % cols.size()]])


func _draw() -> void:
	var col: Color = Sticker.PAGES[page]["color"]
	draw_rect(Rect2(Vector2.ZERO, FIELD), col)
	# Tupfen im Hintergrund
	var dot := col.lightened(0.4)
	for row in range(0, 21):
		for c in range(0, 12):
			draw_circle(Vector2(c * 64 + (row % 2) * 32, row * 64), 7.0, dot)
	var shift := Vector2(_slide * FIELD.x, 0)
	# Albumseite
	var sb := StyleBoxFlat.new()
	sb.bg_color = Color(1, 1, 1, 0.55)
	sb.set_corner_radius_all(40)
	sb.border_color = col.darkened(0.15)
	sb.set_border_width_all(6)
	draw_style_box(sb, Rect2(Vector2(24, 172) + shift, Vector2(672, 868)))
	var first := page * Sticker.PER_PAGE
	for i in range(first, first + Sticker.PER_PAGE):
		var j := _jitter(i)
		var c := _cell(i) + shift
		var rot: float = j[0]
		var sc := 1.0
		var alpha := 1.0
		var have := i < earned
		if _anim.has(i):
			var a: Array = _anim[i]
			var t: float = clampf(a[1], 0.0, 1.0)
			match a[0]:
				"neu": # faellt von gross auf die Seite
					if a[1] < 0.0:
						have = false
					else:
						var e := 1.0 - pow(1.0 - t, 3.0)
						sc = lerpf(1.9, 1.0, e)
						rot += (1.0 - e) * 0.6
						alpha = minf(1.0, t * 3.0)
				"hopp": # huepft und wackelt
					c.y -= sin(t * PI) * 46.0
					sc = 1.0 + 0.22 * sin(t * PI)
					rot += sin(t * PI * 4.0) * 0.18 * (1.0 - t)
				"wackel": # fehlt noch: schuettelt sich
					c.x += sin(t * PI * 6.0) * 10.0 * (1.0 - t)
		var tex := _tex_for(i)
		draw_set_transform(c, rot, Vector2(sc, sc))
		if have:
			draw_texture(tex, Vector2(-HALF, -HALF) + Vector2(6, 8) / sc, Color(0, 0, 0, 0.16 * alpha))
			draw_texture(tex, Vector2(-HALF, -HALF), Color(1, 1, 1, alpha))
		else:
			draw_texture(tex, Vector2(-HALF, -HALF), Color(0.3, 0.25, 0.45, 0.15))
	draw_set_transform(Vector2.ZERO, 0.0, Vector2.ONE)
	for s in _sparks:
		_star(s[0], 9.0 * clampf(s[2] * 2.0, 0.0, 1.0), s[3])
	# Seitenpunkte: welche Seite, und ob sie voll ist
	var x0 := FIELD.x * 0.5 - DOT_GAP * (Sticker.PAGES.size() - 1) * 0.5
	for p in Sticker.PAGES.size():
		var full := earned >= (p + 1) * Sticker.PER_PAGE
		var pc: Color = Sticker.PAGES[p]["color"].darkened(0.35)
		var pos := Vector2(x0 + p * DOT_GAP, DOT_Y)
		draw_circle(pos, 19.0 if p == page else 13.0, Color.WHITE)
		draw_circle(pos, 15.0 if p == page else 9.0, pc if full or p == page else pc.lightened(0.45))
		if full:
			_star(pos, 8.0, Color(1, 0.9, 0.3))


func _star(c: Vector2, r: float, color: Color) -> void:
	if r <= 0.5:
		return
	var pts := PackedVector2Array()
	for k in 10:
		var rr := r if k % 2 == 0 else r * 0.45
		pts.append(c + Vector2.from_angle(-PI / 2.0 + k * PI / 5.0) * rr)
	draw_colored_polygon(pts, color)


func _gui_input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
		if event.pressed:
			_down = true
			_down_pos = event.position
		elif _down:
			_down = false
			var d: Vector2 = event.position - _down_pos
			if absf(d.x) > 90.0 and absf(d.x) > absf(d.y) * 1.3:
				_turn(-1 if d.x > 0.0 else 1)
			elif d.length() < 40.0:
				_tap(event.position)


func _tap(at: Vector2) -> void:
	if absf(at.y - DOT_Y) < 40.0:
		var x0 := FIELD.x * 0.5 - DOT_GAP * (Sticker.PAGES.size() - 1) * 0.5
		var p := roundi((at.x - x0) / DOT_GAP)
		if p >= 0 and p < Sticker.PAGES.size() and absf(at.x - (x0 + p * DOT_GAP)) < 30.0:
			if p != page:
				_go(p)
			return
	var first := page * Sticker.PER_PAGE
	for i in range(first, first + Sticker.PER_PAGE):
		if _cell(i).distance_to(at) < HALF * 0.95:
			if _anim.has(i) and _anim[i][0] == "neu":
				return
			if i < earned:
				_anim[i] = ["hopp", 0.0]
				main._play(main.SND_BOING, -6.0, randf_range(0.95, 1.35))
				_burst(_cell(i) + Vector2(0, -40), 8)
			else:
				_anim[i] = ["wackel", 0.0]
				main._play(main.SND_TAP, -6.0, 0.7)
			queue_redraw()
			return


## Neuer Sticker im Gewinn-Bild: springt herein, hinten drehen sich Strahlen.
## Antippen laesst ihn huepfen. Nichts muss weggeklickt werden.
class Reveal extends Control:
	var main
	var tex: Texture2D
	var _t := 0.0
	var _hop := 1.0

	func _ready() -> void:
		size = Vector2(300, 300)
		pivot_offset = size * 0.5
		mouse_filter = Control.MOUSE_FILTER_STOP

	func start(texture: Texture2D) -> void:
		tex = texture
		_t = 0.0
		_hop = 1.0
		visible = true
		queue_redraw()

	func _process(delta: float) -> void:
		if not is_visible_in_tree():
			return
		var before := _t
		_t += delta
		if before < 0.35 and _t >= 0.35:
			main._play(main.SND_DING, -6.0, 1.25)
		if _hop < 1.0:
			_hop = minf(1.0, _hop + delta * 2.0)
		queue_redraw()

	func _gui_input(event: InputEvent) -> void:
		if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
			_hop = 0.0
			main._play(main.SND_BOING, -6.0, randf_range(1.0, 1.3))

	func _draw() -> void:
		if tex == null:
			return
		var c := size * 0.5
		var grow := clampf((_t - 0.15) / 0.5, 0.0, 1.0)
		# Strahlen
		var rays := 12
		for k in rays:
			var a0 := _t * 0.6 + k * TAU / rays
			var pts := PackedVector2Array([c, c + Vector2.from_angle(a0) * 150.0 * grow, c + Vector2.from_angle(a0 + TAU / rays * 0.5) * 150.0 * grow])
			draw_colored_polygon(pts, Color(1, 0.92, 0.45, 0.55))
		# Sticker: springt mit Ueberschwingen herein
		var t := clampf(_t / 0.55, 0.0, 1.0)
		var s := 0.0
		if t > 0.0:
			var c1 := 1.70158
			var c3 := c1 + 1.0
			s = 1.0 + c3 * pow(t - 1.0, 3.0) + c1 * pow(t - 1.0, 2.0)
		var lift := sin(_hop * PI) * 36.0 if _hop < 1.0 else 0.0
		var rot := lerpf(-0.7, -0.08, t) + (sin(_hop * PI * 4.0) * 0.15 * (1.0 - _hop) if _hop < 1.0 else 0.0)
		draw_set_transform(c - Vector2(0, lift), rot, Vector2(s, s) * 1.05)
		draw_texture(tex, Vector2(-100, -100) + Vector2(6, 8), Color(0, 0, 0, 0.18))
		draw_texture(tex, Vector2(-100, -100))
		draw_set_transform(Vector2.ZERO, 0.0, Vector2.ONE)
