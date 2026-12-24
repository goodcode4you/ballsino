extends RefCounted
## Eigene und zugeschickte Levels, gespeichert in user://eigene.cfg.
## Jeder Eintrag: {"id", "name", "level", "done" (jemand hat es geschafft, also
## geht es), "won" (vom Kind geschafft), "new" (vom Kind noch nie gespielt)}.
## Neue kommen zuvorderst.

const Code := preload("res://scripts/levelcode.gd")
const PATH := "user://eigene.cfg"
const MAX := 60

var list: Array = []


func load_all() -> void:
	list = []
	var cf := ConfigFile.new()
	cf.load(PATH)
	if cf.has_section_key("levels", "liste"):
		for e in cf.get_value("levels", "liste", []):
			if e is Dictionary and e.get("level") is Dictionary and e["level"].has("hero"):
				e.merge({"id": list.size() + 1, "name": free_name(), "done": false, "won": false, "new": true})
				list.append(e)
		return
	# Bis test-74 gab es drei feste Plaetze
	for n in [3, 2, 1]:
		var l = cf.get_value("plaetze", str(n), {})
		if l is Dictionary and l.has("hero") and not is_blank(l):
			l.erase("water") # Wasser und Wolke gibt es nicht mehr
			l.erase("clouds")
			# Der alte Editor legte bei jedem Fingertipp zwei gleiche Dinge hin
			for a in Code.ARTEN:
				var once: Array = []
				for thing in l.get(a[0], []):
					if not once.has(thing):
						once.append(thing)
				if l.has(a[0]):
					l[a[0]] = once
			add(l, "Level %d" % n)


func save_all() -> void:
	var cf := ConfigFile.new()
	cf.load(PATH)
	cf.set_value("levels", "liste", list)
	save_safely(cf, PATH)


## Zuerst in eine zweite Datei schreiben und dann umbenennen: Wird das Spiel
## mitten im Speichern beendet, bleibt so der alte Stand erhalten.
static func save_safely(cf: ConfigFile, path: String) -> void:
	var tmp := path + ".neu"
	if cf.save(tmp) != OK or DirAccess.rename_absolute(tmp, path) != OK:
		cf.save(path)


static func empty_level() -> Dictionary:
	return {"hint": "Mein Level!", "dough_color": Color(1, 1, 1), "dough": [Rect2(20, 300, 680, 940)], "stones": [],
		"hero": {"pos": Vector2(360, 270), "r": 36.0}, "greens": []}


## Noch gar nichts gebaut?
static func is_blank(level: Dictionary) -> bool:
	for a in Code.ARTEN:
		if not level.get(a[0], []).is_empty():
			return false
	return true


## Spielen kann man ein Level erst mit mindestens einer roten Kugel.
static func playable(level: Dictionary) -> bool:
	return not level.get("greens", []).is_empty()


func add(level: Dictionary, title := "") -> Dictionary:
	var id := 1
	for e in list:
		id = maxi(id, int(e["id"]) + 1)
	var entry := {"id": id, "name": title if title != "" else free_name(), "level": level, "done": false, "won": false, "new": true}
	list.push_front(entry)
	return entry


## "Level 1", "Level 2" ... der erste Name, den es noch nicht gibt.
func free_name() -> String:
	var used := {}
	for e in list:
		used[e["name"]] = true
	var n := 1
	while used.has("Level %d" % n):
		n += 1
	return "Level %d" % n


func find(id: int) -> Dictionary:
	for e in list:
		if int(e["id"]) == id:
			return e
	return {}


func remove(id: int) -> void:
	list = list.filter(func(e: Dictionary) -> bool: return int(e["id"]) != id)


## Dasselbe Level (egal mit welchem Namen) schon vorhanden?
func same_as(level: Dictionary) -> Dictionary:
	var code := Code.encode(level)
	for e in list:
		if Code.encode(e["level"]) == code:
			return e
	return {}
