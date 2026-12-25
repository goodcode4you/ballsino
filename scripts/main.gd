extends Node2D
## Hauptszene: baut Level, Knoepfe, Steuerung, Geraeusche und Effekte auf.

const KneteScript := preload("res://scripts/knete.gd")
const KulliScript := preload("res://scripts/kulli.gd")
const Levels := preload("res://scripts/levels.gd")
const LevelsHard := preload("res://scripts/levels_hard.gd")
const LevelsNeu := preload("res://scripts/levels_neu.gd")
const Levels500 := preload("res://scripts/levels_500.gd")
const Levels600 := preload("res://scripts/levels_600.gd")
const LevelsRiesen := preload("res://scripts/levels_riesen.gd")
const Riese := preload("res://scripts/riese.gd")
const Welten := preload("res://scripts/welten.gd")
const Bausteine := preload("res://scripts/bausteine.gd")
const Huete := preload("res://scripts/huete.gd")
const Elemente := preload("res://scripts/elemente.gd")
const Maschinen := preload("res://scripts/maschinen.gd")
const Sticker := preload("res://scripts/sticker.gd")
const Album := preload("res://scripts/album.gd")
const Eigene := preload("res://scripts/eigene.gd")
const EigeneSeite := preload("res://scripts/eigene_seite.gd")
const Editor := preload("res://scripts/editor.gd")
const Levelbild := preload("res://scripts/levelbild.gd")
const Tor := preload("res://scripts/tor.gd")
const Eltern := preload("res://scripts/eltern.gd")
const Schlaf := preload("res://scripts/schlaf.gd")
const MACHINE_KEYS := ["belts", "seesaws", "cannons", "lifts"]

const LEVELS_PER_WORLD := Welten.PER_WORLD
const WORLDS := Welten.LOOKS
const TEX_STONE := preload("res://assets/textures/stein_block.png")
const TEX_FRAME := preload("res://assets/textures/stein_rahmen.png")
const SND_DIG := preload("res://assets/sounds/dig.wav")
const SND_PLOP := preload("res://assets/sounds/plop.wav")
const SND_CHOMP := preload("res://assets/sounds/chomp.wav")
const SND_YAY := preload("res://assets/sounds/yay.wav")
const SND_TAP := preload("res://assets/sounds/tap.wav")
const SND_ZAP := preload("res://assets/sounds/zap.wav")
const SND_BOOM := preload("res://assets/sounds/boom.wav")
const SND_WHOOSH := preload("res://assets/sounds/whoosh.wav")
const SND_BOING := preload("res://assets/sounds/boing.wav")
const SND_BUBBLE := preload("res://assets/sounds/bubble.wav")
const SND_LOSE := preload("res://assets/sounds/lose.wav")
const SND_PUFF := preload("res://assets/sounds/puff.wav")
const SND_KANONE := preload("res://assets/sounds/kanone.wav")
const SND_DING := preload("res://assets/sounds/ding.wav")
const SND_KLONK := preload("res://assets/sounds/klonk.wav")
const SND_RIESE := preload("res://assets/sounds/riese.wav")
const SND_FANFARE := preload("res://assets/sounds/fanfare.wav")
const LULLABY := preload("res://assets/music/schlaf.ogg")
const GIANT_SONG := preload("res://assets/music/riese.ogg")
const MUSIC_DB := -12.0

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
var test_loss := "" # nur fuer den Loesbarkeits-Roboter: warum verloren
var test_resets := 0 # nur fuer die Fehlersuche: aus dem Feld gefallene Kugeln
var _load_id := 0

var _dragging := false
var _last_pos := Vector2.ZERO
var _stones: Array = []
var _lasers: Array = []
var ALL_LEVELS: Array = Levels.ALL + LevelsHard.ALL + LevelsNeu.ALL + Levels500.ALL + Levels600.ALL + LevelsRiesen.ALL
var _bees: Array = []
var _spikes: Array = []
var _thorns: Array = []
var _bombs: Array = []
var _bricks: Array = []
var _bubbles: Array = []
var _boulders: Array = []
var _floor_holes: Array = [] # [x, Breite]
var _ice: Array = [] # Eisflaechen (Polygone), fuer den Roboter
var _switches: Array = []
const KILL := 0.55 # Anteil des Bombenradius, in dem Kugeln kaputtgehen
const PORTAL_COLORS := [Color(0.65, 0.35, 1.0), Color(0.2, 0.75, 1.0), Color(1.0, 0.55, 0.15)]
var _crumbs: CPUParticles2D
var _crumb_timer := 0.0
var _dig_sound_cd := 0.0
var _klonk_cd := 0.0
var _test_mood := "" # nur fuer Bildschirmfotos
var _buzz_cd := 0.0
var _plop_cd := 0.0
var _players: Array = []
var _music: AudioStreamPlayer
var _song: AudioStreamOggVorbis # was gerade laufen soll
var _world: Dictionary = WORLDS[0] # Aussehen und Lied des Levels
var opt_music := true
var opt_sfx := true
var opt_vibe := true
var hat := "" # gewaehltes Zubehoer der gruenen Kugel
var _unlock_label: Label
var _seen := {} # Elemente, zu denen die Hilfe schon gezeigt wurde
var _help_button: Button
var _help_queue: Array = []
const Hilfe := preload("res://scripts/hilfe.gd")

var _ui: CanvasLayer
var _level_label: Label
var _hint_label: Label
var _win_box: Control
var _win_title: Label
var _lose_label: Label
var _hint_time := 0.0
var _menu: Control # Weltenuebersicht und Levelgitter
var _done := {} # geschaffte Level (Index -> true)
var _stickers_seen := 0 # so viele Sticker hat man im Album schon angeschaut
var _reveal # neuer Sticker im Gewinn-Bild (Album.Reveal)
var _reveal_label: Label
const SAVE_PATH := "user://fortschritt.cfg"

# Eigene Levels und Eltern-Bereich
var own := Eigene.new()
var _custom_entry := {} # Eintrag des eigenen Levels, das gerade laeuft
var _custom_from := "" # gestartet aus: "kind" (Bilderliste), "eltern" oder "editor"
var _parents_until := 0.0 # bis dann ist der Eltern-Bereich offen (Uhrzeit)
const PARENTS_OPEN := 600.0 # Sekunden
var update_nr := 0 # neuere Version, falls es eine gibt
var update_url := ""
const UPDATE_BUTTON := 25.0 # so lange steht der Knopf dafuer im Spiel (Sekunden)

# Spielzeit pro Tag
const OVERTIME := 120.0 # so lange darf das laufende Level noch dauern (Sekunden)
const MOON := 180.0 # so lange vor Schluss geht der Mond auf
var limit_min := 0 # Minuten, 0 = ohne Grenze
var played := 0.0 # heute gespielt (Sekunden)
var allowed := 0.0 # von den Eltern heute verlaengert bis zu dieser Spielzeit
var _play_day := ""
var _second := 0.0
var _unsaved := 0.0
var _sleep: Control # die Kugel schlaeft, die Spielzeit ist um
var _moon: Control
var _music_tween: Tween


func _ready() -> void:
	RenderingServer.set_default_clear_color(Color(0.62, 0.85, 0.98))
	for i in range(6):
		var p := AudioStreamPlayer.new()
		add_child(p)
		_players.append(p)
	_music = AudioStreamPlayer.new()
	_music.volume_db = MUSIC_DB
	add_child(_music)
	_build_ui()
	var start := _load_progress()
	own.load_all()
	_check_day()
	if OS.get_cmdline_user_args().size() > 0:
		start = 0
	_load_level(start)
	_maybe_screenshot()
	if OS.get_cmdline_user_args().is_empty():
		_check_update()


## Neue Version? Die CI schreibt die Build-Nummer in version.txt. Beim Start
## fragt das Spiel GitHub nach der neuesten Test-Version und zeigt einen
## Knopf, der die passende APK (64 oder 32 Bit) im Browser laedt.
const RELEASES_URL := "https://api.github.com/repos/goodcode4you/ballsino/releases?per_page=10"

func _own_build() -> int:
	if not FileAccess.file_exists("res://version.txt"):
		return 0 # beim Entwickeln: keine Pruefung
	return FileAccess.get_file_as_string("res://version.txt").strip_edges().to_int()


func _check_update() -> void:
	var here := _own_build()
	if here <= 0:
		return
	var http := HTTPRequest.new()
	http.timeout = 8.0
	add_child(http)
	if http.request(RELEASES_URL, ["Accept: application/vnd.github+json"]) != OK:
		http.queue_free()
		return
	var res: Array = await http.request_completed
	http.queue_free()
	if res[0] != HTTPRequest.RESULT_SUCCESS or res[1] != 200:
		return
	var list = JSON.parse_string((res[3] as PackedByteArray).get_string_from_utf8())
	if not (list is Array):
		return
	var want := "Ballsino.apk" if OS.has_feature("arm64") or not OS.has_feature("arm32") else "Ballsino-32bit.apk"
	# Die Reihenfolge der Liste ist nicht verlaesslich: hoechste Nummer suchen
	var best := here
	var best_url := ""
	for rel in list:
		var tag := str(rel.get("tag_name", ""))
		if not tag.begins_with("test-"):
			continue
		var nr := tag.trim_prefix("test-").to_int()
		if nr <= best:
			continue
		for asset in rel.get("assets", []):
			if str(asset.get("name", "")) == want:
				best = nr
				best_url = str(asset.get("browser_download_url", ""))
	if best > here:
		_show_update(best, best_url)


## Knopf fuer die neue Version. Er verlaesst das Spiel, darum fragt er zuerst die
## Rechenaufgabe. Damit er beim Spielen nicht stoert, verschwindet er nach einer
## Weile; im Eltern-Bereich bleibt die neue Version zu finden.
func _show_update(nr: int, url: String) -> void:
	if url == "":
		return
	update_nr = nr
	update_url = url
	var b := _make_button("Neue Version %d laden" % nr, Vector2(110, 140), Vector2(500, 90))
	b.add_theme_font_size_override("font_size", 34)
	b.pressed.connect(_ask_parents.bind(func() -> void:
		OS.shell_open(update_url)
		_parents_until = 0.0
		_close_menu(), _close_menu))
	_ui.add_child(b)
	_ui.move_child(b, _win_box.get_index()) # unter die Menues
	var tw := b.create_tween()
	tw.tween_property(b, "modulate:a", 0.0, 1.0).set_delay(UPDATE_BUTTON)
	tw.tween_callback(b.queue_free)


## Nur fuer die automatische Pruefung: `-- --screenshot=pfad.png [--level=N]`
## wischt einen Weg frei, wartet kurz und speichert ein Bildschirmfoto.
func _maybe_screenshot() -> void:
	var path := ""
	var steps := "" # zum Testen: "dig:x1,y1,x2,y2;tilt:0.5;wait:1.5;shot:name;..."
	for arg in OS.get_cmdline_user_args():
		if arg.begins_with("--screenshot="):
			path = arg.trim_prefix("--screenshot=")
		elif arg.begins_with("--level="):
			_load_level(int(arg.trim_prefix("--level=")))
		elif arg.begins_with("--steps="):
			steps = arg.trim_prefix("--steps=")
	for arg in OS.get_cmdline_user_args():
		if arg.begins_with("--solve="):
			var sp := arg.trim_prefix("--solve=").split(":")
			var bot = load("res://scripts/loeser.gd").new(self)
			await bot.run(int(sp[0]), int(sp[1]) if sp.size() > 1 else 0, int(sp[2]) if sp.size() > 2 else ALL_LEVELS.size(), float(sp[3]) if sp.size() > 3 else 30.0)
			get_tree().quit()
			return
		if arg.begins_with("--idle="):
			var ip := arg.trim_prefix("--idle=").split(":")
			await _test_idle(float(ip[0]), int(ip[1]) if ip.size() > 1 else 0, int(ip[2]) if ip.size() > 2 else ALL_LEVELS.size())
			get_tree().quit()
			return
		if arg.begins_with("--bilder="): # Ordner:erstes Level:Schritt, z.B. shots:0:4 fuer jedes vierte
			var bp := arg.trim_prefix("--bilder=").rsplit(":", true, 2)
			for i in range(int(bp[1]), ALL_LEVELS.size(), int(bp[2])):
				printerr("LEVEL ", i) # damit Fehlermeldungen einem Level zuzuordnen sind
				_load_level(i)
				await get_tree().create_timer(0.5).timeout
				await _level_shot("%s/level%d.png" % [bp[0], i])
			get_tree().quit()
			return
	if path == "":
		return
	await get_tree().create_timer(0.5).timeout
	if steps != "":
		for st in steps.split(";"):
			var kv := st.split(":")
			var v: String = kv[1] if kv.size() > 1 else ""
			match kv[0]:
				"dig":
					var n := v.split_floats(",")
					_dig(Vector2(n[0], n[1]), Vector2(n[2], n[3]))
				"tilt":
					_test_tilt = float(v)
				"gesicht": # alle Kugeln zeigen diese Stimmung (fuer Bildschirmfotos)
					_test_mood = v
				"swipe": # echter Fingerwisch, z.B. fuer die Weltenuebersicht
					var w4 := v.split_floats(",")
					await _test_swipe(Vector2(w4[0], w4[1]), Vector2(w4[2], w4[3]))
				"menu":
					_open_worlds()
				"eltern": # Rechenaufgabe, mit "eltern:auf" gleich die Seite
					if v == "auf":
						_parents_until = Time.get_unix_time_from_system() + PARENTS_OPEN
					_open_parents()
				"rechne": # richtige Loesung eintippen
					for ch in str(_menu._want):
						await _menu._key(ch)
				"taste":
					_menu._key(v)
				"eigene": # Bilderliste fuer Kinder, mit "eigene:eltern" die Verwaltung
					_open_own(v == "eltern")
				"code": # Text in die Zwischenablage legen und einfuegen
					DisplayServer.clipboard_set(v)
					_menu.paste()
				"spielzeit": # Minuten pro Tag, schon gespielte Sekunden
					var sz := v.split_floats(",")
					limit_min = int(sz[0])
					played = sz[1]
				"zurueck": # Zurueck-Taste von Android
					_on_back_button()
				"kugel":
					_open_wardrobe()
				"level": # anderes Level laden (ab 0)
					_load_level(int(v))
				"welt": # dasselbe Level im Aussehen der Welt Nummer v (ab 0)
					_build_level(ALL_LEVELS[level_index], Welten.of_world(int(v)))
				"tipp":
					_show_tip()
				"tag":
					_start_daily()
				"bauen":
					_open_editor(own.add(Eigene.empty_level()) if own.list.is_empty() else own.list[0])
				"album":
					_open_album()
				"albumseite": # im Album blaettern
					if _menu and _menu.has_method("_go"):
						_menu._go(int(v))
				"gewinnen": # Gewinn-Bild zeigen wie nach einem geschafften Level
					level_done = true
					_show_win()
				"tippen": # Tippen im Editor: tippen:x,y (Bildschirm)
					var tp := v.split_floats(",")
					if _menu and _menu.has_method("_tap"):
						_menu._tap(_menu._to_field(Vector2(tp[0], tp[1])))
						_menu.queue_redraw()
				"werkzeug":
					if _menu and _menu.has_method("_pick_tool"):
						_menu._pick_tool(v)
				"spielen":
					if _menu and _menu.has_method("_play"):
						_menu._play()
				"hilfe": # wie der ?-Knopf
					_on_help_pressed()
				"ok": # Hilfe wegklicken
					for c in _ui.get_children():
						if c is Hilfe:
							c.closed.emit()
							c.queue_free()
				"geschafft": # so viele Level als geschafft markieren
					for j in int(v):
						_done[j] = true
				"hut":
					hat = v
					_load_level(level_index)
				"world":
					_done[3] = true
					_done[5] = true
					_open_world(int(v))
				"wait":
					await get_tree().create_timer(float(v)).timeout
				"shot":
					get_viewport().get_texture().get_image().save_png(path.get_basename() + "_" + v + ".png")
				"log":
					if _menu:
						for ch in _menu.get_children():
							if ch is ScrollContainer:
								print("TEST scroll ", ch.scroll_vertical)
							elif ch is Label:
								print("TEST seite ", ch.text)
					else:
						print("TEST level ", level_index + 1)
					for bd in _boulders:
						print("TEST boulder ", bd.global_position, " sleeping=", bd.sleeping, " freeze=", bd.freeze)
					print("TEST hero ", hero.global_position, " tilt=", _tilt, " grav=", PhysicsServer2D.area_get_param(get_world_2d().space, PhysicsServer2D.AREA_PARAM_GRAVITY_VECTOR))
		get_tree().quit()
		return
	await _level_shot(path)
	get_tree().quit()


## Bild vom geladenen Level: eine Bahn freigraben, kurz laufen lassen, speichern.
func _level_shot(path: String) -> void:
	var k = kullis[0]
	_dig(k.position + Vector2(0, 30), k.position + Vector2(40, 260))
	_dig(k.position + Vector2(40, 260), k.position + Vector2(120, 420))
	await get_tree().create_timer(1.2).timeout
	get_viewport().get_texture().get_image().save_png(path)


## Laesst jedes Level unberuehrt laufen: verlorene Level sind kaputt gebaut.
## Schnell mit: --headless --fixed-fps 60 -- --idle=20[:von:bis]
func _test_idle(seconds: float, from := 0, to := -1) -> void:
	var bad := 0
	if to < 0:
		to = ALL_LEVELS.size()
	for i in range(from, mini(to, ALL_LEVELS.size())):
		_load_level(i)
		var ticks := int(seconds * Engine.physics_ticks_per_second)
		for t in ticks:
			await get_tree().physics_frame
			if level_done:
				bad += 1
				print("IDLE verloren: Level ", i + 1, " nach ", snappedf(t / float(Engine.physics_ticks_per_second), 0.1), " s, Held ", "tot" if hero.eaten else "lebt")
				break
	print("IDLE fertig, verloren: ", bad)


func _test_swipe(a: Vector2, b: Vector2) -> void:
	var t := InputEventScreenTouch.new()
	t.position = a
	t.pressed = true
	Input.parse_input_event(t)
	await get_tree().process_frame
	if a != b:
		for i in 12:
			var d := InputEventScreenDrag.new()
			d.position = a.lerp(b, (i + 1) / 12.0)
			d.relative = (b - a) / 12.0
			Input.parse_input_event(d)
			await get_tree().process_frame
	var u := InputEventScreenTouch.new()
	u.position = b
	u.pressed = false
	Input.parse_input_event(u)
	await get_tree().process_frame


# ---------------------------------------------------------------- Ton und Vibration

func _play(stream: AudioStream, volume_db := 0.0, pitch := 1.0) -> void:
	if not opt_sfx:
		return
	for p in _players:
		if not p.playing:
			p.stream = stream
			p.volume_db = volume_db
			p.pitch_scale = pitch
			p.play()
			return


func _buzz(ms: int) -> void:
	if opt_vibe and OS.has_feature("mobile"):
		Input.vibrate_handheld(ms)


## Mehrere kurze Vibrationen hintereinander: [an, Pause, an, Pause, ...] in ms.
func _buzz_pattern(parts: Array) -> void:
	var at := 0.0
	for i in parts.size():
		if i % 2 == 0:
			if at <= 0.0:
				_buzz(parts[i])
			else:
				get_tree().create_timer(at).timeout.connect(_buzz.bind(parts[i]))
		at += parts[i] / 1000.0


func _exit_tree() -> void:
	# Musik sauber anhalten, sonst meldet Godot beim Beenden belegte Ressourcen
	if _music:
		_music.stop()
		_music.stream = null


## Hintergrundmusik der Welt (jede Welt hat ihr eigenes Lied). Schlaeft die
## Kugel, spielt stattdessen das Schlaflied.
func _update_music() -> void:
	var want: AudioStreamOggVorbis = _world["song"]
	if _sleep:
		want = LULLABY
	elif _special == "" and _is_giant(level_index):
		want = GIANT_SONG
	# Ohne Bildschirm (automatische Pruefung) keine Musik: dort hoert sie niemand
	if not opt_music or OS.get_cmdline_user_args().size() > 0 or DisplayServer.get_name() == "headless":
		if _music_tween:
			_music_tween.kill()
		_music.stop()
		_song = null
		return
	if want == _song and (_music.playing or _sleep):
		return
	_song = want
	if _music_tween:
		_music_tween.kill()
	if _sleep:
		# leise ausblenden, zweimal das Schlaflied, dann Stille
		_music_tween = create_tween()
		_music_tween.tween_property(_music, "volume_db", -45.0, 1.2)
		_music_tween.tween_callback(_start_song.bind(LULLABY, MUSIC_DB - 6.0))
		_music_tween.tween_interval(LULLABY.get_length() * 2.0 - 4.0)
		_music_tween.tween_property(_music, "volume_db", -60.0, 4.0)
		_music_tween.tween_callback(_music.stop)
		return
	_start_song(want, MUSIC_DB)


func _start_song(song: AudioStreamOggVorbis, volume_db: float) -> void:
	song.loop = true
	_music.volume_db = volume_db
	_music.stream = song
	_music.play()


# ---------------------------------------------------------------- Level

func _load_level(index: int) -> void:
	_special = ""
	level_index = index
	_save_progress()
	_build_level(ALL_LEVELS[index], Welten.of_world(_world_of(index)))


## Die Riesen-Levels stehen am Ende der Liste (eines pro Welt), gespielt werden
## sie aber als letztes Level ihrer Welt. So behalten alle anderen Levels ihre
## Nummer, auch in gespeicherten Spielstaenden.
func _first_giant() -> int:
	return ALL_LEVELS.size() - LevelsRiesen.ALL.size()


func _is_giant(i: int) -> bool:
	return i >= _first_giant()


func _world_of(i: int) -> int:
	return i - _first_giant() if _is_giant(i) else i / LEVELS_PER_WORLD


## Nummern der normalen Levels einer Welt.
func _world_range(w: int) -> Array:
	return range(w * LEVELS_PER_WORLD, mini((w + 1) * LEVELS_PER_WORLD, _first_giant()))


## Alle Levels in der Reihenfolge, in der sie gespielt werden.
func _neighbour(i: int, step: int) -> int:
	var order: Array = []
	for w in _world_count():
		order += _world_range(w)
		order.append(_first_giant() + w)
	return order[posmod(order.find(i) + step, order.size())]


## Tageslevel ("tag") oder eigenes Level aus dem Editor ("eigen").
func _load_special(data: Dictionary, mode: String, world: Dictionary) -> void:
	_special = mode
	_custom_level = data
	_build_level(data, world)


func _reload() -> void:
	if _special != "":
		_build_level(_custom_level, _world)
	else:
		_load_level(level_index)


var _special := "" # "", "tag" oder "eigen"


func _build_level(data: Dictionary, world: Dictionary) -> void:
	if data.has("water") or data.has("clouds"): # Wasser und Wolke gibt es nicht mehr
		data = data.duplicate()
		data.erase("water")
		data.erase("clouds")
	if level_root:
		level_root.queue_free()
	_load_id += 1
	level_done = false
	kullis.clear()
	greens.clear()
	_dragging = false
	_world = world
	_update_music()

	level_root = Node2D.new()
	add_child(level_root)
	move_child(level_root, 0)

	var bg := Sprite2D.new()
	bg.texture = world["bg"]
	bg.material = Welten.sky_material(world)
	bg.centered = false
	level_root.add_child(bg)

	_stones.clear()
	for s in data["stones"]:
		_stones.append(PackedVector2Array(s))

	var holes := [[Vector2(data["hero"]["pos"]), float(data["hero"]["r"]) + 5.0]]
	for g in data["greens"] + data.get("giants", []):
		holes.append([Vector2(g["pos"]), float(g["r"]) + 5.0])
	for sp in data.get("springs", []):
		holes.append([Vector2(sp["pos"]) + Vector2.UP.rotated(deg_to_rad(sp.get("angle", 0.0))) * 20.0, 62.0])
	for be in data.get("bees", []):
		holes.append([Vector2(be["pos"]), 40.0])
	for bo in data.get("boulders", []):
		holes.append([Vector2(bo["pos"]), float(bo["r"]) + 4.0])
	for sk in data.get("spikes", []):
		holes.append([Vector2(sk["pos"]), float(sk["r"]) + 8.0])
	for po in data.get("portals", []):
		holes.append([Vector2(po["a"]), 44.0])
		holes.append([Vector2(po["b"]), 60.0])
	for bm in data.get("bombs", []):
		holes.append([Vector2(bm["pos"]), Bausteine.Bomb.RADIUS + 6.0])
	for bu in data.get("bubbles", []):
		holes.append([Vector2(bu["pos"]), Bausteine.Bubble.RADIUS + 8.0])
	for ca in data.get("carousels", []) + data.get("windmills", []):
		holes.append([Vector2(ca["pos"]), float(ca.get("r", 170.0)) + 8.0])
	for mg in data.get("magnets", []):
		holes.append([Vector2(mg["pos"]), 36.0])
	for sw in data.get("switches", []):
		holes.append([Vector2(sw["pos"]) + Vector2(0, -6), 34.0])
	# Ziegelmauern, Eis und Tueren sind wie Steine frei von Sand
	var solid: Array = _stones.duplicate()
	_ice.clear()
	for ic in data.get("ice", []):
		_ice.append(PackedVector2Array(ic))
		solid.append(PackedVector2Array(ic))
	for sw in data.get("switches", []):
		var dr: Rect2 = sw["door"]
		solid.append(PackedVector2Array([dr.position, Vector2(dr.end.x, dr.position.y), dr.end, Vector2(dr.position.x, dr.end.y)]))
	for br in data.get("bricks", []):
		var r: Rect2 = br
		solid.append(PackedVector2Array([r.position, Vector2(r.end.x, r.position.y), r.end, Vector2(r.position.x, r.end.y)]))
	for key in MACHINE_KEYS:
		for e in data.get(key, []):
			solid.append_array(Maschinen.clear_polys(key, e))
	_floor_holes.clear()
	for fh in data.get("floor_holes", []):
		_floor_holes.append([float(fh["x"]), float(fh["w"])])
	knete = KneteScript.new()
	level_root.add_child(knete)
	knete.look = world
	knete.setup(FIELD, data["dough"], solid, world["tint"], holes)

	_add_walls_and_stones()
	for ic in _ice:
		var ice := Elemente.Ice.new()
		ice.poly = ic
		level_root.add_child(ice)
	for mg in data.get("magnets", []):
		var m := Elemente.Magnet.new()
		m.position = mg["pos"]
		m.radius = mg.get("r", 260.0)
		m.strength = mg.get("strength", 1400.0)
		level_root.add_child(m)
	_switches.clear()
	var si := 0
	for sw in data.get("switches", []):
		var col: Color = Elemente.SWITCH_COLORS[si % Elemente.SWITCH_COLORS.size()]
		si += 1
		var door := Elemente.Door.new()
		door.rect = sw["door"]
		door.color = col
		level_root.add_child(door)
		var sch := Elemente.Switch.new()
		sch.position = sw["pos"]
		sch.color = col
		sch.door = door
		level_root.add_child(sch)
		_switches.append(sch)
	for sp in data.get("springs", []):
		_add_spring(Vector2(sp["pos"]), sp.get("angle", 0.0), sp.get("power", 1250.0))
	var pi := 0
	for po in data.get("portals", []):
		_add_portal(Vector2(po["a"]), Vector2(po["b"]), PORTAL_COLORS[pi % PORTAL_COLORS.size()])
		pi += 1
	_thorns.clear()
	for th in data.get("thorns", []):
		var tn := Thorns.new()
		tn.a = Vector2(th["a"])
		tn.b = Vector2(th["b"])
		level_root.add_child(tn)
		_thorns.append(tn)
	_lasers.clear()
	_bees.clear()
	_spikes.clear()
	for fa in data.get("fans", []):
		_add_fan(Vector2(fa["pos"]), fa.get("angle", 0.0), fa.get("length", 420.0), fa.get("strength", 1900.0))
	_boulders.clear()
	for bo in data.get("boulders", []):
		var bd := Boulder.new()
		bd.position = bo["pos"]
		bd.radius = bo["r"]
		level_root.add_child(bd)
		_boulders.append(bd)
	_bricks.clear()
	for br in data.get("bricks", []):
		var bw := Bausteine.BrickWall.new()
		bw.rect = br
		level_root.add_child(bw)
		_bricks.append(bw)
	_bombs.clear()
	_bubbles.clear()
	for bm in data.get("bombs", []):
		var b := Bausteine.Bomb.new()
		b.position = bm["pos"]
		b.on_boom = _explode
		b.watch = _boulders
		b.triggers = _spikes
		level_root.add_child(b)
		_bombs.append(b)
	for wm in data.get("windmills", []):
		var w := Bausteine.Windmill.new()
		w.position = wm["pos"]
		w.radius = wm.get("r", 120.0)
		w.spokes = int(wm.get("spokes", 4))
		w.rotation = deg_to_rad(wm.get("angle", 0.0))
		level_root.add_child(w)
	for ca in data.get("carousels", []):
		var c := Bausteine.Carousel.new()
		c.position = ca["pos"]
		c.radius = ca.get("r", 170.0)
		c.speed = ca.get("speed", 25.0)
		c.spokes = int(ca.get("spokes", 4))
		c.rotation = deg_to_rad(ca.get("angle", 0.0))
		level_root.add_child(c)
	_add_machines(data)
	for sk in data.get("spikes", []):
		var sp := SpikeBall.new()
		sp.position = sk["pos"]
		sp.radius = sk["r"]
		level_root.add_child(sp)
		_spikes.append(sp)

	_crumbs = _make_crumbs(world["crumbs"])
	level_root.add_child(_crumbs)

	for g in data["greens"]:
		var k = KulliScript.new()
		k.position = g["pos"]
		k.radius = g["r"]
		k.skin = "red"
		level_root.add_child(k)
		k.bumped.connect(_on_bumped)
		greens.append(k)
	_smalls = greens.size()
	_bomb_hits = 0
	var final_r: float = data["hero"]["r"] # so gross ist die gruene Kugel, wenn alle Kleinen weg sind
	for g in data["greens"]:
		final_r = sqrt(final_r * final_r + GROWTH * g["r"] * g["r"])
	for g in data.get("giants", []):
		var k = Riese.new()
		k.position = g["pos"]
		k.full = g["r"]
		k.small = floorf(final_r * 0.8)
		level_root.add_child(k)
		k.bumped.connect(_on_bumped)
		greens.append(k)

	hero = KulliScript.new()
	hero.position = data["hero"]["pos"]
	hero.radius = data["hero"]["r"]
	hero.skin = "green"
	hero.is_hero = true
	hero.hat = hat if _hat_open(hat) else ""
	level_root.add_child(hero)
	hero.bumped.connect(_on_bumped)
	hero.touched.connect(_on_touched)
	kullis.append(hero)
	kullis.append_array(greens)
	for bu in data.get("bubbles", []):
		var bb := Bausteine.Bubble.new()
		bb.position = bu["pos"]
		bb.kullis = kullis
		level_root.add_child(bb)
		_bubbles.append(bb)
	for la in data.get("lasers", []):
		var l := LaserBeam.new()
		l.a = Vector2(la["a"])
		l.b = Vector2(la["b"])
		l.end = l.b
		l.on_time = la.get("on", 0.0)
		l.off_time = la.get("off", 0.0)
		l.t = la.get("phase", 0.0)
		l.move = la.get("move", Vector2.ZERO)
		l.period = la.get("period", 4.0)
		l.base_a = l.a
		l.base_b = l.b
		level_root.add_child(l)
		_lasers.append(l)
	for be in data.get("bees", []):
		var bee := Bee.new()
		bee.position = Vector2(be["pos"])
		bee.speed = be.get("speed", 85.0)
		bee.main = self
		level_root.add_child(bee)
		_bees.append(bee)
	_update_danger()

	_level_label.text = "%d / %d" % [level_index + 1, _first_giant()]
	_hint_label.text = data.get("hint", "")
	if _special == "tag":
		_level_label.text = "Tageslevel"
	elif _special == "eigen":
		_level_label.text = "Eigenes"
	elif _is_giant(level_index):
		_level_label.text = "Riese %d" % (_world_of(level_index) + 1)
	elif level_index % LEVELS_PER_WORLD == 0:
		_hint_label.text = "Welt %d: %s\n%s" % [level_index / LEVELS_PER_WORLD + 1, world["name"], data["hint"]]
	# Lange Hinweise kleiner schreiben und umbrechen, sonst fehlen die Raender
	var longest := 0
	for line in _hint_label.text.split("\n"):
		longest = maxi(longest, line.length())
	_hint_label.add_theme_font_size_override("font_size", 52 if longest <= 25 else 38)
	_hint_label.visible = true
	_hint_time = 0.0
	_win_box.visible = false
	_lose_label.visible = false
	# Erklaerungen nur auf Wunsch (kleine Kinder koennen nicht lesen):
	# der ?-Knopf erscheint, wenn es im Level etwas zu erklaeren gibt
	_help_button.visible = _help_keys(data).size() > 0
	_bedtime_check()


func _help_keys(data: Dictionary) -> Array:
	var keys: Array = []
	for key in Hilfe.TEXTS.keys():
		if data.has(key) and not data[key].is_empty():
			keys.append(key)
	return keys


## Foerderbaender, Wippen, Kanonen und Aufzuege (siehe maschinen.gd). Sie
## bekommen die Liste der Kugeln, die erst danach gefuellt wird.
func _add_machines(data: Dictionary) -> void:
	for be in data.get("belts", []):
		var b := Maschinen.Belt.new()
		b.a = Vector2(be["a"])
		b.b = Vector2(be["b"])
		b.speed = float(be.get("speed", 160.0))
		b.kullis = kullis
		level_root.add_child(b)
	for ss in data.get("seesaws", []):
		var st := Maschinen.Stand.new()
		st.pivot = Vector2(ss["pos"])
		st.height = float(ss.get("h", 60.0))
		level_root.add_child(st)
		var w := Maschinen.Seesaw.new()
		w.position = Vector2(ss["pos"])
		w.length = float(ss.get("len", 300.0))
		w.max_deg = float(ss.get("max", 20.0))
		w.start_deg = float(ss.get("angle", 20.0))
		w.on_klonk = _on_klonk
		level_root.add_child(w)
	for ca in data.get("cannons", []):
		var c := Maschinen.Cannon.new()
		c.position = Vector2(ca["pos"])
		c.angle = float(ca.get("angle", 40.0))
		c.power = float(ca.get("power", 900.0))
		c.kullis = kullis
		c.on_load = _on_cannon_load
		c.on_fire = _on_cannon_fire
		level_root.add_child(c)
	for li in data.get("lifts", []):
		var l := Maschinen.Lift.new()
		l.x = float(li["x"])
		l.top = float(li["top"])
		l.bottom = float(li["bottom"])
		l.w = float(li.get("w", 150.0))
		l.dir = int(li.get("dir", 1))
		l.phase = float(li.get("phase", 0.0))
		l.kullis = kullis
		l.on_ding = _on_lift_ding
		l.setup()
		var sh := Maschinen.Shaft.new()
		sh.lift = l
		level_root.add_child(sh)
		level_root.add_child(l)


func _on_klonk(strength: float) -> void:
	if _klonk_cd <= 0.0:
		_play(SND_KLONK, clampf(-16.0 + strength * 3.0, -16.0, -3.0), randf_range(0.9, 1.1))
		_klonk_cd = 0.15


func _on_cannon_load(_k) -> void:
	_play(SND_PUFF, -3.0, 0.8)


func _on_cannon_fire(k) -> void:
	_play(SND_KANONE, -1.0, randf_range(0.95, 1.05))
	if k == hero:
		_buzz(60)


func _on_lift_ding() -> void:
	_play(SND_DING, -8.0)


## Gesichter: Wohin schauen die Kugeln, wer hat Angst?
## Die gruene Kugel schaut zum naechsten Happen und fuerchtet sich vor
## groesseren Roten, Stachelkugeln und Bienen in der Naehe. Kleinere Rote
## schauen zur gruenen Kugel und bekommen Angst, wenn sie naeher kommt.
func _update_faces() -> void:
	if hero.face == null:
		return
	var hp: Vector2 = hero.global_position
	var hr: float = hero.radius
	var food_dist := INF
	var food_dir := Vector2.ZERO
	var fear_dist := INF
	var fear_dir := Vector2.ZERO
	for g in greens:
		if not is_instance_valid(g) or g.eaten:
			continue
		var d: Vector2 = g.global_position - hp
		var gap: float = d.length() - hr - g.radius
		if g.danger:
			if gap < fear_dist:
				fear_dist = gap
				fear_dir = d
		elif gap < food_dist:
			food_dist = gap
			food_dir = d
		if g.is_giant and g.asleep and gap < 110.0:
			g.wake()
		if g.face:
			g.face.look = (-d).normalized() * 0.8
			g.face.scared = not g.danger and gap < 150.0 and not level_done
	for sp in _spikes:
		if is_instance_valid(sp):
			var d: Vector2 = sp.global_position - hp
			var gap: float = d.length() - hr - sp.radius
			if gap < fear_dist:
				fear_dist = gap
				fear_dir = d
	for bee in _bees:
		if is_instance_valid(bee):
			var d: Vector2 = bee.global_position - hp
			var gap: float = d.length() - hr - Bee.RADIUS - 60.0
			if gap < fear_dist:
				fear_dist = gap
				fear_dir = d
	var afraid := fear_dist < 70.0 and not level_done
	hero.face.scared = afraid
	if afraid:
		hero.face.look = fear_dir.normalized()
	elif food_dir != Vector2.ZERO:
		hero.face.look = food_dir.normalized() * clampf(1.2 - food_dist / 900.0, 0.4, 1.0)
	else:
		hero.face.look = Vector2.ZERO
	if _test_mood != "":
		for k in kullis:
			if is_instance_valid(k) and k.face:
				k.face.scared = _test_mood == "angst"
				k.face.angry = _test_mood == "boese"
				if not _test_mood in ["angst", "boese", "blinzeln"]:
					k.face.emote(_test_mood, 1.0)
				if _test_mood == "blinzeln":
					k.face._blink = 0.1


## Alle Elemente dieses Levels der Reihe nach erklaeren (?-Knopf).
func _queue_help(data: Dictionary) -> void:
	_help_queue = _help_keys(data)
	if not _help_queue.is_empty():
		_show_next_help.call_deferred(_load_id)


var _force_help := false # nur fuer Bildschirmfotos
var _custom_level := {} # Tageslevel oder eigenes Level aus dem Editor
var _days := {} # geschaffte Tageslevel ("2026-12-24" -> true)
const Tageslevel := preload("res://scripts/tageslevel.gd")


func _on_help_pressed() -> void:
	_play(SND_TAP)
	_queue_help(_custom_level if _special != "" else ALL_LEVELS[level_index])


func _show_next_help(id: int) -> void:
	if id != _load_id or _help_queue.is_empty():
		get_tree().paused = false
		return
	var key: String = _help_queue.pop_front()
	var data: Dictionary = _custom_level if _special != "" else ALL_LEVELS[level_index]
	_seen[key] = true
	_save_progress()
	var h := Hilfe.new()
	h.text = Hilfe.TEXTS[key]
	h.center = Hilfe.where(key, data)
	h.radius = Hilfe.spot_radius(key, data)
	_ui.add_child(h)
	get_tree().paused = true
	h.closed.connect(func() -> void:
		_play(SND_TAP)
		_show_next_help(id))


# ---------------------------------------------------------------- Tipp

## Zeigt mit einer gepunkteten Spur, wo man als Naechstes graben koennte:
## zur kleinsten roten Kugel, die man fressen kann (oder zu einem Schalter).
func _show_tip() -> void:
	if level_done or hero == null or not is_instance_valid(hero) or hero.eaten:
		return
	_play(SND_TAP)
	for c in level_root.get_children():
		if c is TipPath:
			c.queue_free()
	var bot = load("res://scripts/loeser.gd").new(self)
	bot.rng.seed = 1
	bot._margin = 40.0
	bot._ahead = 999
	bot._prepare_grid()
	var target = bot._pick_target(hero, 0.0)
	var strokes: Array = []
	if target != null and target.radius < hero.size():
		strokes = bot._plan_astar(hero, target, 0.0, true)
	if strokes.is_empty():
		for sch in _switches:
			if not sch.pressed:
				var fake := Node2D.new()
				fake.global_position = sch.global_position + Vector2(0, -30)
				strokes = bot._plan_astar(hero, fake, 0.0, true)
				fake.free()
				if not strokes.is_empty():
					break
	var tp := TipPath.new()
	if strokes.is_empty() and target != null:
		tp.points = PackedVector2Array([hero.global_position, target.global_position])
	else:
		var pts := PackedVector2Array()
		for st in strokes:
			if pts.is_empty():
				pts.append(st[0])
			pts.append(st[1])
		tp.points = pts
	if tp.points.size() >= 2:
		level_root.add_child(tp)


class TipPath extends Node2D:
	var points := PackedVector2Array()
	var _t := 0.0

	func _ready() -> void:
		z_index = 5

	func _process(delta: float) -> void:
		_t += delta
		if _t > 5.0:
			queue_free()
		queue_redraw()

	func _draw() -> void:
		var a := clampf(5.0 - _t, 0.0, 1.0) * clampf(_t * 3.0, 0.0, 1.0)
		var total := 0.0
		for i in points.size() - 1:
			total += points[i].distance_to(points[i + 1])
		# Punkte alle 26 px, die langsam vorwaerts wandern
		var step := 26.0
		var off := fmod(_t * 60.0, step)
		var dist := off
		var seg := 0
		var seg_start := 0.0
		while dist < total and seg < points.size() - 1:
			var len := points[seg].distance_to(points[seg + 1])
			if dist > seg_start + len:
				seg_start += len
				seg += 1
				continue
			var p := points[seg].lerp(points[seg + 1], (dist - seg_start) / maxf(len, 0.01))
			draw_circle(p, 9.0, Color(1, 1, 1, a * 0.9))
			draw_circle(p, 6.0, Color(1.0, 0.75, 0.15, a))
			dist += step
		# Ziel: pulsierender Ring
		var e := points[points.size() - 1]
		draw_arc(e, 30.0 + 6.0 * sin(_t * 6.0), 0.0, TAU, 32, Color(1.0, 0.75, 0.15, a), 5.0, true)


func _add_walls_and_stones() -> void:
	var walls := StaticBody2D.new()
	var pm := PhysicsMaterial.new()
	pm.friction = 0.6
	walls.physics_material_override = pm
	level_root.add_child(walls)
	# unsichtbare Grenzen: links, rechts, Boden, Decke
	_add_rect_shape(walls, Rect2(-100, -200, 100 + WALL, FIELD.y + 400))
	_add_rect_shape(walls, Rect2(FIELD.x - WALL, -200, 100 + WALL, FIELD.y + 400))
	# Boden, mit Loechern, wo das Level welche hat
	for fh in _floor_parts():
		_add_rect_shape(walls, Rect2(fh[0], FLOOR_Y, fh[1] - fh[0], 200))
	_add_rect_shape(walls, Rect2(-100, -300, FIELD.x + 200, 300))

	# sichtbarer Rahmen und Steine mit Steintextur
	var frame := [
		PackedVector2Array([Vector2(0, 120), Vector2(WALL, 120), Vector2(WALL, FIELD.y), Vector2(0, FIELD.y)]),
		PackedVector2Array([Vector2(FIELD.x - WALL, 120), Vector2(FIELD.x, 120), Vector2(FIELD.x, FIELD.y), Vector2(FIELD.x - WALL, FIELD.y)]),
	]
	for fp in _floor_parts():
		var a := maxf(fp[0], 0.0)
		var b := minf(fp[1], FIELD.x)
		frame.append(PackedVector2Array([Vector2(a, FLOOR_Y), Vector2(b, FLOOR_Y), Vector2(b, FIELD.y), Vector2(a, FIELD.y)]))
	for fh in _floor_holes:
		var pit := Polygon2D.new()
		pit.polygon = PackedVector2Array([Vector2(fh[0] - fh[1] * 0.5, FLOOR_Y), Vector2(fh[0] + fh[1] * 0.5, FLOOR_Y), Vector2(fh[0] + fh[1] * 0.5, FIELD.y), Vector2(fh[0] - fh[1] * 0.5, FIELD.y)])
		pit.color = Color(0.08, 0.05, 0.12)
		level_root.add_child(pit)
	for poly in frame:
		_add_stone_visual(poly, false, TEX_FRAME if poly[1].x - poly[0].x <= WALL else TEX_STONE)
	# Steine: eigener Koerper auf Ebene 1 + 3 (Ebene 3 blockiert Laser)
	var rocks := StaticBody2D.new()
	rocks.collision_layer = 1 | 4
	rocks.physics_material_override = pm
	level_root.add_child(rocks)
	for poly in _stones:
		var cp := CollisionPolygon2D.new()
		cp.polygon = poly
		rocks.add_child(cp)
		_add_stone_visual(poly, true, TEX_STONE)


## Legt eine Reihe Steinbloecke entlang der laengsten Kante, auch bei schraegen Steinen.
## Die Hoehe der Textur entspricht genau der Dicke des Steins.
func _stone_uv(poly: PackedVector2Array, tex: Texture2D) -> PackedVector2Array:
	var axis := Vector2.RIGHT
	var longest := 0.0
	for i in poly.size():
		var edge := poly[(i + 1) % poly.size()] - poly[i]
		if edge.length() > longest:
			longest = edge.length()
			axis = edge.normalized()
	# Oberseite der Textur zeigt immer nach oben
	if axis.x < -0.001 or (absf(axis.x) <= 0.001 and axis.y > 0.0):
		axis = -axis
	var down := Vector2(-axis.y, axis.x)
	var lo := Vector2(INF, INF)
	var hi := -INF
	for v in poly:
		lo = Vector2(minf(lo.x, v.dot(axis)), minf(lo.y, v.dot(down)))
		hi = maxf(hi, v.dot(down))
	var px := tex.get_height() / maxf(hi - lo.y, 1.0)
	var uv := PackedVector2Array()
	for v in poly:
		uv.append((Vector2(v.dot(axis), v.dot(down)) - lo) * px)
	return uv


func _add_stone_visual(poly: PackedVector2Array, with_shadow: bool, tex: Texture2D, into: Node2D = level_root) -> void:
	if with_shadow:
		var sh := Polygon2D.new()
		sh.polygon = poly
		sh.color = Color(0.1, 0.05, 0.2, 0.22)
		sh.position = Vector2(0, 7)
		into.add_child(sh)
	var p := Polygon2D.new()
	p.polygon = poly
	p.uv = _stone_uv(poly, tex)
	p.texture = tex
	p.texture_repeat = CanvasItem.TEXTURE_REPEAT_ENABLED
	into.add_child(p)
	var line := Line2D.new()
	var pts := poly.duplicate()
	pts.append(poly[0])
	line.points = pts
	line.width = 4.0
	line.default_color = Color(0.24, 0.2, 0.31)
	line.joint_mode = Line2D.LINE_JOINT_ROUND
	line.begin_cap_mode = Line2D.LINE_CAP_ROUND
	line.end_cap_mode = Line2D.LINE_CAP_ROUND
	into.add_child(line)


## Bodenstuecke zwischen den Loechern: Liste von [von x, bis x].
func _floor_parts() -> Array:
	var parts := []
	var x := -100.0
	var holes := _floor_holes.duplicate()
	holes.sort_custom(func(p, q): return p[0] < q[0])
	for fh in holes:
		parts.append([x, fh[0] - fh[1] * 0.5])
		x = fh[0] + fh[1] * 0.5
	parts.append([x, FIELD.x + 100.0])
	return parts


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
	_count_time(delta)
	_dig_sound_cd -= delta
	_klonk_cd -= delta
	_buzz_cd -= delta
	_plop_cd -= delta
	_crumb_timer -= delta
	if _crumbs and _crumb_timer <= 0.0:
		_crumbs.emitting = false
	# Sicherheitsnetz: faellt ein Kulli aus dem Feld, huepft er zurueck zum Start.
	for k in kullis:
		if is_instance_valid(k) and not k.eaten:
			if k.global_position.y > FIELD.y + 60 or k.global_position.x < -60 or k.global_position.x > FIELD.x + 60:
				if not k._reset_requested:
					test_resets += 1
					if OS.get_cmdline_user_args().size() > 0:
						print("TEST Kugel aus dem Feld: Level ", level_index + 1, " ", "gruen" if k == hero else "rot", " bei ", k.global_position.round(), " Tempo ", k.linear_velocity.round())
				k.reset_to_start()
	if hero and is_instance_valid(hero) and not hero.eaten:
		_update_danger()
		knete.brush_radius = maxf(KneteScript.BRUSH_RADIUS, hero.radius + 16.0)
		_update_faces()
	# Hinweis sanft pulsieren lassen
	if _hint_label.visible:
		_hint_time += delta
		var s := 1.0 + 0.05 * sin(_hint_time * 4.0)
		_hint_label.scale = Vector2(s, s)


# ---------------------------------------------------------------- Kippen

const MAX_TILT := 0.96 # etwa 55 Grad
var _tilt := 0.0
var _test_tilt := 0.0 # nur fuer automatische Tests


## Die Schwerkraft folgt der Neigung des Handys (nur seitlich, hoechstens 45 Grad).
func _physics_process(_delta: float) -> void:
	var g := Input.get_gravity()
	if g.length() < 0.5:
		g = Input.get_accelerometer()
	var target := 0.0
	if g.length() > 0.5:
		# Erst ab 12 Grad Neigung reagieren, damit schiefes Halten nichts bewirkt
		var raw := asin(clampf(g.x / 9.81, -1.0, 1.0))
		var dead := deg_to_rad(12.0)
		target = signf(raw) * maxf(absf(raw) - dead, 0.0) * 1.5
		target = clampf(target, -MAX_TILT, MAX_TILT)
	if _test_tilt != 0.0:
		target = _test_tilt
	_tilt = lerpf(_tilt, target, 0.12)
	var dir := Vector2(sin(_tilt), cos(_tilt))
	PhysicsServer2D.area_set_param(get_world_2d().space, PhysicsServer2D.AREA_PARAM_GRAVITY_VECTOR, dir)
	_check_touches()


## Beruehren per Abstand pruefen: zuverlaessiger als die Kontaktmeldungen der
## Physik, die bei viel Sand rundherum Kontakte verpassen koennen.
func _check_touches() -> void:
	if level_done or hero == null or not is_instance_valid(hero) or hero.eaten:
		return
	# Laser zuenden Bomben und lassen Blasen platzen
	for l in _lasers:
		if not l.is_on():
			continue
		for bm in _bombs.duplicate():
			if is_instance_valid(bm) and not bm.fired and Geometry2D.get_closest_point_to_segment(bm.global_position, l.a, l.end).distance_to(bm.global_position) < Bausteine.Bomb.RADIUS + 3.0:
				_explode(bm)
				if level_done:
					return
		for bu in _bubbles.duplicate():
			if not is_instance_valid(bu):
				_bubbles.erase(bu)
				continue
			var br: float = Bausteine.Bubble.RADIUS
			if bu.rider != null and is_instance_valid(bu.rider):
				br = bu.rider.radius + 12.0
			if Geometry2D.get_closest_point_to_segment(bu.global_position, l.a, l.end).distance_to(bu.global_position) < br:
				_bubbles.erase(bu)
				bu.pop()
				_play(SND_BUBBLE, -2.0)
	# Durch ein Loch im Boden gefallen
	if not _floor_holes.is_empty():
		for g in greens.duplicate():
			if is_instance_valid(g) and not g.eaten and g.global_position.y > FLOOR_Y + g.radius * 0.4:
				_pop_red(g)
				return
		if hero.global_position.y > FLOOR_Y + hero.radius * 0.4:
			_zap_hero()
			return
	for g in greens.duplicate():
		if level_done:
			return
		if is_instance_valid(g) and not g.eaten:
			if hero.global_position.distance_to(g.global_position) <= hero.radius + g.radius + 3.0:
				_on_touched(g)
	# Schalter: jede Kugel und jeder Felsen kann ihn druecken
	for sch in _switches:
		if sch.pressed:
			continue
		for k in kullis + _boulders:
			if is_instance_valid(k) and not k.get("eaten") and k.global_position.distance_to(sch.global_position + Vector2(0, -4)) < k.radius + sch.RADIUS:
				sch.press()
				_play(SND_TAP, 0.0, 0.7)
				_play(SND_WHOOSH, -6.0, 0.8)
				_buzz(30)
				break
	# Rote Kugeln werden von Dornen, Stachelkugeln und Bienen ebenfalls erwischt
	for g in greens.duplicate():
		if level_done:
			return
		if not is_instance_valid(g) or g.eaten:
			continue
		var gp: Vector2 = g.global_position
		var hit := false
		for tn in _thorns:
			if Geometry2D.get_closest_point_to_segment(gp, tn.a, tn.b).distance_to(gp) < g.radius + 9.0:
				hit = true
		for sp in _spikes:
			if is_instance_valid(sp) and sp.global_position.distance_to(gp) < g.radius + sp.radius + 3.0: # Physik haelt sie auf Radius-Abstand
				hit = true
		for bee in _bees:
			if is_instance_valid(bee) and bee.global_position.distance_to(gp) < g.radius + Bee.RADIUS + 3.0:
				hit = true
		for l in _lasers:
			if l.is_on() and Geometry2D.get_closest_point_to_segment(gp, l.a, l.end).distance_to(gp) < g.radius * 0.9 + 3.0:
				hit = true
		if hit and not g.is_giant: # der Riese ist zu dick dafuer
			_pop_red(g)
	# Gefahren: Laser und Bienen
	var hr: float = hero.radius
	for tn in _thorns:
		if Geometry2D.get_closest_point_to_segment(hero.global_position, tn.a, tn.b).distance_to(hero.global_position) < hr + 9.0:
			_zap_hero()
			return
	for l in _lasers:
		if l.is_on() and Geometry2D.get_closest_point_to_segment(hero.global_position, l.a, l.end).distance_to(hero.global_position) < hr * 0.9 + 3.0:
			_zap_hero()
			return
	for sp in _spikes:
		if is_instance_valid(sp) and sp.global_position.distance_to(hero.global_position) < hr + sp.radius + 3.0:
			_zap_hero()
			return
	for bee in _bees:
		if is_instance_valid(bee) and bee.global_position.distance_to(hero.global_position) < hr + Bee.RADIUS + 3.0:
			bee.got_you = true
			_zap_hero()
			return


## Bombe geht hoch: Sand und Mauern weg, alles wird weggeschleudert,
## Kugeln zu nah dran gehen kaputt.
func _explode(bm) -> void:
	if bm.fired:
		return
	bm.fired = true
	_bombs.erase(bm)
	var c: Vector2 = bm.global_position
	var blast: float = Bausteine.Bomb.BLAST
	bm.queue_free()
	var fx := Bausteine.Boom.new()
	fx.position = c
	fx.radius = blast
	level_root.add_child(fx)
	_play(SND_BOOM, 0.0, randf_range(0.9, 1.05))
	_buzz(160)
	knete.dig_circle(c, blast * 0.7)
	# Ziegelmauern in der Naehe zerbroeseln
	for bw in _bricks.duplicate():
		if not is_instance_valid(bw):
			continue
		var r: Rect2 = bw.rect
		var q := Vector2(clampf(c.x, r.position.x, r.end.x), clampf(c.y, r.position.y, r.end.y))
		if q.distance_to(c) < blast * 0.8:
			_bricks.erase(bw)
			bw.crumble()
	# Druckwelle schiebt alles weg
	var bodies: Array = kullis + _boulders + _spikes + _bombs
	for b in bodies:
		if not is_instance_valid(b) or ("eaten" in b and b.eaten):
			continue
		var d: Vector2 = b.global_position - c
		var dist := d.length()
		if dist < blast * 1.6:
			var push := 950.0 * (1.0 - dist / (blast * 1.6))
			b.apply_central_impulse((d / maxf(dist, 1.0) + Vector2(0, -0.3)).normalized() * push * b.mass)
	# Andere Bomben gehen mit hoch
	for other in _bombs.duplicate():
		if is_instance_valid(other) and other.global_position.distance_to(c) < blast:
			call_deferred("_explode", other)
	# Zu nah dran: Kugeln gehen kaputt, dann ist das Level verloren
	if level_done:
		return
	for g in greens:
		if is_instance_valid(g) and g.is_giant and g.global_position.distance_to(c) < blast + g.radius:
			_bomb_hits += 1
			_shrink_giants()
			break
	if hero.global_position.distance_to(c) < blast * KILL + hero.radius * 0.5:
		_zap_hero()
		return
	for g in greens.duplicate():
		if is_instance_valid(g) and not g.eaten and not g.is_giant and g.global_position.distance_to(c) < blast * KILL + g.radius * 0.5:
			_pop_red(g)
			return


## Eine rote Kugel wird von einer Gefahr erwischt: sie verpufft. Dann kann
## man nicht mehr alle fressen, also ist das Level verloren.
func _pop_red(g) -> void:
	test_loss = "rot kaputt"
	g.eaten = true
	g.set_deferred("freeze", true)
	g.set_deferred("collision_layer", 0)
	g.set_deferred("collision_mask", 0)
	greens.erase(g)
	_play(SND_ZAP, -4.0, 1.15)
	_buzz(80)
	var tw := create_tween()
	tw.tween_property(g, "modulate", Color(1.6, 1.6, 1.6), 0.08)
	tw.tween_property(g, "draw_scale", 0.0, 0.3).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_IN)
	tw.tween_callback(g.queue_free)
	_update_danger()
	_lose()


## Die gruene Kugel wird von einer Gefahr erwischt: sie zappelt und verpufft.
func _zap_hero() -> void:
	test_loss = "gruen kaputt"
	hero.eaten = true
	hero.set_deferred("freeze", true)
	hero.set_deferred("collision_layer", 0)
	hero.set_deferred("collision_mask", 0)
	_play(SND_ZAP, 0.0, 1.0)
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

const GROWTH := 0.45 # schwaecher, seit die Kugeln groesser sind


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
		if other.is_giant:
			_crown_hero(other)
		else:
			_shrink_giants()
		_update_danger()
		if greens.is_empty():
			level_done = true
			hero.emote("juhu", 5.0)
			_burst_confetti(hero.global_position + Vector2(0, -20))
			_celebrate(other.is_giant)
			get_tree().create_timer(0.35).timeout.connect(_play.bind(SND_FANFARE if other.is_giant else SND_YAY, 0.0, 1.0))
			get_tree().create_timer(1.1).timeout.connect(_show_win_if_same.bind(_load_id))
	else:
		test_loss = "gefressen"
		_eat(other, hero)
		_lose()


var _smalls := 0 # so viele kleine rote Kugeln hatte das Level am Anfang
var _bomb_hits := 0 # Bomben, die einen Riesen getroffen haben


## Jede gefressene kleine Kugel (und jede Bombe) laesst dem Riesen Luft ab.
func _shrink_giants() -> void:
	var left := 0
	var giants: Array = []
	for g in greens:
		if is_instance_valid(g) and not g.eaten:
			if g.is_giant:
				giants.append(g)
			else:
				left += 1
	if giants.is_empty():
		return
	for g in giants:
		g.deflate(float(left - _bomb_hits) / maxf(1.0, _smalls))
	get_tree().create_timer(0.25).timeout.connect(_play.bind(SND_RIESE, -4.0, randf_range(0.95, 1.05)))


## Der Riese ist gefressen: Seine Krone fliegt der gruenen Kugel auf den Kopf.
func _crown_hero(giant) -> void:
	var c = Riese.Huete.new()
	c.kind = "krone"
	c.position = giant.global_position
	c.scale = Vector2.ONE * 0.7
	c.z_index = 6
	level_root.add_child(c)
	var from: Vector2 = giant.global_position
	var tw := c.create_tween() # endet mit dem Level
	tw.tween_method(func(f: float) -> void:
		if is_instance_valid(hero):
			c.position = from.lerp(hero.global_position, f) + Vector2(0, -190.0 * sin(f * PI))
		c.rotation = TAU * f, 0.0, 1.0, 0.7)
	tw.tween_callback(func() -> void:
		c.queue_free()
		if is_instance_valid(hero) and not hero.eaten:
			hero.wear("krone"))


## Verloren: Hinweis zeigen und Level neu starten.
func _lose() -> void:
	level_done = true
	get_tree().create_timer(0.3).timeout.connect(_play.bind(SND_LOSE, -4.0, 1.0))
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
	eater.emote("mampf", 0.6)
	food.emote("staunen", 0.3)
	if eater == hero:
		# Die anderen kleinen Roten erschrecken
		for g in greens:
			if is_instance_valid(g) and g != food and not g.eaten and not g.danger:
				g.emote("staunen", 0.6)
	_buzz_pattern([35, 90, 35]) # mampf-mampf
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


## Fest beim Gewinnen: Konfetti regnet ueber den ganzen Bildschirm, die Kugel
## huepft vor Freude, das Handy vibriert froehlich.
func _celebrate(big := false) -> void:
	if big: # Riese besiegt: dazu ein Feuerwerk aus Konfetti
		for i in 6:
			get_tree().create_timer(0.45 + 0.38 * i).timeout.connect(_firework.bind(_load_id, Vector2([190, 540, 360, 130, 590, 330][i], [420, 330, 560, 640, 600, 300][i])))
	var rain := CPUParticles2D.new()
	rain.position = Vector2(FIELD.x / 2.0, -30)
	rain.emission_shape = CPUParticles2D.EMISSION_SHAPE_RECTANGLE
	rain.emission_rect_extents = Vector2(FIELD.x / 2.0, 10)
	rain.one_shot = true
	rain.amount = 170
	rain.lifetime = 3.6
	rain.explosiveness = 0.55
	rain.direction = Vector2(0, 1)
	rain.spread = 25.0
	rain.initial_velocity_min = 80.0
	rain.initial_velocity_max = 220.0
	rain.gravity = Vector2(0, 260)
	rain.damping_min = 10.0
	rain.damping_max = 30.0
	rain.angular_velocity_min = -420.0
	rain.angular_velocity_max = 420.0
	rain.scale_amount_min = 8.0
	rain.scale_amount_max = 15.0
	var g := Gradient.new()
	g.offsets = PackedFloat32Array([0.0, 0.2, 0.4, 0.6, 0.8, 1.0])
	g.colors = PackedColorArray([
		Color(1.0, 0.4, 0.5), Color(1.0, 0.83, 0.2), Color(0.4, 0.85, 0.45),
		Color(0.35, 0.65, 1.0), Color(0.75, 0.5, 1.0), Color(1.0, 0.6, 0.2)])
	rain.color_initial_ramp = g
	level_root.add_child(rain)
	rain.emitting = true
	# Freudenspruenge (nur das Bild, die Physik bleibt in Ruhe)
	var tw := create_tween()
	for i in 3:
		tw.tween_property(hero, "draw_scale", 1.5 if big else 1.22, 0.14).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_OUT)
		tw.tween_property(hero, "draw_scale", 1.0, 0.2).set_trans(Tween.TRANS_BOUNCE).set_ease(Tween.EASE_OUT)
	_buzz_pattern([50, 80, 50, 80, 120])


func _firework(id: int, at: Vector2) -> void:
	if id != _load_id:
		return
	var p := CPUParticles2D.new()
	p.position = at
	p.z_index = 7
	p.one_shot = true
	p.amount = 60
	p.lifetime = 1.3
	p.explosiveness = 1.0
	p.spread = 180.0
	p.initial_velocity_min = 190.0
	p.initial_velocity_max = 420.0
	p.damping_min = 140.0
	p.damping_max = 240.0
	p.gravity = Vector2(0, 240)
	p.scale_amount_min = 6.0
	p.scale_amount_max = 12.0
	var g := Gradient.new()
	g.offsets = PackedFloat32Array([0.0, 1.0])
	var col := Color.from_hsv(randf(), 0.6, 1.0)
	g.colors = PackedColorArray([col, col.lightened(0.55)])
	p.color_initial_ramp = g
	var fade := Gradient.new()
	fade.offsets = PackedFloat32Array([0.0, 0.6, 1.0])
	fade.colors = PackedColorArray([Color.WHITE, Color.WHITE, Color(1, 1, 1, 0)])
	p.color_ramp = fade
	level_root.add_child(p)
	p.emitting = true
	_play(SND_PUFF, -8.0, randf_range(1.1, 1.5))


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

	# Levelnummer: antippen oeffnet die Levelauswahl
	var pick := Button.new()
	pick.position = Vector2(14, 22)
	pick.size = Vector2(176, 80)
	var pick_style := StyleBoxFlat.new()
	pick_style.bg_color = Color(1, 1, 1, 0.75)
	pick_style.set_corner_radius_all(26)
	pick_style.border_color = Color(0.55, 0.65, 0.85)
	pick_style.set_border_width_all(3)
	for st in ["normal", "hover", "pressed", "focus"]:
		pick.add_theme_stylebox_override(st, pick_style)
	pick.pressed.connect(_open_worlds)
	_ui.add_child(pick)
	_level_label = _make_label(34, Color(0.2, 0.3, 0.55), Color.WHITE, 10)
	_level_label.position = Vector2(14, 22)
	_level_label.size = Vector2(176, 80)
	_level_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_level_label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	_ui.add_child(_level_label)

	var restart := _make_button("Nochmal", Vector2(510, 22), Vector2(196, 80))
	restart.add_theme_font_size_override("font_size", 34)
	restart.pressed.connect(_on_restart)
	_ui.add_child(restart)
	_help_button = _make_button("?", Vector2(648, 126), Vector2(60, 60))
	_help_button.add_theme_font_size_override("font_size", 32)
	_help_button.modulate = Color(1, 1, 1, 0.8)
	_help_button.pressed.connect(_on_help_pressed)
	_help_button.visible = false
	_ui.add_child(_help_button)
	var tip := _make_button("Tipp", Vector2(392, 22), Vector2(108, 80))
	tip.add_theme_font_size_override("font_size", 34)
	tip.pressed.connect(_show_tip)
	_ui.add_child(tip)

	# Zum Testen: naechstes Level ohne es zu loesen
	var back := _make_button("«", Vector2(200, 22), Vector2(88, 80))
	back.pressed.connect(_on_prev)
	_ui.add_child(back)
	var skip := _make_button("»", Vector2(296, 22), Vector2(88, 80))
	skip.pressed.connect(_on_next)
	_ui.add_child(skip)

	_hint_label = _make_label(52, Color.WHITE, Color(0.25, 0.35, 0.6), 14)
	_hint_label.position = Vector2(24, 150)
	_hint_label.size = Vector2(FIELD.x - 48, 80)
	_hint_label.pivot_offset = Vector2(FIELD.x / 2.0 - 24, 40)
	_hint_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_hint_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	_ui.add_child(_hint_label)

	_moon = Schlaf.Rising.new()
	_moon.position = Vector2(14, 130)
	_moon.visible = false
	_ui.add_child(_moon)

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
	_unlock_label = _make_label(44, Color(1.0, 0.85, 0.2), Color(0.35, 0.2, 0.05), 12)
	_unlock_label.position = Vector2(0, 780)
	_unlock_label.size = Vector2(FIELD.x, 140)
	_unlock_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_unlock_label.autowrap_mode = TextServer.AUTOWRAP_WORD
	_unlock_label.visible = false
	_win_box.add_child(_unlock_label)
	_reveal_label = _make_label(40, Color.WHITE, Color(0.55, 0.3, 0.75), 12)
	_reveal_label.text = "Neuer Sticker!"
	_reveal_label.position = Vector2(0, 112)
	_reveal_label.size = Vector2(FIELD.x, 60)
	_reveal_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_reveal_label.visible = false
	_win_box.add_child(_reveal_label)
	_reveal = Album.Reveal.new()
	_reveal.main = self
	_reveal.position = Vector2(210, 150)
	_reveal.visible = false
	_win_box.add_child(_reveal)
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
	var off := normal.duplicate() as StyleBoxFlat # gerade nicht moeglich
	off.bg_color = Color(0.88, 0.89, 0.92)
	off.border_color = Color(0.77, 0.79, 0.85)
	b.add_theme_stylebox_override("disabled", off)
	b.add_theme_color_override("font_disabled_color", Color(0.6, 0.63, 0.7))
	b.add_theme_color_override("font_color", Color(0.4, 0.22, 0.05))
	b.add_theme_color_override("font_hover_color", Color(0.4, 0.22, 0.05))
	b.add_theme_color_override("font_pressed_color", Color(0.4, 0.22, 0.05))
	return b


# ---------------------------------------------------------------- Fortschritt

func _load_progress() -> int:
	var cf := ConfigFile.new()
	if cf.load(SAVE_PATH) != OK:
		return 0
	for i in cf.get_value("spiel", "geschafft", []):
		_done[int(i)] = true
	opt_music = bool(cf.get_value("einstellungen", "musik", true))
	opt_sfx = bool(cf.get_value("einstellungen", "toene", true))
	opt_vibe = bool(cf.get_value("einstellungen", "vibration", true))
	hat = str(cf.get_value("spiel", "zubehoer", ""))
	_stickers_seen = int(cf.get_value("spiel", "sticker_gesehen", 0))
	limit_min = int(cf.get_value("spielzeit", "minuten", 0))
	_play_day = str(cf.get_value("spielzeit", "tag", ""))
	played = float(cf.get_value("spielzeit", "gespielt", 0.0))
	allowed = float(cf.get_value("spielzeit", "erlaubt", 0.0))
	for k in cf.get_value("spiel", "tage", []):
		_days[str(k)] = true
	for k in cf.get_value("spiel", "gesehen", []):
		_seen[str(k)] = true
	return clampi(int(cf.get_value("spiel", "level", 0)), 0, ALL_LEVELS.size() - 1)


func _save_progress() -> void:
	if OS.get_cmdline_user_args().size() > 0:
		return # automatische Pruefung: nichts speichern
	var cf := ConfigFile.new()
	cf.set_value("spiel", "level", level_index)
	cf.set_value("spiel", "geschafft", _done.keys())
	cf.set_value("einstellungen", "musik", opt_music)
	cf.set_value("einstellungen", "toene", opt_sfx)
	cf.set_value("einstellungen", "vibration", opt_vibe)
	cf.set_value("spiel", "zubehoer", hat)
	cf.set_value("spiel", "sticker_gesehen", _stickers_seen)
	cf.set_value("spiel", "gesehen", _seen.keys())
	cf.set_value("spiel", "tage", _days.keys())
	cf.set_value("spielzeit", "minuten", limit_min)
	cf.set_value("spielzeit", "tag", _play_day)
	cf.set_value("spielzeit", "gespielt", played)
	cf.set_value("spielzeit", "erlaubt", allowed)
	Eigene.save_safely(cf, SAVE_PATH)
	_unsaved = 0.0


# ---------------------------------------------------------------- Levelauswahl

func _world_count() -> int:
	return int(ceil(_first_giant() / float(LEVELS_PER_WORLD)))


func _world_name(w: int) -> String:
	return Welten.of_world(w)["name"]


func _world_stars(w: int) -> int:
	# Schwierigkeit 1 bis 5, steigt mit den Welten
	return clampi(1 + int(round(4.0 * w / maxf(1.0, _world_count() - 1.0))), 1, 5)


## Neue Menueseite statt der bisherigen. Seiten des Eltern-Bereichs halten ihn
## offen (siehe _count_time).
func _set_menu(page: Control, for_parents := false) -> void:
	if _menu:
		_menu.queue_free()
	_menu = page
	if for_parents:
		page.set_meta("eltern", true)
		_parents_until = Time.get_unix_time_from_system() + PARENTS_OPEN
	_ui.add_child(page)


const PAGE_COLOR := Color(0.93, 0.96, 1.0)


## back: was die Zurueck-Taste von Android auf dieser Seite macht
func _menu_page(title: String, back := _close_menu) -> Control:
	var page := Control.new()
	page.size = Vector2(FIELD)
	page.set_meta("zurueck", back)
	_set_menu(page)
	var shade := ColorRect.new()
	shade.color = Color(PAGE_COLOR, 0.97)
	shade.size = Vector2(FIELD)
	shade.mouse_filter = Control.MOUSE_FILTER_STOP
	_menu.add_child(shade)
	var t := _make_label(56, Color(0.2, 0.3, 0.55), Color.WHITE, 12)
	t.text = title
	t.position = Vector2(0, 40)
	t.size = Vector2(FIELD.x, 80)
	t.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_menu.add_child(t)
	return _menu


func _close_menu() -> void:
	_play(SND_TAP)
	if _menu:
		_menu.queue_free()
		_menu = null


func _open_worlds() -> void:
	_play(SND_TAP)
	var m := _menu_page("Welten")
	# Unten: Kugel, eigene Levels (falls es welche gibt), Eltern, Zurueck
	var mine: Array = own.list.filter(func(e: Dictionary) -> bool: return Eigene.playable(e["level"]))
	var at := [10, 158, 368, 562] if not mine.is_empty() else [14, 0, 242, 486]
	var wide := [140, 202, 186, 148] if not mine.is_empty() else [220, 0, 236, 220]
	var wardrobe := _make_button("Kugel", Vector2(at[0], 1160), Vector2(wide[0], 90))
	wardrobe.add_theme_font_size_override("font_size", 30)
	wardrobe.pressed.connect(_open_wardrobe)
	m.add_child(wardrobe)
	if not mine.is_empty():
		m.add_child(_own_button(mine, Rect2(at[1], 1160, wide[1], 90)))
	m.add_child(_parents_button(Rect2(at[2], 1160, wide[2], 90)))
	var close := _make_button("Zurück", Vector2(at[3], 1160), Vector2(wide[3], 90))
	close.add_theme_font_size_override("font_size", 30)
	close.pressed.connect(_close_menu)
	m.add_child(close)
	var daily := _make_button("", Vector2(20, 130), Vector2(440, 96))
	var done_today := _days.has(Tageslevel.today())
	daily.text = "Tageslevel: geschafft!" if done_today else "Tageslevel spielen"
	daily.add_theme_font_size_override("font_size", 31)
	if done_today:
		daily.modulate = Color(0.8, 1.0, 0.8)
	daily.pressed.connect(_start_daily)
	m.add_child(daily)
	m.add_child(_album_button())
	var scroll := ScrollContainer.new()
	scroll.position = Vector2(20, 245)
	scroll.size = Vector2(680, 895)
	scroll.horizontal_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
	# Kein grauer Systembalken: man sieht am angeschnittenen Rand, dass es weitergeht
	scroll.vertical_scroll_mode = ScrollContainer.SCROLL_MODE_SHOW_NEVER
	scroll.scroll_deadzone = 24
	m.add_child(scroll)
	var grid := GridContainer.new()
	grid.columns = 2
	grid.add_theme_constant_override("h_separation", 20)
	grid.add_theme_constant_override("v_separation", 20)
	scroll.add_child(grid)
	var cur := _world_of(level_index)
	for w in _world_count():
		grid.add_child(_world_tile(w, w == cur))
	# aktuelle Welt sichtbar machen
	await get_tree().process_frame
	if is_instance_valid(scroll):
		scroll.scroll_vertical = maxi(0, (cur / 2) * 250 - 300)


## Knopf zu den eigenen Levels mit dem Bild des neusten. Der Stern zeigt, dass
## es eines gibt, das das Kind noch nie gespielt hat.
func _own_button(mine: Array, r: Rect2) -> Button:
	var b := _make_button("Eigene\nLevels", r.position, r.size)
	b.add_theme_font_size_override("font_size", 25)
	b.add_theme_constant_override("line_spacing", -4)
	b.alignment = HORIZONTAL_ALIGNMENT_RIGHT
	for s2 in ["normal", "hover", "focus", "pressed"]:
		(b.get_theme_stylebox(s2) as StyleBoxFlat).content_margin_right = 28.0
	b.pressed.connect(_open_own.bind(false))
	var pic := Levelbild.new()
	pic.main = self
	pic.position = Vector2(28, 8)
	pic.size = Vector2(42, 66)
	b.add_child(pic)
	pic.show_level(mine[0]["level"])
	if mine.any(func(e: Dictionary) -> bool: return e["new"]):
		var mark := EigeneSeite.Mark.new()
		mark.kind = "neu"
		mark.position = Vector2(r.size.x - 18, 6)
		mark.scale = Vector2(0.8, 0.8)
		b.add_child(mark)
	return b


## Knopf "Eltern" mit Schloss, absichtlich nicht so bunt wie die anderen.
func _parents_button(r: Rect2) -> Button:
	var b := _make_button("Eltern", r.position, r.size)
	b.add_theme_font_size_override("font_size", 30)
	b.alignment = HORIZONTAL_ALIGNMENT_RIGHT
	for s2 in ["normal", "hover", "focus", "pressed"]:
		var sb := b.get_theme_stylebox(s2).duplicate() as StyleBoxFlat
		sb.bg_color = Color(0.78, 0.84, 0.94) if s2 != "pressed" else Color(0.68, 0.75, 0.88)
		sb.border_color = Color(0.5, 0.59, 0.77)
		sb.content_margin_right = r.size.x * 0.5 - 62.0
		b.add_theme_stylebox_override(s2, sb)
	for c in ["font_color", "font_hover_color", "font_pressed_color"]:
		b.add_theme_color_override(c, Color(0.2, 0.3, 0.55))
	var lock := Control.new()
	lock.mouse_filter = Control.MOUSE_FILTER_IGNORE
	lock.position = Vector2(r.size.x * 0.5 - 51.0, r.size.y * 0.5 + 2.0)
	lock.draw.connect(func() -> void:
		var ink := Color(0.2, 0.3, 0.55)
		lock.draw_arc(Vector2(0, -6), 8.0, PI, TAU, 14, ink, 4.0, true)
		lock.draw_rect(Rect2(-13, -6, 26, 20), ink)
		lock.draw_circle(Vector2(0, 2), 3.0, Color(0.85, 0.9, 1.0))
		lock.draw_line(Vector2(0, 2), Vector2(0, 9), Color(0.85, 0.9, 1.0), 2.5))
	b.add_child(lock)
	if update_url != "": # roter Punkt: neue Version
		var dot := EigeneSeite.Mark.new()
		dot.kind = "punkt"
		dot.position = Vector2(r.size.x - 16.0, 8.0)
		dot.scale = Vector2(0.55, 0.55)
		b.add_child(dot)
	b.pressed.connect(_open_parents)
	return b


## Knopf zum Sticker-Album mit dem neusten Sticker als Bild. Neue Sticker
## zeigt eine rote Zahl, und der Knopf wippt.
func _album_button() -> Button:
	var have := Sticker.earned(_done.size())
	var b := _make_button("Album", Vector2(476, 130), Vector2(224, 96))
	b.add_theme_font_size_override("font_size", 34)
	b.icon = Sticker.tex(maxi(0, have - 1))
	b.expand_icon = true
	b.add_theme_constant_override("icon_max_width", 72)
	if have == 0:
		b.add_theme_color_override("icon_normal_color", Color(0.3, 0.25, 0.45, 0.3))
	b.pressed.connect(_open_album)
	var fresh := have - _stickers_seen
	if fresh > 0:
		var badge := _make_label(30, Color.WHITE, Color(0.75, 0.1, 0.15), 8)
		badge.text = str(fresh)
		badge.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		badge.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
		var st := StyleBoxFlat.new()
		st.bg_color = Color(0.92, 0.2, 0.25)
		st.set_corner_radius_all(26)
		badge.add_theme_stylebox_override("normal", st)
		badge.position = Vector2(178, -18)
		badge.size = Vector2(56, 52)
		b.add_child(badge)
		b.pivot_offset = b.size * 0.5
		var tw := b.create_tween().set_loops()
		tw.tween_property(b, "rotation", 0.05, 0.35).set_trans(Tween.TRANS_SINE)
		tw.tween_property(b, "rotation", -0.05, 0.35).set_trans(Tween.TRANS_SINE)
	return b


func _open_album() -> void:
	_play(SND_TAP)
	var al = Album.new()
	al.main = self
	al.earned = Sticker.earned(_done.size())
	al.fresh_from = mini(_stickers_seen, al.earned)
	_stickers_seen = maxi(_stickers_seen, al.earned)
	_save_progress()
	_set_menu(al)


func _open_editor(entry: Dictionary) -> void:
	_play(SND_TAP)
	var ed := Editor.new()
	ed.main = self
	ed.entry = entry
	_set_menu(ed, true)


## Zurueck aus dem Editor. Ein leeres Level wird nicht aufbewahrt.
func _editor_closed(entry: Dictionary) -> void:
	if Eigene.is_blank(entry["level"]):
		own.remove(entry["id"])
		own.save_all()
	_open_own(true, entry["id"])


## Eigene Levels: Bilderliste fuer Kinder oder die Verwaltung fuer Eltern.
func _open_own(for_parents: bool, id := 0) -> Control:
	_play(SND_TAP)
	var page := EigeneSeite.new()
	page.main = self
	page.parent = for_parents
	page.show_id = id
	_set_menu(page, for_parents)
	return page


func _open_custom(entry: Dictionary, from: String) -> void:
	if _menu:
		_menu.queue_free()
		_menu = null
	if _sleep:
		_sleep.visible = false # Eltern probieren ein Level aus
	_custom_entry = entry
	_custom_from = from
	if from == "kind" and entry["new"]:
		entry["new"] = false
		own.save_all()
	var data: Dictionary = entry["level"].duplicate(true)
	data["hint"] = entry["name"]
	_load_special(data, "eigen", WORLDS[int(data.get("look", 0)) % WORLDS.size()])


# ---------------------------------------------------------------- Eltern-Bereich

## Offen, solange eine seiner Seiten zu sehen ist, und beim Ausprobieren eines
## Levels noch eine Weile. "Zurueck" schliesst ihn wieder ab, ebenso eine laenger
## weggelegte App (dann hat vielleicht schon das Kind das Handy).
func _parents_ok() -> bool:
	return Time.get_unix_time_from_system() < _parents_until


## Rechenaufgabe zeigen (ausser der Bereich ist schon offen).
func _ask_parents(on_open: Callable, on_back: Callable) -> void:
	_play(SND_TAP)
	if _parents_ok():
		on_open.call()
		return
	var gate := Tor.new()
	gate.main = self
	gate.on_open = on_open
	gate.on_back = on_back
	_set_menu(gate)


func _open_parents() -> void:
	_ask_parents(func() -> void:
		var page := Eltern.new()
		page.main = self
		page.page = "zeit" if _sleep and time_left() <= 0.0 else "seite"
		_set_menu(page, true), _leave_parents)


func _leave_parents() -> void:
	_parents_until = 0.0
	if _sleep == null:
		_open_worlds()
		return
	_close_menu()
	if time_left() > 0.0:
		_wake_up()
	else:
		_bedtime_check()


# ---------------------------------------------------------------- Spielzeit

## Sekunden bis zum Schluss fuer heute.
func time_left() -> float:
	return maxf(limit_min * 60.0, allowed) - played if limit_min > 0 else INF


func _check_day() -> void:
	var today := Tageslevel.today()
	if today != _play_day:
		_play_day = today
		played = 0.0
		allowed = 0.0


## Einmal pro Sekunde: Spielzeit zaehlen, Mond zeigen, einschlafen, aufwachen.
func _count_time(delta: float) -> void:
	_second += delta
	if _second < 1.0:
		return
	var step := minf(_second, 5.0)
	_second = 0.0
	_check_day()
	if _menu and _menu.has_meta("eltern"):
		if _parents_ok():
			_parents_until = Time.get_unix_time_from_system() + PARENTS_OPEN
		else:
			_leave_parents()
	if _sleep == null and not _parents_ok():
		played += step
		_unsaved += step
		if _unsaved >= 30.0:
			_save_progress()
	var left := time_left()
	_moon.visible = _sleep == null and left < MOON
	_moon.left = clampf(left / MOON, 0.0, 1.0)
	if _sleep:
		if left > 0.0 and _menu == null and _sleep.visible:
			_wake_up() # neuer Tag
	elif left < -OVERTIME and not _parents_ok():
		_fall_asleep()


## Beim Start jedes Levels: Ist die Zeit um, geht die Kugel schlafen.
func _bedtime_check() -> void:
	if time_left() > 0.0 or _parents_ok():
		return
	if _sleep == null:
		_fall_asleep()
	else:
		_sleep.visible = true
		level_root.process_mode = Node.PROCESS_MODE_DISABLED


func _fall_asleep() -> void:
	if _menu:
		_menu.queue_free()
		_menu = null
	_sleep = Schlaf.new()
	_sleep.main = self
	_ui.add_child(_sleep)
	_moon.visible = false
	level_root.process_mode = Node.PROCESS_MODE_DISABLED
	_update_music()
	_save_progress()
	DisplayServer.screen_set_keep_on(false) # das Handy darf auch einschlafen


func _wake_up() -> void:
	_sleep.queue_free()
	_sleep = null
	DisplayServer.screen_set_keep_on(true)
	if _win_box.visible: # geschafftes Level: weiter geht es mit "Weiter"
		level_root.process_mode = Node.PROCESS_MODE_INHERIT
		_update_music()
	else:
		_reload()


func _notification(what: int) -> void:
	if what == NOTIFICATION_WM_GO_BACK_REQUEST:
		_on_back_button()
	elif what == NOTIFICATION_APPLICATION_PAUSED or what == NOTIFICATION_WM_CLOSE_REQUEST:
		if _play_day != "":
			_save_progress()


var _back_at := -10000 # letztes "Zurueck" im Spiel (Millisekunden)


## Zurueck-Taste von Android: eine Seite zurueck, nie aus dem Spiel hinaus. Im
## Level zaehlt erst das zweite Mal kurz nacheinander, denn beim Graben am Rand
## wischt man leicht aus Versehen "zurueck".
func _on_back_button() -> void:
	if _menu:
		if _menu.has_method("go_back"):
			_menu.go_back()
		else:
			_menu.get_meta("zurueck", _close_menu).call()
	elif _sleep == null or not _sleep.visible:
		var now := Time.get_ticks_msec()
		if now - _back_at > 2500:
			_back_at = now
			return
		_back_at = -10000
		if _special != "":
			_on_prev()
		else:
			_open_worlds()


func _start_daily() -> void:
	_play(SND_TAP)
	if _menu:
		_menu.queue_free()
		_menu = null
	_load_special(Tageslevel.level(), "tag", Welten.of_world(Tageslevel.day_number()))


func _hat_open(id: String) -> bool:
	return _done.size() >= Huete.need_for(id) and _days.size() >= Huete.days_for(id)


## Kleiderschrank: Zubehoer fuer die gruene Kugel, freigeschaltet durch geschaffte Level.
func _open_wardrobe() -> void:
	_play(SND_TAP)
	var m := _menu_page("Deine Kugel", _open_worlds)
	var info := _make_label(32, Color(0.2, 0.3, 0.55), Color.WHITE, 6)
	info.text = "Geschafft: %d Level, %d Tageslevel" % [_done.size(), _days.size()]
	info.position = Vector2(0, 120)
	info.size = Vector2(FIELD.x, 50)
	info.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	m.add_child(info)
	var grid := GridContainer.new()
	grid.columns = 4
	grid.position = Vector2(22, 185)
	grid.add_theme_constant_override("h_separation", 15)
	grid.add_theme_constant_override("v_separation", 15)
	m.add_child(grid)
	for h in Huete.ALL:
		var id: String = h["id"]
		var open: bool = _hat_open(id)
		var tile := Button.new()
		tile.custom_minimum_size = Vector2(160, 205)
		var st := StyleBoxFlat.new()
		st.bg_color = Color(1, 1, 1) if open else Color(0.85, 0.87, 0.9)
		st.set_corner_radius_all(22)
		st.border_color = Color(1.0, 0.76, 0.22) if id == hat else Color(0.75, 0.8, 0.9)
		st.set_border_width_all(8 if id == hat else 3)
		for s2 in ["normal", "hover", "focus", "pressed", "disabled"]:
			tile.add_theme_stylebox_override(s2, st)
		tile.disabled = not open
		var spr := Sprite2D.new()
		spr.texture = KulliScript.SKINS["green"]
		spr.position = Vector2(80, 98)
		spr.scale = Vector2(0.7, 0.7)
		if not open:
			spr.modulate = Color(0.35, 0.35, 0.38, 0.55)
		tile.add_child(spr)
		if open:
			var face := KulliScript.Gesicht.new()
			face.skin = "green"
			spr.add_child(face)
		if id != "":
			var acc = Huete.new()
			acc.kind = id
			spr.add_child(acc)
		var lab := _make_label(21, Color(0.2, 0.3, 0.55) if open else Color(0.45, 0.48, 0.55), Color.WHITE, 4)
		lab.text = h["name"] if open else ("%d Tageslevel" % h["days"] if h.get("days", 0) > 0 else "ab %d Level" % h["need"])
		lab.position = Vector2(0, 166)
		lab.size = Vector2(160, 36)
		lab.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		lab.mouse_filter = Control.MOUSE_FILTER_IGNORE
		tile.add_child(lab)
		tile.pressed.connect(func() -> void:
			hat = id
			_save_progress()
			if hero and is_instance_valid(hero):
				_reload()
			_open_wardrobe())
		grid.add_child(tile)
	var back := _make_button("Zurück", Vector2(230, 1160), Vector2(260, 90))
	back.pressed.connect(_open_worlds)
	m.add_child(back)


func _world_tile(w: int, current: bool) -> Control:
	var tile := Button.new()
	tile.custom_minimum_size = Vector2(330, 230)
	tile.clip_contents = true
	tile.mouse_filter = Control.MOUSE_FILTER_PASS # sonst kommt das Wischen nicht beim Scrollen an
	for s2 in ["normal", "hover", "focus", "pressed"]:
		tile.add_theme_stylebox_override(s2, StyleBoxEmpty.new())
	var pic := Welten.picture(Welten.of_world(w), Vector2(330, 230), 420, 66)
	tile.add_child(pic)
	# gedrueckt dunkler (bricht Scrollen das Druecken ab, kommt kein button_up)
	tile.draw.connect(func() -> void:
		var down := tile.get_draw_mode() == BaseButton.DRAW_PRESSED
		pic.modulate = Color(0.85, 0.85, 0.85) if down else Color.WHITE)
	tile.pressed.connect(_open_world.bind(w))
	tile.add_child(_round_frame(Vector2(330, 230), current))
	var name_l := _make_label(34, Color.WHITE, Color(0.2, 0.25, 0.45), 10)
	name_l.text = "Welt %d\n%s" % [w + 1, _world_name(w)]
	name_l.position = Vector2(0, 14)
	name_l.size = Vector2(330, 100)
	name_l.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	tile.add_child(name_l)
	var nums := _world_range(w)
	var n_done := nums.filter(func(i: int) -> bool: return _done.has(i)).size()
	var info := _make_label(26, Color.WHITE, Color(0.2, 0.25, 0.45), 8)
	info.text = "Level %d-%d  (%d/%d)" % [nums[0] + 1, nums[-1] + 1, n_done, nums.size()]
	info.position = Vector2(0, 178)
	info.size = Vector2(330, 40)
	info.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	tile.add_child(info)
	var stars := StarRow.new()
	stars.count = _world_stars(w)
	stars.position = Vector2(65, 120)
	stars.size = Vector2(200, 44)
	stars.mouse_filter = Control.MOUSE_FILTER_IGNORE
	tile.add_child(stars)
	if _done.has(_first_giant() + w): # Riese besiegt
		var crown := Huete.new()
		crown.kind = "krone"
		crown.scale = Vector2.ONE * 0.6
		crown.position = Vector2(299, 245)
		tile.add_child(crown)
	return tile


## Fortschritt ohne Zahlen: Mit jedem geschafften Level der Welt rollt die Kugel
## ein Stueck weiter zur Fahne.
func _add_progress(pic: Control, w: int, earth: float) -> void:
	var nums := _world_range(w)
	var won := nums.filter(func(i: int) -> bool: return _done.has(i)).size()
	var giant_done: bool = _done.has(_first_giant() + w)
	var ground := pic.size.y - earth
	var goal := pic.size.x - 38.0
	var flag := Node2D.new()
	flag.position = Vector2(goal, ground + Welten.strip_top(goal) + 4.0)
	flag.draw.connect(func() -> void:
		flag.draw_line(Vector2.ZERO, Vector2(0, -78), Color(0.35, 0.3, 0.42), 6.0)
		flag.draw_colored_polygon(PackedVector2Array([Vector2(-2, -78), Vector2(-44, -62), Vector2(-2, -46)]), Color(1.0, 0.76, 0.22)))
	pic.add_child(flag)
	var ball := Sprite2D.new()
	ball.texture = KulliScript.SKINS["green"]
	var r := 27.0
	ball.scale = Vector2.ONE * r * 2.0 / ball.texture.get_width()
	# Vor der Fahne schlaeft der Riese, bis er besiegt ist
	var room := 0.0
	if not giant_done:
		var giant := Riese.Portrait.new()
		giant.r = 46.0
		giant.position = Vector2(goal - 62.0, ground + Welten.strip_top(goal - 62.0) - giant.r + 3.0)
		pic.add_child(giant)
		room = 82.0
	var x := lerpf(46.0, goal - 34.0 - room, float(won) / nums.size())
	ball.position = Vector2(x, ground + Welten.strip_top(x) - r + 2.0)
	pic.add_child(ball)
	var face := KulliScript.Gesicht.new()
	face.skin = "green"
	ball.add_child(face)
	if hat != "" or giant_done:
		var acc := Huete.new()
		acc.kind = "krone" if giant_done else hat
		ball.add_child(acc)
	if won == nums.size() and giant_done:
		face.emote("juhu", 6.0)


## Runder Rahmen um ein Bild, gelb fuer die Welt, in der man gerade spielt.
func _round_frame(size: Vector2, current: bool) -> Panel:
	var frame := Panel.new()
	frame.draw.connect(_round_corners.bind(frame, 24.0))
	frame.size = size
	frame.mouse_filter = Control.MOUSE_FILTER_IGNORE
	var fs := StyleBoxFlat.new()
	fs.bg_color = Color(0, 0, 0, 0)
	fs.set_corner_radius_all(24)
	fs.border_color = Color(1.0, 0.76, 0.22) if current else Color(1, 1, 1, 0.9)
	fs.set_border_width_all(8 if current else 4)
	frame.add_theme_stylebox_override("panel", fs)
	return frame


## Deckt die vier Ecken mit der Seitenfarbe ab, damit ein Bild rund aussieht.
func _round_corners(pic: Control, r: float) -> void:
	for k in 4:
		var corner := pic.size * Vector2([0, 1, 1, 0][k], [0, 0, 1, 1][k])
		var inward := Vector2([1, -1, -1, 1][k], [1, 1, -1, -1][k])
		var pts := PackedVector2Array([corner])
		for i in 9:
			var a := PI / 2.0 * i / 8.0
			pts.append(corner + inward * r * (Vector2.ONE - Vector2(cos(a), sin(a))))
		pic.draw_colored_polygon(pts, PAGE_COLOR)


func _open_world(w: int) -> void:
	_play(SND_TAP)
	var m := _menu_page("Welt %d: %s" % [w + 1, _world_name(w)], _open_worlds)
	var stars := StarRow.new()
	stars.count = _world_stars(w)
	stars.position = Vector2(260, 125)
	stars.size = Vector2(200, 44)
	m.add_child(stars)
	var grid := GridContainer.new()
	grid.columns = 5
	grid.position = Vector2(35, 200)
	grid.add_theme_constant_override("h_separation", 20)
	grid.add_theme_constant_override("v_separation", 20)
	m.add_child(grid)
	for i in _world_range(w):
		var b := _make_button(str(i + 1), Vector2.ZERO, Vector2(114, 114))
		b.custom_minimum_size = Vector2(114, 114)
		if _done.has(i):
			_make_green(b)
		if i == level_index:
			b.add_theme_color_override("font_color", Color(0.85, 0.1, 0.25))
		b.pressed.connect(_pick_level.bind(i))
		grid.add_child(b)
	m.add_child(_giant_button(w, grid.position + Vector2(268, 134 * (_world_range(w).size() / 5))))
	var pic := Welten.picture(Welten.of_world(w), Vector2(650, 170), 520, 62)
	pic.position = Vector2(35, 885)
	_add_progress(pic, w, 62.0)
	pic.add_child(_round_frame(pic.size, false))
	m.add_child(pic)
	var legend := _make_label(28, Color(0.3, 0.4, 0.6), Color.WHITE, 6)
	legend.text = "Grün = geschafft"
	legend.position = Vector2(0, 1072)
	legend.size = Vector2(FIELD.x, 50)
	legend.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	m.add_child(legend)
	var back := _make_button("Alle Welten", Vector2(200, 1150), Vector2(320, 90))
	back.pressed.connect(_open_worlds)
	m.add_child(back)


## Knopf geschafft: gruen
func _make_green(b: Button) -> void:
	for s2 in ["normal", "hover", "focus", "pressed"]:
		var sb := (b.get_theme_stylebox(s2) as StyleBoxFlat).duplicate() as StyleBoxFlat
		sb.bg_color = Color(0.55, 0.85, 0.4) if s2 != "pressed" else Color(0.45, 0.75, 0.32)
		sb.border_color = Color(0.3, 0.6, 0.2)
		b.add_theme_stylebox_override(s2, sb)
	for c in ["font_color", "font_hover_color", "font_pressed_color"]:
		b.add_theme_color_override(c, Color(0.12, 0.32, 0.08))


## Knopf zum Riesen der Welt, so breit wie drei Level-Knoepfe. Ist er besiegt,
## steht dort die gruene Kugel mit seiner Krone.
func _giant_button(w: int, at: Vector2) -> Button:
	var i := _first_giant() + w
	var b := _make_button("", at, Vector2(382, 114))
	b.pressed.connect(_pick_level.bind(i))
	if not _done.has(i):
		var giant := Riese.Portrait.new()
		giant.r = 43.0
		giant.position = Vector2(176, 62)
		b.add_child(giant)
		return b
	_make_green(b)
	var ball := Sprite2D.new()
	ball.texture = KulliScript.SKINS["green"]
	ball.scale = Vector2.ONE * 0.56
	ball.position = Vector2(191, 68)
	b.add_child(ball)
	var face := KulliScript.Gesicht.new()
	face.skin = "green"
	face.emote("juhu", INF)
	ball.add_child(face)
	var crown := Huete.new()
	crown.kind = "krone"
	ball.add_child(crown)
	return b


func _pick_level(i: int) -> void:
	_close_menu()
	_load_level(i)


## Reihe von 1 bis 5 Sternen fuer die Schwierigkeit
class StarRow extends Control:
	var count := 1

	func _draw() -> void:
		var r := 18.0
		for k in 5:
			var c := Vector2(20 + k * 40, size.y / 2.0)
			var pts := PackedVector2Array()
			for j in 10:
				var rr := r if j % 2 == 0 else r * 0.45
				var a := -PI / 2.0 + j * PI / 5.0
				pts.append(c + Vector2(cos(a), sin(a)) * rr)
			var outline := pts.duplicate()
			outline.append(pts[0])
			draw_colored_polygon(pts, Color(1.0, 0.8, 0.15) if k < count else Color(1, 1, 1, 0.55))
			draw_polyline(outline, Color(0.6, 0.38, 0.05), 2.5, true)


func _on_restart() -> void:
	_play(SND_TAP)
	_reload()


## Zum Testen: ein Level zurueck
func _on_prev() -> void:
	_play(SND_TAP)
	if _special != "":
		_leave_special()
		return
	_load_level(_neighbour(level_index, -1))


func _on_next() -> void:
	_play(SND_TAP)
	if _special != "":
		_leave_special()
		return
	_load_level(_neighbour(level_index, 1))


## Zurueck aus Tageslevel oder eigenem Level: normales Level laden und dorthin
## zurueck, wo es gestartet wurde.
func _leave_special() -> void:
	var mode := _special
	_load_level(level_index)
	if _sleep and _sleep.visible:
		return # inzwischen eingeschlafen
	if mode != "eigen":
		_open_worlds()
	elif _custom_from == "kind":
		_open_own(false)
	elif not _parents_ok():
		_leave_parents()
	elif _custom_from == "editor":
		_open_editor(_custom_entry)
	else:
		_open_own(true, _custom_entry["id"])


func _restart_if_same(id: int) -> void:
	if id == _load_id:
		_reload()


func _show_win_if_same(id: int) -> void:
	if id == _load_id:
		_show_win()


func _show_win() -> void:
	_hint_label.visible = false # Platz fuer den neuen Sticker
	_unlock_label.visible = false
	_reveal.visible = false
	_reveal_label.visible = false
	_win_title.text = "Super gemacht!"
	if _card:
		_card.queue_free()
		_card = null
	if _special == "tag":
		var before_days := _days.size()
		_days[Tageslevel.today()] = true
		_unlock_label.text = "Tageslevel geschafft!\nSchon %d Tage." % _days.size()
		_unlock_label.visible = true
		for h in Huete.ALL:
			if h.get("days", 0) > before_days and h.get("days", 0) <= _days.size():
				_unlock_label.text = "Neu für deine Kugel:\n%s!" % h["name"]
	elif _special == "eigen":
		_custom_entry["done"] = true
		if _custom_from == "kind":
			_custom_entry["won"] = true
		own.save_all()
	elif _special == "":
		var before := _done.size()
		_done[level_index] = true
		if _is_giant(level_index):
			_win_title.text = "Riese besiegt!"
			if _world_of(level_index) + 1 < _world_count():
				_show_card(_world_of(level_index) + 1)
		# Neues Zubehoer freigeschaltet?
		for h in Huete.ALL:
			if h.get("days", 0) == 0 and h["need"] > before and h["need"] <= _done.size():
				_unlock_label.text = "Neu für deine Kugel:\n%s!" % h["name"]
				_unlock_label.visible = true
		# Neuer Sticker fuers Album? Er erscheint gleich hier, ohne Wegklicken.
		var now := Sticker.earned(_done.size())
		if now > Sticker.earned(before):
			_reveal.start(Sticker.tex(now - 1))
			_reveal_label.visible = true
	_save_progress()
	_win_box.visible = true
	_win_title.scale = Vector2(0.3, 0.3)
	var tw := create_tween()
	tw.tween_property(_win_title, "scale", Vector2.ONE, 0.5).set_trans(Tween.TRANS_ELASTIC).set_ease(Tween.EASE_OUT)


var _card: Button # Ansichtskarte der naechsten Welt


## Nach dem Riesen: Eine Ansichtskarte zeigt, wohin die Reise geht. Antippen
## macht dasselbe wie "Weiter".
func _show_card(w: int) -> void:
	_card = Button.new()
	var paper := StyleBoxFlat.new()
	paper.bg_color = Color.WHITE
	paper.set_corner_radius_all(14)
	paper.shadow_color = Color(0, 0, 0, 0.3)
	paper.shadow_size = 12
	paper.shadow_offset = Vector2(0, 6)
	for s2 in ["normal", "hover", "focus", "pressed"]:
		_card.add_theme_stylebox_override(s2, paper)
	_card.size = Vector2(430, 282)
	_card.position = Vector2(145, 925)
	_card.pivot_offset = _card.size * 0.5
	_card.pressed.connect(_on_next)
	var pic := Welten.picture(Welten.of_world(w), Vector2(398, 206), 440, 62)
	pic.position = Vector2(16, 16)
	_card.add_child(pic)
	var ball := Sprite2D.new()
	ball.texture = KulliScript.SKINS["green"]
	ball.scale = Vector2.ONE * 0.5
	ball.position = Vector2(199, 206 - 62 + Welten.strip_top(199) - 29)
	pic.add_child(ball)
	var face := KulliScript.Gesicht.new()
	face.skin = "green"
	face.emote("juhu", INF)
	ball.add_child(face)
	var crown := Huete.new()
	crown.kind = "krone"
	ball.add_child(crown)
	var text := _make_label(30, Color(0.2, 0.3, 0.55), Color.WHITE, 4)
	text.text = "Welt %d: %s" % [w + 1, _world_name(w)]
	text.position = Vector2(0, 226)
	text.size = Vector2(430, 50)
	text.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	text.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	_card.add_child(text)
	_win_box.add_child(_card)
	_card.scale = Vector2.ZERO
	_card.rotation = 0.5
	var tw := _card.create_tween()
	tw.tween_interval(0.8)
	tw.tween_property(_card, "scale", Vector2.ONE, 0.5).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)
	tw.parallel().tween_property(_card, "rotation", -0.05, 0.5)


# --- Trampolin (im Boden eingelassen) ----------------------------------------

const PAD_POLY := [Vector2(-64, 2), Vector2(-46, -9), Vector2(46, -9), Vector2(64, 2)]


class SpringPad extends Node2D:
	const POLY := [Vector2(-64, 2), Vector2(-46, -9), Vector2(46, -9), Vector2(64, 2)]
	var squash := 0.0

	func _process(delta: float) -> void:
		if squash > 0.0:
			squash = move_toward(squash, 0.0, delta * 3.0)
			queue_redraw()

	func _draw() -> void:
		var up := sin(squash * PI) * 26.0 # Sprungflaeche federt kurz hoch
		var top := -10.0 - up
		# Grube im Boden mit Sockel
		draw_rect(Rect2(-50, -2, 100, 22), Color(0.22, 0.2, 0.3))
		draw_rect(Rect2(-54, 16, 108, 8), Color(0.36, 0.32, 0.45))
		# Feder als Zickzack von der Grube bis zur Sprungflaeche
		var pts := PackedVector2Array()
		for i in 9:
			pts.append(Vector2(-30 if i % 2 == 0 else 30, lerpf(16.0, top + 8.0, i / 8.0)))
		draw_polyline(pts, Color(0.55, 0.55, 0.62), 7.0, true)
		draw_polyline(pts, Color(0.88, 0.88, 0.93), 3.5, true)
		# schraege Kanten, damit man draufrollt
		draw_colored_polygon(PackedVector2Array([Vector2(-64, 2), Vector2(-50, -6), Vector2(-50, 2)]), Color(0.42, 0.38, 0.52))
		draw_colored_polygon(PackedVector2Array([Vector2(64, 2), Vector2(50, -6), Vector2(50, 2)]), Color(0.42, 0.38, 0.52))
		# runde, glaenzende Sprungflaeche
		var pad := Rect2(-48, top - 4, 96, 13)
		draw_rect(pad, Color(0.85, 0.3, 0.2))
		draw_circle(Vector2(-48, top + 2.5), 6.5, Color(0.85, 0.3, 0.2))
		draw_circle(Vector2(48, top + 2.5), 6.5, Color(0.85, 0.3, 0.2))
		draw_rect(Rect2(-48, top - 4, 96, 7), Color(1.0, 0.45, 0.3))
		draw_rect(Rect2(-40, top - 3, 80, 2.5), Color(1.0, 0.8, 0.6))
		for x in [-30, 0, 30]:
			draw_circle(Vector2(x, top + 4), 2.5, Color(1.0, 0.9, 0.7))


func _add_flat_base(pos: Vector2, rot: float) -> void:
	var body := StaticBody2D.new()
	body.position = pos
	body.rotation = rot
	var cp := CollisionPolygon2D.new()
	cp.polygon = PackedVector2Array(PAD_POLY)
	body.add_child(cp)
	level_root.add_child(body)


func _add_spring(pos: Vector2, angle_deg: float, power: float) -> void:
	var rot := deg_to_rad(angle_deg)
	var normal := Vector2.UP.rotated(rot)
	var pad := SpringPad.new()
	pad.position = pos
	pad.rotation = rot
	level_root.add_child(pad)
	_add_flat_base(pos, rot)
	var area := Area2D.new()
	area.position = pos
	area.rotation = rot
	area.collision_layer = 0
	area.collision_mask = 2
	var acs := CollisionShape2D.new()
	var ars := RectangleShape2D.new()
	ars.size = Vector2(88, 26)
	acs.shape = ars
	acs.position = Vector2(0, -20)
	area.add_child(acs)
	level_root.add_child(area)
	area.body_entered.connect(func(b: Node) -> void:
		if b.has_method("launch") and not b.eaten:
			var v: Vector2 = b.linear_velocity
			var tangential := v - normal * v.dot(normal)
			b.launch(tangential * 0.6 + normal * power)
			pad.squash = 1.0
			pad.queue_redraw()
			if b.is_giant: # huepft vielleicht dauernd, darum leiser und tiefer
				_play(SND_BOING, -14.0, 0.6)
				return
			_play(SND_BOING, -3.0, randf_range(0.9, 1.1))
			_buzz(25))


# --- Portal (nur eine Richtung: hinein beim Strudel, heraus beim Ring) -------

class PortalFx extends Node2D:
	var col := Color(0.65, 0.35, 1.0)
	var is_exit := false
	var t := 0.0
	var flash := 0.0

	func _process(delta: float) -> void:
		t += delta
		flash = move_toward(flash, 0.0, delta * 2.5)
		queue_redraw()

	func _draw() -> void:
		draw_circle(Vector2.ZERO, 36.0, Color(col.r * 0.25, col.g * 0.25, col.b * 0.35, 0.9))
		draw_arc(Vector2.ZERO, 36.0, 0.0, TAU, 40, col, 4.0, true)
		for i in 6:
			# Punkte: beim Eingang nach innen gesogen, beim Ausgang nach aussen
			var ph := fmod(t * 0.8 + i / 6.0, 1.0)
			var rr := 34.0 * ((1.0 - ph) if not is_exit else ph)
			var ang := i * TAU / 6.0 + (t * 2.0 if not is_exit else -t)
			draw_circle(Vector2(cos(ang), sin(ang)) * rr, 4.0, Color(col.lightened(0.5), 1.0 - ph * 0.6))
		if not is_exit:
			for i in 2:
				var a0 := t * 3.0 + i * PI
				draw_arc(Vector2.ZERO, 22.0, a0, a0 + 2.2, 16, col.lightened(0.3), 3.0, true)
		else:
			# Pfeil nach unten: hier kommst du heraus
			draw_colored_polygon(PackedVector2Array([Vector2(-9, -6), Vector2(9, -6), Vector2(0, 8)]), Color(1, 1, 1, 0.85))
		if flash > 0.0:
			draw_circle(Vector2.ZERO, 36.0 + 20.0 * (1.0 - flash), Color(1, 1, 1, flash * 0.5))


func _add_portal(a: Vector2, b: Vector2, col: Color) -> void:
	var fx_a := PortalFx.new()
	fx_a.position = a
	fx_a.col = col
	level_root.add_child(fx_a)
	var fx_b := PortalFx.new()
	fx_b.position = b
	fx_b.col = col
	fx_b.is_exit = true
	level_root.add_child(fx_b)
	var area := Area2D.new()
	area.position = a
	area.collision_layer = 0
	area.collision_mask = 2
	var cs := CollisionShape2D.new()
	var cc := CircleShape2D.new()
	cc.radius = 22.0
	cs.shape = cc
	area.add_child(cs)
	level_root.add_child(area)
	area.body_entered.connect(func(body: Node) -> void:
		if not body.has_method("teleport") or body.eaten or (body.is_giant and body.radius > Maschinen.MAX_FIT):
			return
		var now := Time.get_ticks_msec() / 1000.0
		if now < body.portal_ready_at:
			return
		body.portal_ready_at = now + 0.8
		# Am Ausgang Platz schaffen, damit die Kugel nicht im Sand steckt
		knete.dig_circle(b, body.radius + 14.0)
		fx_a.flash = 1.0
		fx_b.flash = 1.0
		_play(SND_WHOOSH, -2.0, randf_range(0.95, 1.1))
		_buzz(20)
		await get_tree().physics_frame
		await get_tree().physics_frame
		if is_instance_valid(body) and not body.eaten:
			body.teleport(_free_exit(b, body)))


## Ausgangspunkt, an dem keine andere Kugel sitzt. Steckt eine Kugel nach dem
## Portal in einer anderen, schleudert die Physik sie weit aus dem Feld.
func _free_exit(b: Vector2, body) -> Vector2:
	var tries := [Vector2.ZERO, Vector2(-1, 0), Vector2(1, 0), Vector2(0, 1), Vector2(-1, 1), Vector2(1, 1), Vector2(0, -1)]
	for step in [1.0, 2.0]:
		for d in tries:
			var p: Vector2 = b + d * (body.radius + 10.0) * step
			p.x = clampf(p.x, WALL + body.radius, FIELD.x - WALL - body.radius)
			var free := true
			for k in kullis:
				if k != body and is_instance_valid(k) and not k.eaten and k.global_position.distance_to(p) < k.radius + body.radius + 2.0:
					free = false
					break
			if free:
				if p != b:
					knete.dig_circle(p, body.radius + 14.0)
					if OS.get_cmdline_user_args().size() > 0:
						print("TEST Portal-Ausgang besetzt, ausgewichen: Level ", level_index + 1)
				return p
	return b


# --- Laser -----------------------------------------------------------------

class LaserBeam extends Node2D:
	var a := Vector2.ZERO # Kanone
	var b := Vector2.ZERO # Halter am Ende
	var end := Vector2.ZERO # wo der Strahl endet (Steine und Felsen blockieren)
	var on_time := 0.0 # 0 = immer an
	var off_time := 0.0
	var t := 0.0
	var move := Vector2.ZERO # wandernder Laser: so weit schwingt er hin und her
	var period := 4.0
	var base_a := Vector2.ZERO
	var base_b := Vector2.ZERO
	var _ray := PhysicsRayQueryParameters2D.new()

	func is_on() -> bool:
		if on_time <= 0.0 or off_time <= 0.0:
			return true
		return fmod(t, on_time + off_time) < on_time

	func _process(delta: float) -> void:
		t += delta
		queue_redraw()

	func _physics_process(_delta: float) -> void:
		if move != Vector2.ZERO:
			var off := move * sin(t * TAU / period)
			a = base_a + off
			b = base_b + off
		_ray.from = a
		_ray.to = b
		_ray.collision_mask = 4
		_ray.hit_from_inside = true # Felsen direkt vor der Kanone blockiert alles
		var hit := get_world_2d().direct_space_state.intersect_ray(_ray)
		end = hit["position"] if hit else b

	func _draw() -> void:
		var dir := (b - a).normalized()
		var muzzle := a + dir * 20.0
		var cycle := on_time + off_time
		var warn := false
		if on_time > 0.0 and off_time > 0.0:
			warn = fmod(t, cycle) > cycle - 0.5 # kurz vor dem Einschalten blinkt er
		if end.distance_to(a) < 20.0:
			muzzle = end
		if is_on():
			var flick := 0.85 + 0.15 * sin(t * 40.0)
			draw_line(muzzle, end, Color(1.0, 0.1, 0.2, 0.25 * flick), 22.0)
			draw_line(muzzle, end, Color(1.0, 0.15, 0.25, 0.8 * flick), 9.0)
			draw_line(muzzle, end, Color(1.0, 0.85, 0.9, flick), 3.0)
			if end.distance_to(b) > 2.0:
				draw_circle(end, 9.0 + 2.0 * sin(t * 30.0), Color(1.0, 0.7, 0.75, 0.8))
		else:
			var alpha := 0.55 if warn and fmod(t * 8.0, 1.0) < 0.5 else 0.2
			draw_dashed_line(muzzle, b, Color(1.0, 0.2, 0.3, alpha), 3.0, 10.0)
		# Pfeile zeigen die Richtung des Strahls
		var blen := muzzle.distance_to(end if is_on() else b)
		var nrm := dir.orthogonal()
		var off := fmod(t * 140.0, 60.0)
		var d := off
		while d < blen - 8.0:
			var p := muzzle + dir * d
			var ca := Color(1, 1, 1, 0.75) if is_on() else Color(1.0, 0.4, 0.5, 0.35)
			draw_polyline(PackedVector2Array([p - dir * 6.0 + nrm * 6.0, p, p - dir * 6.0 - nrm * 6.0]), ca, 2.5)
			d += 60.0
		# Kanone: grosses Gehaeuse mit Linse in Strahlrichtung
		draw_set_transform_matrix(Transform2D(dir.angle(), a))
		draw_rect(Rect2(-16, -17, 30, 34), Color(0.28, 0.28, 0.36))
		draw_rect(Rect2(-16, -17, 30, 7), Color(0.48, 0.48, 0.58))
		draw_rect(Rect2(10, -9, 12, 18), Color(0.22, 0.22, 0.3))
		draw_circle(Vector2(20, 0), 6.0, Color(1.0, 0.25, 0.3) if is_on() else Color(0.45, 0.15, 0.2))
		# Halter am Ende: nur eine kleine Platte
		draw_set_transform_matrix(Transform2D(dir.angle(), b))
		draw_rect(Rect2(-2, -10, 8, 20), Color(0.35, 0.35, 0.43))
		draw_set_transform_matrix(Transform2D.IDENTITY)


# --- Dornen (fest, beruehren = verloren) --------------------------------------

class Thorns extends Node2D:
	var a := Vector2.ZERO
	var b := Vector2.ZERO

	func _draw() -> void:
		# Dornen zeigen nach links von a nach b (von a nach b am Boden = nach oben)
		var dir := (b - a).normalized()
		var up := dir.orthogonal()
		var blen := a.distance_to(b)
		var n := maxi(1, int(blen / 22.0))
		var step := blen / n
		draw_line(a, b, Color(0.3, 0.2, 0.25), 6.0)
		for i in n:
			var p0 := a + dir * (i * step)
			var p1 := p0 + dir * step
			var tip := p0 + dir * (step * 0.5) + up * 20.0
			draw_colored_polygon(PackedVector2Array([p0, tip, p1]), Color(0.62, 0.62, 0.7))
			draw_polyline(PackedVector2Array([p0, tip, p1]), Color(0.3, 0.3, 0.38), 2.0, true)
			draw_line(p0 + dir * (step * 0.5) + up * 4.0, tip - up * 3.0, Color(0.85, 0.85, 0.92), 2.0)


# --- Biene: fliegt immer zur gruenen Kugel, wird aber vom Sand aufgehalten ---

class Bee extends RigidBody2D:
	const RADIUS := 23.0
	var speed := 85.0
	var main: Node
	var fx: BeeFx
	var got_you := false

	func _ready() -> void:
		gravity_scale = 0.0
		lock_rotation = true
		can_sleep = false
		collision_layer = 2
		collision_mask = 1 | 2 | 4
		linear_damp = 0.0
		var mat := PhysicsMaterial.new()
		mat.friction = 0.2
		mat.bounce = 0.3
		physics_material_override = mat
		var cs := CollisionShape2D.new()
		var c := CircleShape2D.new()
		c.radius = RADIUS
		cs.shape = c
		add_child(cs)
		fx = BeeFx.new()
		fx.scale = Vector2.ONE * 1.28 # passend zu den groesseren Kugeln
		add_child(fx)

	func _integrate_forces(state: PhysicsDirectBodyState2D) -> void:
		var want := Vector2.ZERO
		var h = main.hero
		if not main.level_done and h != null and is_instance_valid(h) and not h.eaten:
			want = (h.global_position - global_position).normalized() * speed
		state.linear_velocity = state.linear_velocity.lerp(want, 0.05)
		fx.vel = state.linear_velocity
		fx.hunting = want != Vector2.ZERO


class BeeFx extends Node2D:
	const TEX_CALM := preload("res://assets/sprites/biene.png")
	const TEX_HUNT := preload("res://assets/sprites/biene_jagd.png")
	const TEX_WING := preload("res://assets/sprites/biene_fluegel.png")
	const BODY_PX := 62.0 # Breite des Koerperbilds am Bildschirm

	var vel := Vector2.ZERO
	var hunting := false
	var _t := randf() * TAU
	var _face := 1.0
	var _flip: Node2D
	var _body: Sprite2D
	var _wing_back: Sprite2D
	var _wing_front: Sprite2D

	func _ready() -> void:
		_flip = Node2D.new()
		add_child(_flip)
		# Reihenfolge: hinterer Fluegel, Koerper, vorderer Fluegel
		_wing_back = _make_wing(Vector2(0, -8), 0.4)
		_body = Sprite2D.new()
		_body.texture = TEX_CALM
		_body.scale = Vector2.ONE * BODY_PX / TEX_CALM.get_width()
		_flip.add_child(_body)
		_wing_front = _make_wing(Vector2(-4, -3), 0.5)

	## Der Drehpunkt des Fluegels liegt an seiner Wurzel (unten in der Mitte).
	func _make_wing(pos: Vector2, size: float) -> Sprite2D:
		var w := Sprite2D.new()
		w.texture = TEX_WING
		w.centered = false
		w.offset = Vector2(-TEX_WING.get_width() * 0.5, -TEX_WING.get_height())
		w.position = pos
		w.scale = Vector2.ONE * size
		_flip.add_child(w)
		return w

	func _process(delta: float) -> void:
		_t += delta
		position.y = sin(_t * 9.0) * 1.5
		# Blickrichtung erst bei deutlicher Bewegung wechseln, sonst zittert sie
		if absf(vel.x) > 8.0:
			_face = signf(vel.x)
		_flip.scale.x = _face
		_flip.rotation = clampf(vel.y * 0.002, -0.25, 0.25) * _face
		_body.texture = TEX_HUNT if hunting else TEX_CALM
		var flap := sin(_t * 40.0)
		_wing_back.rotation = deg_to_rad(-19.0 + 14.0 * flap)
		_wing_front.rotation = deg_to_rad(-57.0 + 20.0 * flap)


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
		# flaches Gitter, buendig mit dem Boden
		draw_colored_polygon(PackedVector2Array([Vector2(-64, 2), Vector2(-46, -9), Vector2(46, -9), Vector2(64, 2)]), Color(0.3, 0.45, 0.6))
		# Fluegel drehen sich (von der Seite gesehen)
		for i in 3:
			var ph := t * 18.0 + i * TAU / 3.0
			draw_line(Vector2(0, -5), Vector2(40.0 * cos(ph), -5), Color(0.9, 0.95, 1.0, 0.9), 5.0)
		for x in [-36, -18, 0, 18, 36]:
			draw_line(Vector2(x, -9), Vector2(x, 1), Color(0.2, 0.3, 0.42), 2.0)
		draw_line(Vector2(-46, -9), Vector2(46, -9), Color(0.55, 0.75, 0.9), 3.0)


func _add_fan(pos: Vector2, angle_deg: float, length: float, strength: float) -> void:
	var rot := deg_to_rad(angle_deg)
	var fx := FanFx.new()
	fx.position = pos
	fx.rotation = rot
	fx.length = length
	level_root.add_child(fx)
	_add_flat_base(pos, rot)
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
	const TEX_ROCK := preload("res://assets/sprites/fels.png")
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
		draw_texture_rect(TEX_ROCK, Rect2(-radius, -radius, radius * 2.0, radius * 2.0), false)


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
