extends Control
## Level-Editor (im Eltern-Bereich): eigene Levels bauen und ausprobieren. Das
## Spielfeld wird verkleinert gezeigt; unten liegen die Werkzeuge. Gebaut wird
## direkt am Eintrag aus eigene.gd, im gleichen Format wie die eingebauten Levels.

const Eigene := preload("res://scripts/eigene.gd")
const Levelbild := preload("res://scripts/levelbild.gd")
const FIELD := Vector2(720, 1280)
const SC := 0.70
const OFF := Vector2(108, 116)
const RED_SIZES := {"rot_s": 22.0, "rot_m": 32.0, "rot_l": 46.0}
const TOOLS := [
	["gruen", "Grün"], ["rot_s", "Rot S"], ["rot_m", "Rot M"], ["rot_l", "Rot L"], ["stein", "Stein"], ["eis", "Eis"], ["kanone", "Kanone"],
	["stachel", "Stachel"], ["laser", "Laser"], ["biene", "Biene"], ["fels", "Felsen"], ["magnet", "Magnet"], ["weg", "Weg"], ["leer", "Leeren"],
]

# Bleiben erhalten, wenn man das Level zwischendurch ausprobiert
static var tool := "rot_s"
static var _undo: Array = []
static var _undo_id := 0

var main: Node
var entry := {} # Eintrag aus eigene.gd
var level := {}
var _drag_from = null
var _drag_to := Vector2.ZERO
var _tool_buttons := {}
var _msg: Label
var _picture: Control
var _over: Control # Rahmen, Magnetkreise und das Rechteck beim Ziehen
var _undo_button: Button


func _ready() -> void:
	size = FIELD
	mouse_filter = Control.MOUSE_FILTER_STOP
	level = entry["level"]
	if _undo_id != int(entry["id"]): # ein anderes Level als zuletzt
		_undo_id = int(entry["id"])
		_undo.clear()
		tool = "rot_s"
	var bg := ColorRect.new()
	bg.color = Color(0.93, 0.96, 1.0)
	bg.size = FIELD
	bg.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(bg)
	_picture = Levelbild.new()
	_picture.main = main
	_picture.view = Rect2(Vector2.ZERO, FIELD)
	_picture.position = OFF
	_picture.size = FIELD * SC
	add_child(_picture)
	_over = Control.new()
	_over.position = OFF
	_over.size = FIELD * SC
	_over.clip_contents = true
	_over.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_over.draw.connect(_draw_over)
	add_child(_over)
	var back = _top_button("Zurück", 14, 170)
	back.pressed.connect(go_back)
	var look = _top_button("Welt", 192, 130)
	look.pressed.connect(_next_look)
	_undo_button = _top_button("Rückgängig", 330, 206)
	_undo_button.add_theme_font_size_override("font_size", 30)
	_undo_button.pressed.connect(_take_back)
	var play = _top_button("Spielen", 544, 162)
	play.pressed.connect(_play)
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
	_refresh()


## Auch die Zurueck-Taste von Android
func go_back() -> void:
	main._editor_closed(entry)


func _top_button(text: String, x: float, w: float) -> Button:
	var b = main._make_button(text, Vector2(x, 20), Vector2(w, 80))
	b.add_theme_font_size_override("font_size", 34)
	add_child(b)
	return b


func _refresh() -> void:
	for k in _tool_buttons:
		_tool_buttons[k].modulate = Color.WHITE if k == tool else Color(0.85, 0.85, 0.85, 0.85)
	_undo_button.disabled = _undo.is_empty()
	_picture.show_level(level)
	_over.queue_redraw()


func _pick_tool(t: String) -> void:
	main._play(main.SND_TAP)
	if t == "leer":
		_remember()
		var fresh := Eigene.empty_level()
		if level.has("look"):
			fresh["look"] = level["look"]
		level = fresh
		_changed()
		_msg.text = "Alles weg. Bau etwas Neues!"
		return
	tool = t
	var help := {
		"gruen": "Tippe, wo die grüne Kugel startet.", "stein": "Ziehe ein Rechteck für einen Stein.",
		"eis": "Ziehe ein Rechteck für Eis.", "kanone": "Tippe, wo die Kanone stehen soll.",
		"laser": "Ziehe eine Linie für einen Laser.", "weg": "Tippe auf etwas, um es wegzunehmen.",
	}
	_msg.text = help.get(t, "Tippe ins Feld, um es hinzulegen.")
	_refresh()


## Aussehen: Hintergrund, Sand und Musik einer der sechs Welten.
func _next_look() -> void:
	main._play(main.SND_TAP)
	_remember()
	level["look"] = (int(level.get("look", 0)) + 1) % main.WORLDS.size()
	_msg.text = main.WORLDS[level["look"]]["name"]
	_changed()


func _play() -> void:
	main._play(main.SND_TAP)
	if not Eigene.playable(level):
		_msg.text = "Lege zuerst mindestens eine rote Kugel hin!"
		return
	main._open_custom(entry, "editor")


# --- Aendern, Speichern, Rueckgaengig ------------------------------------------

func _remember() -> void:
	_undo.append(level.duplicate(true))
	if _undo.size() > 40:
		_undo.pop_front()


func _changed() -> void:
	entry["level"] = level
	entry["done"] = false # geaendert: muss man wieder zuerst schaffen
	entry["won"] = false
	entry["new"] = true
	main.own.save_all()
	_refresh()


func _take_back() -> void:
	if _undo.is_empty():
		return
	main._play(main.SND_TAP)
	level = _undo.pop_back()
	_msg.text = ""
	_changed()


# --- Eingabe -----------------------------------------------------------------

func _to_field(p: Vector2) -> Vector2:
	return (p - OFF) / SC


## Nur Mausereignisse: Godot macht aus jedem Fingertipp auch eines. (Wer beides
## auswertet, legt alles doppelt hin.)
func _gui_input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
		var f := _to_field(event.position)
		if event.pressed:
			if not Rect2(Vector2.ZERO, FIELD).has_point(f):
				return
			if tool in ["stein", "eis", "laser"]:
				_drag_from = Vector2(clampf(f.x, 20, 700), clampf(f.y, 120, 1240))
				_drag_to = _drag_from
			else:
				_tap(f)
		elif _drag_from != null:
			_drag_to = Vector2(clampf(f.x, 20, 700), clampf(f.y, 120, 1240))
			_finish_drag(_drag_from, _drag_to)
			_drag_from = null
		_over.queue_redraw()
	elif event is InputEventMouseMotion and _drag_from != null:
		var f := _to_field(event.position)
		_drag_to = Vector2(clampf(f.x, 20, 700), clampf(f.y, 120, 1240))
		_over.queue_redraw()


func _tap(f: Vector2) -> void:
	f = Vector2(clampf(f.x, 40, 680), clampf(f.y, 150, 1210)).round()
	_remember()
	var placed := true
	match tool:
		"gruen":
			level["hero"]["pos"] = f
		"rot_s", "rot_m", "rot_l":
			var r: float = RED_SIZES[tool]
			f.y = minf(f.y, 1240 - r)
			placed = _add("greens", {"pos": f, "r": r})
		"stachel":
			placed = _add("spikes", {"pos": f, "r": 16.0})
		"biene":
			placed = _add("bees", {"pos": f, "speed": 80.0})
		"fels":
			placed = _add("boulders", {"pos": f, "r": 46.0})
		"magnet":
			placed = _add("magnets", {"pos": f, "r": 230.0, "strength": 650.0})
		"kanone": # zielt schraeg nach oben zur Mitte hin
			placed = _add("cannons", {"pos": f, "angle": 40.0 if f.x < 360.0 else -40.0, "power": 1000.0})
		"weg":
			placed = _erase(f)
	if placed:
		main._play(main.SND_PLOP, -6.0, 1.2)
		_changed()
	else:
		_undo.pop_back()


func _add(key: String, item) -> bool:
	var things := 0
	for a in Eigene.Code.ARTEN:
		things += level.get(a[0], []).size()
	if not level.has(key):
		level[key] = []
	if level[key].size() >= 40 or things >= 120:
		_msg.text = "Mehr passt nicht hinein."
		return false
	level[key].append(item)
	return true


func _finish_drag(a: Vector2, b: Vector2) -> void:
	_remember()
	var placed := false
	if tool == "laser":
		if a.distance_to(b) >= 40:
			placed = _add("lasers", {"a": a.round(), "b": b.round(), "on": 1.5, "off": 1.5, "phase": 0.0})
	else:
		var r := Rect2(a.round(), Vector2.ZERO).expand(b.round())
		if r.size.x >= 20 and r.size.y >= 16:
			placed = _add("stones" if tool == "stein" else "ice", Eigene.Code.rect_poly(r))
	if placed:
		main._play(main.SND_PLOP, -6.0, 0.9)
		_changed()
	else:
		_undo.pop_back()


## Naechstes Ding an dieser Stelle wegnehmen.
func _erase(f: Vector2) -> bool:
	for key in ["greens", "spikes", "bees", "boulders", "magnets", "cannons"]:
		var arr: Array = level.get(key, [])
		for i in arr.size():
			var r := float(arr[i].get("r", 30.0)) if key != "magnets" else 30.0
			if Vector2(arr[i]["pos"]).distance_to(f) < r + 20.0:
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
	return false


# --- Zeichnen ----------------------------------------------------------------

func _draw_over() -> void:
	_over.draw_set_transform(Vector2.ZERO, 0.0, Vector2(SC, SC))
	for m in level.get("magnets", []): # so weit zieht der Magnet
		_over.draw_arc(m["pos"], m["r"], 0, TAU, 48, Color(0.9, 0.2, 0.3, 0.5), 3.0, true)
	if _drag_from != null:
		if tool == "laser":
			_over.draw_line(_drag_from, _drag_to, Color(1, 0.15, 0.2, 0.8), 6.0)
		else:
			_over.draw_rect(Rect2(_drag_from, Vector2.ZERO).expand(_drag_to), Color(1, 1, 1, 0.5))
	_over.draw_set_transform(Vector2.ZERO, 0.0, Vector2.ONE)
	_over.draw_rect(Rect2(Vector2(1.5, 1.5), FIELD * SC - Vector2(3, 3)), Color(0.2, 0.3, 0.55), false, 3.0)
