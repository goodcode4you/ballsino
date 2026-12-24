extends Control
## Tor zum Eltern-Bereich: eine Rechenaufgabe, die kleine Kinder nicht loesen.
## Ohne Eingabe schliesst es sich von selbst, damit ein Kind hier nicht haengen
## bleibt. Die zweite Ziffer reicht, es braucht kein OK.

const FIELD := Vector2(720, 1280)
const WAIT := 20.0 # Sekunden ohne Tippen, dann zurueck
const TRIES := 3

var main
var on_open: Callable # richtig gerechnet
var on_back: Callable # zurueck oder zu lange gewartet

var _want := 0
var _typed := ""
var _task: Label
var _boxes: Array = []
var _box_row: Control
var _idle := 0.0
var _wrong := 0
var _locked := false


func _ready() -> void:
	size = FIELD
	mouse_filter = Control.MOUSE_FILTER_STOP
	var bg := ColorRect.new()
	bg.color = Color(0.93, 0.96, 1.0)
	bg.size = FIELD
	bg.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(bg)
	var title: Label = main._make_label(56, Color(0.2, 0.3, 0.55), Color.WHITE, 12)
	title.text = "Für Eltern"
	title.position = Vector2(0, 40)
	title.size = Vector2(FIELD.x, 80)
	title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	add_child(title)
	_task = main._make_label(84, Color(0.2, 0.3, 0.55), Color.WHITE, 12)
	_task.position = Vector2(60, 250)
	_task.size = Vector2(350, 120)
	_task.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT
	_task.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	add_child(_task)
	_box_row = Control.new()
	_box_row.position = Vector2(440, 250)
	_box_row.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(_box_row)
	for i in 2:
		var l: Label = main._make_label(76, Color(0.2, 0.3, 0.55), Color.WHITE, 0)
		var st := StyleBoxFlat.new()
		st.bg_color = Color.WHITE
		st.set_corner_radius_all(20)
		st.border_color = Color(0.7, 0.78, 0.92)
		st.set_border_width_all(4)
		l.add_theme_stylebox_override("normal", st)
		l.position = Vector2(i * 106, 0)
		l.size = Vector2(94, 120)
		l.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		l.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
		_box_row.add_child(l)
		_boxes.append(l)
	var keys := ["1", "2", "3", "4", "5", "6", "7", "8", "9", "C", "0"]
	for i in keys.size():
		var b: Button = main._make_button(keys[i], Vector2(115 + (i % 3) * 170, 470 + (i / 3) * 135), Vector2(150, 115))
		b.add_theme_font_size_override("font_size", 52)
		b.pressed.connect(_key.bind(keys[i]))
		add_child(b)
	var back: Button = main._make_button("Zurück", Vector2(230, 1160), Vector2(260, 90))
	back.pressed.connect(go_back)
	add_child(back)
	_new_task()


func go_back() -> void:
	main._play(main.SND_TAP)
	on_back.call()


func _new_task() -> void:
	var before := _want
	while _want == before:
		var a := randi_range(6, 9)
		var b := randi_range(6, 9)
		_want = a * b
		_task.text = "%d × %d =" % [a, b]
	_typed = ""
	_show_typed()


func _show_typed() -> void:
	for i in 2:
		_boxes[i].text = _typed[i] if i < _typed.length() else ""


func _key(k: String) -> void:
	_idle = 0.0
	if _locked:
		return
	main._play(main.SND_TAP)
	_typed = "" if k == "C" else _typed + k
	_show_typed()
	if _typed.length() < 2:
		return
	_locked = true
	if int(_typed) == _want:
		main._play(main.SND_DING, -4.0)
		await get_tree().create_timer(0.15).timeout
		on_open.call()
		return
	_wrong += 1
	var tw := create_tween()
	for x in [-16.0, 14.0, -10.0, 6.0, 0.0]:
		tw.tween_property(_box_row, "position:x", 440.0 + x, 0.06)
	await tw.finished
	if _wrong >= TRIES:
		on_back.call()
		return
	_locked = false
	_new_task()


func _process(delta: float) -> void:
	_idle += delta
	if _idle > WAIT:
		_idle = -1000.0
		on_back.call()
