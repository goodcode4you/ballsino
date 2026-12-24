extends Control
## Eltern-Bereich hinter der Rechenaufgabe (tor.gd): eigene Levels, Spielzeit,
## Toene, Version und Lizenzen. "page" ist "seite", "zeit" (die Spielzeit ist
## um: wie weiter?) oder "lizenzen".

const FIELD := Vector2(720, 1280)
const BLUE := Color(0.2, 0.3, 0.55)
const MINUTES := [0, 10, 15, 20, 30, 45, 60, 90] # Spielzeit pro Tag, 0 = aus

var main
var page := "seite"
var _page: Control
var _back: Callable


func _ready() -> void:
	size = FIELD
	mouse_filter = Control.MOUSE_FILTER_STOP
	_show()


## Android-Zurueck: eine Seite zurueck.
func go_back() -> void:
	main._play(main.SND_TAP)
	_back.call()


func _show() -> void:
	if _page:
		_page.queue_free()
	_page = Control.new()
	_page.size = FIELD
	_page.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(_page)
	var bg := ColorRect.new()
	bg.color = Color(0.93, 0.96, 1.0)
	bg.size = FIELD
	bg.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_page.add_child(bg)
	match page:
		"zeit":
			_time_page()
		"lizenzen":
			_license_page()
		_:
			_main_page()
	_button("Zurück", Rect2(230, 1160, 260, 90), 40, go_back)


func _go(p: String) -> void:
	main._play(main.SND_TAP)
	page = p
	_show()


func _text(t: String, font: int, r: Rect2, align := HORIZONTAL_ALIGNMENT_CENTER) -> Label:
	var l: Label = main._make_label(font, BLUE, Color.WHITE, 8 if font > 40 else 0)
	l.text = t
	l.position = r.position
	l.size = r.size
	l.horizontal_alignment = align
	l.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	_page.add_child(l)
	return l


func _button(t: String, r: Rect2, font: int, on_press: Callable) -> Button:
	var b: Button = main._make_button(t, r.position, r.size)
	b.add_theme_font_size_override("font_size", font)
	b.pressed.connect(on_press)
	_page.add_child(b)
	return b


func _panel(title: String, r: Rect2) -> void:
	var p := Panel.new()
	p.position = r.position
	p.size = r.size
	p.mouse_filter = Control.MOUSE_FILTER_IGNORE
	var st := StyleBoxFlat.new()
	st.bg_color = Color(1, 1, 1, 0.85)
	st.set_corner_radius_all(30)
	p.add_theme_stylebox_override("panel", st)
	_page.add_child(p)
	_text(title, 32, Rect2(r.position + Vector2(24, 12), Vector2(r.size.x - 48, 46)), HORIZONTAL_ALIGNMENT_LEFT)


static func _minutes(sec: float) -> String:
	var m := int(sec / 60.0)
	return "1 Minute" if m == 1 else "%d Minuten" % m


# ---------------------------------------------------------------- Hauptseite

func _main_page() -> void:
	_back = main._leave_parents
	_text("Eltern", 56, Rect2(0, 40, FIELD.x, 80))
	_panel("Eigene Levels", Rect2(20, 136, 680, 186))
	_button("Bauen, teilen", Rect2(40, 200, 312, 100), 36, func() -> void:
		main._play(main.SND_TAP)
		main._open_own(true))
	_button("Code einfügen", Rect2(368, 200, 312, 100), 36, func() -> void: main._open_own(true).paste())

	_panel("Spielzeit pro Tag", Rect2(20, 342, 680, 322))
	var value := _text("", 44, Rect2(170, 422, 380, 70))
	var info := _text("", 25, Rect2(44, 518, 632, 140))
	var refresh := func() -> void:
		value.text = "ohne Grenze" if main.limit_min == 0 else "%d Minuten" % main.limit_min
		info.text = "Heute gespielt: %s." % _minutes(main.played)
		if main.limit_min > 0:
			info.text += "\nIst die Zeit um, schläft die Kugel ein. Weiter geht es dann über «Eltern» oder morgen."
	var step := func(dir: int) -> void:
		main._play(main.SND_TAP)
		var i := MINUTES.find(main.limit_min)
		main.limit_min = MINUTES[clampi(maxi(i, 0) + dir, 0, MINUTES.size() - 1)]
		main.allowed = 0.0 # neue Grenze gilt sofort
		main._save_progress()
		refresh.call()
	_button("−", Rect2(40, 406, 120, 100), 52, step.bind(-1))
	_button("+", Rect2(560, 406, 120, 100), 52, step.bind(1))
	refresh.call()

	_panel("Ton und Vibration", Rect2(20, 684, 680, 186))
	var rows := [["Musik", "opt_music"], ["Töne", "opt_sfx"], ["Vibration", "opt_vibe"]]
	for i in rows.size():
		_toggle(rows[i][0], rows[i][1], Rect2(40 + i * 217, 748, 205, 100))

	var nr: int = main._own_build()
	_panel("Ballsino, Version %d" % nr if nr > 0 else "Ballsino", Rect2(20, 890, 680, 186))
	if main.update_url != "":
		_button("Version %d laden" % main.update_nr, Rect2(40, 954, 400, 100), 34, func() -> void: OS.shell_open(main.update_url))
	else:
		_text("Das ist die neueste Version." if nr > 0 else "Entwicklungsversion", 26, Rect2(40, 984, 400, 50))
	_button("Lizenzen", Rect2(456, 954, 224, 100), 34, _go.bind("lizenzen"))


func _toggle(label: String, key: String, r: Rect2) -> void:
	var b := _button("", r, 30, func() -> void: pass)
	var refresh := func() -> void:
		b.text = "%s %s" % [label, "an" if main.get(key) else "aus"]
		b.modulate = Color.WHITE if main.get(key) else Color(0.75, 0.75, 0.75)
	refresh.call()
	b.pressed.connect(func() -> void:
		main.set(key, not main.get(key))
		refresh.call()
		main._save_progress()
		main._update_music(main.level_index)
		main._play(main.SND_TAP)
		if key == "opt_vibe":
			main._buzz(60))


# ---------------------------------------------------------------- Spielzeit um

func _time_page() -> void:
	_back = main._leave_parents
	_text("Spielzeit", 56, Rect2(0, 40, FIELD.x, 80))
	_text("Heute gespielt: %s.\nWie geht es weiter?" % _minutes(main.played), 34, Rect2(40, 220, 640, 110))
	_button("Noch 10 Minuten", Rect2(110, 400, 500, 120), 42, func() -> void: _allow(main.played + 600.0))
	_button("Heute ohne Grenze", Rect2(110, 550, 500, 120), 42, func() -> void: _allow(1e9))
	_button("Mehr einstellen", Rect2(110, 700, 500, 120), 42, _go.bind("seite"))


func _allow(sec: float) -> void:
	main.allowed = sec
	main._save_progress()
	_back.call()


# ---------------------------------------------------------------- Lizenzen

func _license_page() -> void:
	_back = _go.bind("seite")
	_text("Lizenzen", 56, Rect2(0, 40, FIELD.x, 80))
	var scroll := ScrollContainer.new()
	scroll.position = Vector2(30, 140)
	scroll.size = Vector2(660, 990)
	scroll.horizontal_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
	scroll.vertical_scroll_mode = ScrollContainer.SCROLL_MODE_SHOW_NEVER
	_page.add_child(scroll)
	var l := _text("", 22, Rect2())
	_page.remove_child(l)
	l.horizontal_alignment = HORIZONTAL_ALIGNMENT_LEFT
	l.custom_minimum_size = Vector2(660, 0)
	# Zeilen eines Absatzes zusammenfuegen, damit sie am Handy sauber umbrechen
	var out := ""
	for line in FileAccess.get_file_as_string("res://assets/LIZENZEN.txt").split("\n"):
		line = line.strip_edges()
		if line.begins_with("===") or line.begins_with("---"):
			out = out.strip_edges(false) + "\n\n"
		elif line == "":
			out = out.strip_edges(false) + "\n\n"
		elif line.begins_with("- "):
			out = out.strip_edges(false) + "\n" + line + " "
		else:
			out += line + " "
	l.text = "Ballsino wurde mit der Godot Engine gemacht (MIT-Lizenz, godotengine.org/license).\n\n" + out
	scroll.add_child(l)
