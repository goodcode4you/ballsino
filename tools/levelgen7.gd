extends SceneTree
## Baukasten fuer die Levels ab 501 mit den Maschinen (Foerderband, Kanone,
## Wippe, Aufzug). Erzeugt werden viele Kandidaten; der Loesbarkeits-Roboter
## spielt sie, und nur die, die er schafft, kommen ins Spiel.
##
## Kandidaten erzeugen:  godot --headless --path . -s res://tools/levelgen7.gd
##                       (schreibt LEVELGEN_N Kandidaten nach scripts/levels_600.gd)
## Roboter:             --solve=6:500:800:30 ueber die Kandidaten
## Auswahl:              python3 tools/auswahl600.py kandidaten.gd roboter*.txt

const Baukasten := preload("res://scripts/baukasten.gd")


func _init() -> void:
	var count := int(OS.get_environment("LEVELGEN_N")) if OS.get_environment("LEVELGEN_N") != "" else 240
	var first := int(OS.get_environment("LEVELGEN_FIRST")) if OS.get_environment("LEVELGEN_FIRST") != "" else 0
	var bk := Baukasten.new()
	bk.new_mods = ["belt", "cannon", "seesaw", "lift"]
	bk.old_mods = ["shelves", "spikes", "laser", "bee", "shelves"]
	bk.new_chance = 0.4
	var text := "extends RefCounted\n## Levels ab 501: Maschinen (Foerderband, Kanone, Wippe, Aufzug).\n## Erzeugt mit tools/levelgen7.gd und vom Loesbarkeits-Roboter geprueft:\n## Jedes Level hier hat er mindestens einmal geschafft. Nicht von Hand aendern.\n\nconst ALL := [\n"
	for c in range(first, first + count):
		var lv: Dictionary = bk.build(80000 + c * 101, c * 3 / maxi(count, 1) % 3)
		text += "\t# %d (Kandidat %d: %s)\n\t%s,\n" % [501 + c - first, c, ", ".join(bk.tags), var_to_str(lv).replace("\n", "\n\t")]
	text += "]\n"
	var f := FileAccess.open("res://scripts/levels_600.gd", FileAccess.WRITE)
	f.store_string(text)
	f.close()
	print("levelgen7 fertig: ", count, " Kandidaten")
	quit()
