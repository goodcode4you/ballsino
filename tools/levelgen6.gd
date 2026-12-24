extends SceneTree
## Baukasten fuer die Levels 401-500 mit den neuen Elementen (Eis, Magnet,
## Schalter mit Tuer, Maschinen), gemischt mit bekannten Gefahren.
## Das Spielfeld wird in drei Baender geteilt; jedes Band bekommt einen
## zufaelligen Baustein. Erzeugt werden viele Kandidaten; der Loesbarkeits-
## Roboter spielt sie, und nur die, die er schafft, kommen ins Spiel.
##
## Kandidaten erzeugen:  godot --headless --path . -s res://tools/levelgen6.gd
##                       (schreibt CANDIDATES Levels nach scripts/levels_500.gd)
## Roboter:             --solve=8:400:700:30 ueber die Kandidaten
## Auswahl:              python3 tools/auswahl500.py kandidaten.gd roboter*.txt
## Tageslevel:           LEVELGEN_DAILY=n schreibt n Kandidaten fuer scripts/tageslevel.gd

const CANDIDATES := 300
const Baukasten := preload("res://scripts/baukasten.gd")
const Tageslevel := preload("res://scripts/tageslevel.gd")


func _init() -> void:
	var keep := {}
	var order: Array = []
	for part in OS.get_environment("LEVELGEN_KEEP").split(",", false):
		var kv := part.split(":")
		keep[int(kv[0])] = int(kv[1])
		order.append(int(kv[0]))
	var levels: Array = []
	var notes: Array = []
	var bk := Baukasten.new()
	# LEVELGEN_DAILY=n: stattdessen n Kandidaten fuers Tageslevel (Startwert im Kommentar)
	var daily := int(OS.get_environment("LEVELGEN_DAILY"))
	var count := daily if daily > 0 else CANDIDATES
	if daily <= 0 and OS.get_environment("LEVELGEN_N") != "":
		count = int(OS.get_environment("LEVELGEN_N"))
	# LEVELGEN_SEED: andere Startwerte (z.B. fuer Ersatzlevels)
	var base := int(OS.get_environment("LEVELGEN_SEED")) if OS.get_environment("LEVELGEN_SEED") != "" else 60000
	for c in count:
		if daily > 0:
			levels.append(bk.build(Tageslevel.seed_for(c), 1))
			notes.append("seed %d %s" % [Tageslevel.seed_for(c), ", ".join(bk.tags)])
		else:
			levels.append(bk.build(base + c * 97, c * 3 / count))
			notes.append(", ".join(bk.tags))
	var pick: Array = []
	if keep.is_empty():
		for c in count:
			pick.append(c)
	else:
		# leichtere zuerst: frueh geloest und wenig Gefahren
		order.sort_custom(func(a, b): return _difficulty(levels[a], keep[a]) < _difficulty(levels[b], keep[b]))
		pick = order
	var text := "extends RefCounted\n## Levels 401-500: neue Elemente (Eis, Magnet, Schalter mit Tuer, Maschinen).\n## Erzeugt mit tools/levelgen6.gd und vom Loesbarkeits-Roboter geprueft:\n## Jedes Level hier hat er mindestens einmal geschafft. Nicht von Hand aendern.\n\nconst ALL := [\n"
	var n := 401
	for c in pick:
		text += "\t# %d (Kandidat %d: %s)\n\t%s,\n" % [n, c, notes[c], var_to_str(levels[c]).replace("\n", "\n\t")]
		n += 1
	text += "]\n"
	var f := FileAccess.open("res://scripts/levels_500.gd", FileAccess.WRITE)
	f.store_string(text)
	f.close()
	print("levelgen6 fertig: ", pick.size(), " Levels")
	quit()


func _difficulty(lv: Dictionary, attempt: int) -> float:
	var hz := 0
	for k in ["spikes", "bees", "lasers", "magnets", "ice", "switches", "bombs", "boulders", "belts", "seesaws", "cannons", "lifts"]:
		hz += lv.get(k, []).size()
	return attempt * 3.0 + hz + lv["greens"].size() * 0.5


