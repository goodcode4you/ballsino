extends Control
## Eigene Levels als Bilder.
## Fuer Kinder: ein Bild antippen und spielen, kein Text noetig.
## Im Eltern-Bereich (parent): neue bauen, Codes einfuegen, und zu jedem Level
## eine Seite mit Spielen, Aendern, Teilen und Loeschen.

const Eigene := preload("res://scripts/eigene.gd")
const Code := preload("res://scripts/levelcode.gd")
const Levelbild := preload("res://scripts/levelbild.gd")
const FIELD := Vector2(720, 1280)
const BLUE := Color(0.2, 0.3, 0.55)

var main
var parent := false
var show_id := 0 # gleich die Seite dieses Levels zeigen
var note := "" # Meldung, die beim Oeffnen erscheint

static var _scrolled := {} # so weit war die Liste gescrollt (fuer Kinder / Eltern)
var _page: Control
var _msg: Label
var _kill_until := 0 # Loeschen: zweites Antippen bis zu diesem Zeitpunkt
var _back: Callable


func _ready() -> void:
	size = FIELD
	mouse_filter = Control.MOUSE_FILTER_STOP
	var e: Dictionary = main.own.find(show_id)
	if parent and not e.is_empty():
		_show_one(e)
	else:
		_show_list()
	if note != "":
		_msg.text = note


## Android-Zurueck: eine Seite zurueck.
func go_back() -> void:
	_back.call()


func _fresh(title: String) -> void:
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
	if title != "":
		_text(title, 56, 40, 80)
	_msg = _text("", 28, 230, 80)


func _text(t: String, font: int, y: float, h: float, color := BLUE) -> Label:
	var l: Label = main._make_label(font, color, Color.WHITE, 8)
	l.text = t
	l.position = Vector2(30, y)
	l.size = Vector2(FIELD.x - 60, h)
	l.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	l.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	_page.add_child(l)
	return l


func _button(t: String, r: Rect2, font: int, on_press: Callable) -> Button:
	var b: Button = main._make_button(t, r.position, r.size)
	b.add_theme_font_size_override("font_size", font)
	b.pressed.connect(on_press)
	_page.add_child(b)
	return b


# ---------------------------------------------------------------- Liste

func _show_list() -> void:
	_fresh("Eigene Levels")
	_back = main._open_parents if parent else main._open_worlds
	var top := 140.0
	if parent:
		top = 318.0
		_button("Neues Level", Rect2(20, 130, 330, 96), 36, _new_level)
		_button("Code einfügen", Rect2(370, 130, 330, 96), 36, paste)
	var scroll := ScrollContainer.new()
	scroll.position = Vector2(20, top)
	scroll.size = Vector2(680, 1140 - top)
	scroll.horizontal_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
	scroll.vertical_scroll_mode = ScrollContainer.SCROLL_MODE_SHOW_NEVER
	scroll.scroll_deadzone = 24
	_page.add_child(scroll)
	var grid := GridContainer.new()
	grid.columns = 3 if parent else 2
	grid.add_theme_constant_override("h_separation", 20)
	grid.add_theme_constant_override("v_separation", 20)
	scroll.add_child(grid)
	var shown := 0
	for e in main.own.list:
		if parent or Eigene.playable(e["level"]):
			grid.add_child(_tile(e))
			shown += 1
	scroll.get_v_scroll_bar().value_changed.connect(func(v: float) -> void: _scrolled[parent] = int(v))
	var at: int = _scrolled.get(parent, 0)
	if shown == 0:
		_text("Hier erscheinen deine Levels.\n\nBau selbst eines, oder füge einen Code ein, den dir jemand geschickt hat.", 34, 480, 260)
	_button("Zurück", Rect2(230, 1160, 260, 90), 40, func() -> void: _back.call())
	await get_tree().process_frame # erst jetzt ist die Hoehe bekannt
	if is_instance_valid(scroll):
		scroll.scroll_vertical = at


func _tile(e: Dictionary) -> Control:
	var w := 213.0 if parent else 330.0
	var pic_w := w - 24.0
	var pic_h := pic_w * 1140.0 / 720.0
	var tile := Button.new()
	tile.custom_minimum_size = Vector2(w, pic_h + 68.0)
	tile.mouse_filter = Control.MOUSE_FILTER_PASS # sonst kommt das Wischen nicht beim Scrollen an
	var st := StyleBoxFlat.new()
	st.bg_color = Color.WHITE
	st.set_corner_radius_all(22)
	st.border_color = Color(1.0, 0.76, 0.22)
	st.set_border_width_all(5)
	var dark := st.duplicate() as StyleBoxFlat
	dark.bg_color = Color(1.0, 0.93, 0.75)
	for s in ["normal", "hover", "focus"]:
		tile.add_theme_stylebox_override(s, st)
	tile.add_theme_stylebox_override("pressed", dark)
	var pic := Levelbild.new()
	pic.main = main
	pic.position = Vector2(12, 12)
	pic.size = Vector2(pic_w, pic_h)
	tile.add_child(pic)
	pic.show_level(e["level"])
	var l: Label = main._make_label(24 if parent else 32, BLUE, Color.WHITE, 4)
	l.text = e["name"]
	l.position = Vector2(8, pic_h + 14.0)
	l.size = Vector2(w - 16, 44)
	l.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	l.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	l.text_overrun_behavior = TextServer.OVERRUN_TRIM_ELLIPSIS
	tile.add_child(l)
	# Fuer Kinder: Stern, solange sie es nie gespielt haben, dann Haken, wenn sie
	# es geschafft haben. Fuer Eltern: Haken, wenn es sicher geht.
	if e["done"] if parent else (e["new"] or e["won"]):
		var m := Mark.new()
		m.kind = "neu" if e["new"] and not parent else "geschafft"
		m.position = Vector2(w - 44, 40)
		m.scale = Vector2.ONE * (0.8 if parent else 1.1)
		tile.add_child(m)
	tile.pressed.connect(func() -> void:
		main._play(main.SND_TAP)
		if parent:
			_show_one(e)
		else:
			main._open_custom(e, "kind"))
	return tile


func _new_level() -> void:
	main._play(main.SND_TAP)
	if main.own.list.size() >= Eigene.MAX:
		_msg.text = "Es sind schon %d Levels. Lösche zuerst eines." % Eigene.MAX
		return
	main._open_editor(main.own.add(Eigene.empty_level()))


## Code aus der Zwischenablage holen (die ganze Nachricht darf darin stehen).
func paste() -> void:
	main._play(main.SND_TAP)
	var res := Code.decode(DisplayServer.clipboard_get())
	match res.get("error", ""):
		"kein":
			_msg.text = "Kein Level-Code gefunden. Kopiere zuerst die ganze Nachricht, in der der Code steht."
			return
		"kaputt":
			_msg.text = "Der Code ist nicht vollständig. Kopiere bitte die ganze Nachricht."
			return
		"neuer":
			_msg.text = "Dieses Level braucht eine neuere Version von Ballsino."
			return
	var old: Dictionary = main.own.same_as(res["level"])
	if not old.is_empty():
		_show_one(old)
		_msg.text = "Dieses Level hast du schon."
		return
	if main.own.list.size() >= Eigene.MAX:
		_msg.text = "Es sind schon %d Levels. Lösche zuerst eines." % Eigene.MAX
		return
	var e: Dictionary = main.own.add(res["level"], res["name"])
	main.own.save_all()
	main._play(main.SND_DING)
	_show_one(e)
	_msg.text = "Eingefügt! Dein Kind findet es unter «Eigene Levels»."


# ---------------------------------------------------------------- Ein Level

func _show_one(e: Dictionary) -> void:
	_fresh("")
	_back = _show_list
	_kill_until = 0
	var ok := Eigene.playable(e["level"])
	var edit := LineEdit.new()
	edit.text = e["name"]
	edit.max_length = Code.MAX_NAME
	edit.position = Vector2(110, 34)
	edit.size = Vector2(500, 84)
	edit.alignment = HORIZONTAL_ALIGNMENT_CENTER
	edit.context_menu_enabled = false
	edit.add_theme_font_size_override("font_size", 42)
	edit.add_theme_color_override("font_color", BLUE)
	edit.add_theme_color_override("caret_color", BLUE)
	var st := StyleBoxFlat.new()
	st.bg_color = Color.WHITE
	st.set_corner_radius_all(24)
	st.border_color = Color(0.7, 0.78, 0.92)
	st.set_border_width_all(4)
	st.content_margin_left = 20
	st.content_margin_right = 20
	for s in ["normal", "focus"]:
		edit.add_theme_stylebox_override(s, st)
	var rename := func() -> void:
		var n := Code.clean_name(edit.text)
		if n != "" and n != e["name"]:
			e["name"] = n
			main.own.save_all()
	edit.text_changed.connect(func(_t: String) -> void: rename.call())
	edit.text_submitted.connect(func(_t: String) -> void: edit.release_focus())
	edit.focus_exited.connect(func() -> void: edit.text = e["name"])
	_page.add_child(edit)
	var pic := Levelbild.new()
	pic.main = main
	pic.position = Vector2(178, 140)
	pic.size = Vector2(364, 364.0 * 1140.0 / 720.0)
	_page.add_child(pic)
	pic.show_level(e["level"])
	var state := "Schon geschafft." if e["done"] else "Noch nie geschafft. Spiele es vor dem Teilen einmal durch, dann ist sicher, dass es geht."
	if not ok:
		state = "Es fehlt noch mindestens eine rote Kugel."
	_text(state, 26, 722, 70, Color(0.25, 0.55, 0.2) if e["done"] else Color(0.75, 0.42, 0.05))
	var play := _button("Spielen", Rect2(20, 800, 330, 110), 42, func() -> void:
		main._play(main.SND_TAP)
		main._open_custom(e, "eltern"))
	_button("Ändern", Rect2(370, 800, 330, 110), 42, func() -> void: main._open_editor(e))
	var share := _button("Teilen", Rect2(20, 930, 330, 110), 42, _share.bind(e))
	var kill := _button("Löschen", Rect2(370, 930, 330, 110), 42, func() -> void: pass)
	kill.pressed.connect(_kill.bind(e, kill))
	play.disabled = not ok
	share.disabled = not ok
	_msg.position.y = 1054
	_msg.size.y = 90
	_button("Zurück", Rect2(230, 1160, 260, 90), 40, func() -> void:
		main._play(main.SND_TAP)
		_show_list())


## Loeschen braucht ein zweites Antippen.
func _kill(e: Dictionary, b: Button) -> void:
	main._play(main.SND_TAP)
	if Time.get_ticks_msec() > _kill_until:
		_kill_until = Time.get_ticks_msec() + 4000
		b.text = "Wirklich?"
		b.modulate = Color(1.0, 0.6, 0.6)
		_msg.text = "Nochmals tippen löscht «%s» für immer." % e["name"]
		return
	main.own.remove(e["id"])
	main.own.save_all()
	_show_list()


static func message(e: Dictionary) -> String:
	return "Ballsino-Level «%s»\n\nSo kommt es ins Spiel: diese ganze Nachricht kopieren, in Ballsino «Eltern» öffnen und auf «Code einfügen» tippen.\n\n%s" % [e["name"], Code.encode(e["level"], e["name"])]


## Teilen: Code kopieren und das Teilen-Menue von Android oeffnen (WhatsApp,
## SMS, E-Mail ...). Klappt das Menue nicht, bleibt der kopierte Code.
func _share(e: Dictionary) -> void:
	main._play(main.SND_TAP)
	var text := message(e)
	DisplayServer.clipboard_set(text)
	_msg.text = "Der Code ist kopiert. Du kannst ihn zum Beispiel in WhatsApp einfügen und verschicken."
	if not Engine.has_singleton("AndroidRuntime"):
		return
	var activity = Engine.get_singleton("AndroidRuntime").getActivity()
	var Intent = JavaClassWrapper.wrap("android.content.Intent")
	if activity == null or Intent == null:
		return
	var send = Intent.Intent()
	send.setAction(Intent.ACTION_SEND)
	send.setType("text/plain")
	send.putExtra(Intent.EXTRA_TEXT, text)
	activity.startActivity(Intent.createChooser(send, "Level teilen"))


## Runde Marke: Haken (geschafft), Stern (neu) oder nur ein roter Punkt.
class Mark extends Node2D:
	var kind := "punkt"

	func _draw() -> void:
		draw_circle(Vector2(0, 2), 27.0, Color(0, 0, 0, 0.2))
		draw_circle(Vector2.ZERO, 27.0, Color.WHITE)
		draw_circle(Vector2.ZERO, 23.0, Color(0.35, 0.75, 0.25) if kind == "geschafft" else Color(0.92, 0.25, 0.35))
		if kind == "neu":
			var pts := PackedVector2Array()
			for k in 10:
				pts.append(Vector2.from_angle(-PI / 2.0 + k * PI / 5.0) * (17.0 if k % 2 == 0 else 8.0))
			draw_colored_polygon(pts, Color(1.0, 0.9, 0.35))
		elif kind == "geschafft":
			draw_polyline(PackedVector2Array([Vector2(-11, 1), Vector2(-3, 10), Vector2(12, -8)]), Color.WHITE, 7.0, true)
