extends Control
## Level-Editor: Kinder bauen eigene Levels, speichern sie in drei Plaetzen und
## spielen sie. Das Spielfeld wird verkleinert gezeigt; unten liegen die Werkzeuge.
## Gespeichert wird im gleichen Format wie die eingebauten Levels.

const Elemente := preload("res://scripts/elemente.gd")
const SAVE := "user://eigene.cfg"
const FIELD := Vector2(720, 1280)
const SC := 0.70
const OFF := Vector2(108, 116)
const RED_SIZES := {"rot_s": 22.0, "rot_m": 32.0, "rot_l": 46.0}
const TOOLS := [
	["gruen", "Grün"], ["rot_s", "Rot S"], ["rot_m", "Rot M"], ["rot_l", "Rot L"], ["stein", "Stein"], ["eis", "Eis"], ["wolke", "Wolke"],
	["stachel", "Stachel"], ["laser", "Laser"], ["biene", "Biene"], ["fels", "Felsen"], ["magnet", "Magnet"], ["weg", "Weg"], ["leer", "Leeren"],
]

var main: Node
var slot := 1
var level := {}
var tool := "rot_s"
var _drag_from = null
var _drag_to := Vector2.ZERO
var _tool_buttons := {}
var _slot_buttons: Array = []
var _msg: Label


func _ready() -> void:
	size = FIELD
	mouse_filter = Control.MOUSE_FILTER_STOP
	var cf := ConfigFile.new()
	cf.load(SAVE)
	slot = int(cf.get_value("editor", "platz", 1))
	_load_slot()
	var back = main._make_button("Zurück", Vector2(14, 20), Vector2(200, 80))
	back.add_theme_font_size_override("font_size", 34)
	back.pressed.connect(func() -> void: main._open_worlds())
	add_child(back)
	for i in 3:
		var b = main._make_button(str(i + 1), Vector2(232 + i * 88, 20), Vector2(78, 80))
		b.add_theme_font_size_override("font_size", 34)
		b.pressed.connect(_pick_slot.bind(i + 1))
		add_child(b)
		_slot_buttons.append(b)
	var play = main._make_button("Spielen", Vector2(506, 20), Vector2(200, 80))
	play.add_theme_font_size_override("font_size", 34)
	play.pressed.connect(_play)
	add_child(play)
	for i in TOOLS.size():
		var t: Array = TOOLS[i]
		var b = main._make_button(t[1], Vector2(8 + (i % 7) * 101, 1050 + (i / 7) * 112), Vector2(96, 100))
		b.add_theme_font_size_override("font_size", 24)
		b.pressed.connect(_pick_tool.bind(t[0]))
		add_child(b)
		_tool_buttons[t[0]] = b
	_msg = Label.new()
	_msg.position = Vector2(0, 1010)
	_msg.size = Vector2(720, 44)
	_msg.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_msg.add_theme_font_size_override("font_size", 28)
	_msg.add_theme_color_override("font_color", Color(0.2, 0.3, 0.55))
	_msg.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(_msg)
	_refresh_buttons()


func _empty_level() -> Dictionary:
	return {"hint": "Mein Level!", "dough_color": Color(1, 1, 1), "dough": [Rect2(20, 300, 680, 940)], "stones": [],
		"hero": {"pos": Vector2(360, 270), "r": 36.0}, "greens": []}


func _load_slot() -> void:
	var cf := ConfigFile.new()
	cf.load(SAVE)
	level = cf.get_value("plaetze", str(slot), _empty_level())
	if level.has("water"): # aus Wasser wurde die Wolke
		level["clouds"] = level.get("clouds", []) + level["water"]
		level.erase("water")


func _save() -> void:
	_update_dough()
	var cf := ConfigFile.new()
	cf.load(SAVE)
	cf.set_value("plaetze", str(slot), level)
	cf.set_value("editor", "platz", slot)
	cf.save(SAVE)


func _pick_slot(n: int) -> void:
	main._play(main.SND_TAP)
	_save()
	slot = n
	_load_slot()
	_save()
	_refresh_buttons()
	queue_redraw()


func _pick_tool(t: String) -> void:
	main._play(main.SND_TAP)
	if t == "leer":
		level = _empty_level()
		_save()
		queue_redraw()
		_msg.text = "Alles weg. Bau etwas Neues!"
		return
	tool = t
	_refresh_buttons()
	var help := {
		"gruen": "Tippe, wo deine grüne Kugel startet.", "stein": "Ziehe ein Rechteck für einen Stein.",
		"eis": "Ziehe ein Rechteck für Eis.", "wolke": "Ziehe ein Rechteck für eine Wolke.",
		"laser": "Ziehe eine Linie für einen Laser.", "weg": "Tippe auf etwas, um es wegzunehmen.",
	}
	_msg.text = help.get(t, "Tippe ins Feld, um es hinzulegen.")


func _refresh_buttons() -> void:
	for k in _tool_buttons:
		_tool_buttons[k].modulate = Color.WHITE if k == tool else Color(0.85, 0.85, 0.85, 0.85)
	for i in _slot_buttons.size():
		_slot_buttons[i].modulate = Color.WHITE if i + 1 == slot else Color(0.8, 0.8, 0.8, 0.8)


func _play() -> void:
	if level["greens"].is_empty():
		_msg.text = "Lege zuerst mindestens eine rote Kugel hin!"
		main._play(main.SND_TAP)
		return
	_save()
	main._play(main.SND_TAP)
	var data: Dictionary = level.duplicate(true)
	main._open_custom(data)


# --- Eingabe -----------------------------------------------------------------

func _to_field(p: Vector2) -> Vector2:
	return (p - OFF) / SC


func _gui_input(event: InputEvent) -> void:
	var pos := Vector2.ZERO
	var pressed := false
	var released := false
	var moved := false
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
		pos = event.position
		pressed = event.pressed
		released = not event.pressed
	elif event is InputEventScreenTouch:
		pos = event.position
		pressed = event.pressed
		released = not event.pressed
	elif event is InputEventMouseMotion or event is InputEventScreenDrag:
		pos = event.position
		moved = true
	else:
		return
	var f := _to_field(pos)
	var inside := f.x >= 0 and f.y >= 0 and f.x <= FIELD.x and f.y <= FIELD.y
	if pressed and inside:
		if tool in ["stein", "eis", "wolke", "laser"]:
			_drag_from = f
			_drag_to = f
		else:
			_tap(f)
		queue_redraw()
	elif moved and _drag_from != null:
		_drag_to = Vector2(clampf(f.x, 20, 700), clampf(f.y, 120, 1240))
		queue_redraw()
	elif released and _drag_from != null:
		_drag_to = Vector2(clampf(f.x, 20, 700), clampf(f.y, 120, 1240))
		_finish_drag(_drag_from, _drag_to)
		_drag_from = null
		queue_redraw()


func _tap(f: Vector2) -> void:
	f = Vector2(clampf(f.x, 40, 680), clampf(f.y, 150, 1210))
	var placed := true
	match tool:
		"gruen":
			level["hero"]["pos"] = f.round()
		"rot_s", "rot_m", "rot_l":
			var r: float = RED_SIZES[tool]
			f.y = minf(f.y, 1240 - r)
			level["greens"].append({"pos": f.round(), "r": r})
		"stachel":
			_add("spikes", {"pos": f.round(), "r": 16.0})
		"biene":
			_add("bees", {"pos": f.round(), "speed": 80.0})
		"fels":
			_add("boulders", {"pos": f.round(), "r": 46.0})
		"magnet":
			_add("magnets", {"pos": f.round(), "r": 230.0, "strength": 650.0})
		"weg":
			placed = _erase(f)
	if placed:
		main._play(main.SND_PLOP, -6.0, 1.2)
		_save()


func _add(key: String, item) -> void:
	if not level.has(key):
		level[key] = []
	level[key].append(item)


func _finish_drag(a: Vector2, b: Vector2) -> void:
	if tool == "laser":
		if a.distance_to(b) < 40:
			return
		_add("lasers", {"a": a.round(), "b": b.round(), "on": 1.5, "off": 1.5, "phase": 0.0})
	else:
		var r := Rect2(a, Vector2.ZERO).expand(b)
		if r.size.x < 20 or r.size.y < 16:
			return
		r = Rect2(r.position.round(), r.size.round())
		match tool:
			"stein":
				level["stones"].append([r.position, Vector2(r.end.x, r.position.y), r.end, Vector2(r.position.x, r.end.y)])
			"eis":
				_add("ice", [r.position, Vector2(r.end.x, r.position.y), r.end, Vector2(r.position.x, r.end.y)])
			"wolke":
				_add("clouds", r)
	main._play(main.SND_PLOP, -6.0, 0.9)
	_save()


## Naechstes Ding an dieser Stelle wegnehmen.
func _erase(f: Vector2) -> bool:
	for key in ["greens", "spikes", "bees", "boulders", "magnets"]:
		var arr: Array = level.get(key, [])
		for i in arr.size():
			if Vector2(arr[i]["pos"]).distance_to(f) < float(arr[i].get("r", 30.0)) + 20.0:
				arr.remove_at(i)
				return true
	for l in level.get("lasers", []):
		if Geometry2D.get_closest_point_to_segment(f, l["a"], l["b"]).distance_to(f) < 30:
			level["lasers"].erase(l)
			return true
	for key in ["stones", "ice"]:
		for poly in level.get(key, []):
			if Geometry2D.is_point_in_polygon(f, PackedVector2Array(poly)):
				level[key].erase(poly)
				return true
	for w in level.get("clouds", []):
		if w.has_point(f):
			level["clouds"].erase(w)
			return true
	return false


## Sand ueberall, ausser in den Wolken.
func _update_dough() -> void:
	var parts: Array = [Rect2(20, 300, 680, 940)]
	for w in level.get("clouds", []):
		var next: Array = []
		for p in parts:
			if not p.intersects(w):
				next.append(p)
				continue
			var hole: Rect2 = p.intersection(w)
			if hole.position.y > p.position.y:
				next.append(Rect2(p.position.x, p.position.y, p.size.x, hole.position.y - p.position.y))
			if hole.end.y < p.end.y:
				next.append(Rect2(p.position.x, hole.end.y, p.size.x, p.end.y - hole.end.y))
			if hole.position.x > p.position.x:
				next.append(Rect2(p.position.x, hole.position.y, hole.position.x - p.position.x, hole.size.y))
			if hole.end.x < p.end.x:
				next.append(Rect2(hole.end.x, hole.position.y, p.end.x - hole.end.x, hole.size.y))
		parts = next
	level["dough"] = parts


# --- Zeichnen ----------------------------------------------------------------

func _draw() -> void:
	draw_rect(Rect2(Vector2.ZERO, FIELD), Color(0.93, 0.96, 1.0))
	draw_set_transform(OFF, 0.0, Vector2(SC, SC))
	draw_rect(Rect2(0, 0, 720, 1280), Color(0.6, 0.8, 1.0))
	draw_rect(Rect2(20, 300, 680, 940), Color(0.62, 0.45, 0.3))
	for w in level.get("clouds", []):
		Elemente.Wolke.paint(self, Elemente.Wolke.shape(w), 0.0, "", 0.0)
	draw_rect(Rect2(0, 120, 20, 1160), Color(0.5, 0.5, 0.6))
	draw_rect(Rect2(700, 120, 20, 1160), Color(0.5, 0.5, 0.6))
	draw_rect(Rect2(0, 1240, 720, 40), Color(0.5, 0.5, 0.6))
	for poly in level["stones"]:
		draw_colored_polygon(PackedVector2Array(poly), Color(0.55, 0.55, 0.62))
	for poly in level.get("ice", []):
		draw_colored_polygon(PackedVector2Array(poly), Color(0.75, 0.92, 1.0))
	for l in level.get("lasers", []):
		draw_line(l["a"], l["b"], Color(1, 0.15, 0.2), 6.0)
	for m in level.get("magnets", []):
		draw_arc(m["pos"], m["r"], 0, TAU, 48, Color(0.9, 0.2, 0.3, 0.4), 3.0)
		draw_arc(m["pos"] + Vector2(0, 2), 18.0, 0.0, PI, 16, Color(0.9, 0.15, 0.2), 12.0)
	for b in level.get("boulders", []):
		draw_circle(b["pos"], b["r"], Color(0.55, 0.52, 0.5))
	for sp in level.get("spikes", []):
		draw_circle(sp["pos"], 20.0, Color(0.35, 0.2, 0.45))
		for k in 8:
			var a := TAU * k / 8.0
			draw_line(sp["pos"], sp["pos"] + Vector2(cos(a), sin(a)) * 28.0, Color(0.35, 0.2, 0.45), 4.0)
	for be in level.get("bees", []):
		draw_circle(be["pos"], 22.0, Color(1.0, 0.8, 0.1))
		draw_line(be["pos"] + Vector2(-8, -18), be["pos"] + Vector2(-8, 18), Color(0.1, 0.1, 0.1), 5.0)
		draw_line(be["pos"] + Vector2(6, -20), be["pos"] + Vector2(6, 20), Color(0.1, 0.1, 0.1), 5.0)
	for g in level["greens"]:
		draw_circle(g["pos"], g["r"], Color(0.9, 0.2, 0.2))
		draw_circle(g["pos"] + Vector2(-g["r"] * 0.3, -g["r"] * 0.3), g["r"] * 0.25, Color(1, 1, 1, 0.5))
	var h: Dictionary = level["hero"]
	draw_circle(h["pos"], h["r"], Color(0.45, 0.8, 0.2))
	draw_circle(h["pos"] + Vector2(-10, -10), 8.0, Color(1, 1, 1, 0.5))
	if _drag_from != null:
		if tool == "laser":
			draw_line(_drag_from, _drag_to, Color(1, 0.15, 0.2, 0.7), 6.0)
		else:
			draw_rect(Rect2(_drag_from, Vector2.ZERO).expand(_drag_to), Color(1, 1, 1, 0.5))
	draw_set_transform(Vector2.ZERO, 0.0, Vector2.ONE)
	draw_rect(Rect2(OFF, FIELD * SC), Color(0.2, 0.3, 0.55), false, 3.0)
