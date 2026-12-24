extends SceneTree
## Prueft den Level-Code (scripts/levelcode.gd):
##   godot --headless --path . -s res://tools/test_levelcode.gd
## 1. Jedes eingebaute Level muss nach Verpacken und Auspacken gleich sein.
## 2. Ein alter, fest eingetragener Code muss fuer immer lesbar bleiben.
## 3. Kaputte, abgeschnittene oder fremde Texte duerfen nie ein Level ergeben.

const Code := preload("res://scripts/levelcode.gd")

## Beispiel mit jedem Bauteil des Editors. ALT nie aendern: so sehen Codes aus,
## die schon verschickt wurden.
const BEISPIEL := {
	"look": 3, "dough": [Rect2(20, 300, 680, 940)],
	"hero": {"pos": Vector2(360, 270), "r": 36.0},
	"greens": [{"pos": Vector2(200, 700), "r": 22.0}, {"pos": Vector2(500, 900), "r": 32.0}, {"pos": Vector2(350, 1150), "r": 46.0}],
	"stones": [[Vector2(100, 800), Vector2(400, 800), Vector2(400, 840), Vector2(100, 840)]],
	"ice": [[Vector2(300, 1000), Vector2(600, 1000), Vector2(600, 1030), Vector2(300, 1030)]],
	"spikes": [{"pos": Vector2(620, 500), "r": 16.0}],
	"lasers": [{"a": Vector2(40, 600), "b": Vector2(300, 620), "on": 1.5, "off": 1.5, "phase": 0.0}],
	"bees": [{"pos": Vector2(480, 480), "speed": 80.0}],
	"boulders": [{"pos": Vector2(120, 420), "r": 46.0}],
	"magnets": [{"pos": Vector2(600, 700), "r": 230.0, "strength": 650.0}],
	"cannons": [{"pos": Vector2(90, 1180), "angle": 40.0, "power": 1000.0}],
}
const ALT := "BLSN4IdODCUdk32va2HXspGsCf1nJ4Aj13Wa06CZ84i1G23InyXB0F11cGhmVHmYhqVeC6R3w10GeImbYR00K5u3m0m8y3I1mPOLu40Yr9m0"

var _bad := 0


func _init() -> void:
	var all: Array = []
	for f in ["levels", "levels_hard", "levels_neu", "levels_500", "levels_600"]:
		all += load("res://scripts/%s.gd" % f).ALL
	var longest := 0
	for i in all.size():
		var code := Code.encode(all[i], "Level %d" % (i + 1))
		longest = maxi(longest, code.length())
		var res := Code.decode("Hallo!\n" + code + "\nLiebe Grüsse")
		if res.has("error"):
			_fail("Level %d: %s" % [i + 1, res["error"]])
		elif res["name"] != "Level %d" % (i + 1):
			_fail("Level %d: Name %s" % [i + 1, res["name"]])
		else:
			var diff := _compare(all[i], res["level"])
			if diff != "":
				_fail("Level %d: %s" % [i + 1, diff])
	print("%d Levels verpackt, laengster Code %d Zeichen" % [all.size(), longest])

	var code := Code.encode(BEISPIEL, "Opas Höhle ★")
	print("Beispiel: %d Zeichen\n%s" % [code.length(), code])
	for c in [code, ALT]:
		if c == "":
			continue
		var res := Code.decode(c)
		if res.get("name", "") != "Opas Höhle ★" or _compare(BEISPIEL, res.get("level", {})) != "":
			_fail("Beispiel nicht lesbar: %s %s" % [res.get("error", ""), c])
	if ALT != "" and code != ALT:
		_fail("Der Code sieht anders aus als frueher")

	# Leerzeichen und Umbrueche mittendrin stoeren nicht
	var torn := ""
	for i in code.length():
		torn += code[i] + ("\n" if i % 20 == 19 else "")
	if Code.decode(torn).has("error"):
		_fail("Code mit Umbruechen nicht lesbar")
	# Kaputt: abgeschnitten, ein Zeichen anders, vertauscht
	var rng := RandomNumberGenerator.new()
	rng.seed = 7
	for cut in range(5, code.length()):
		if not Code.decode(code.left(cut)).has("error"):
			_fail("Abgeschnitten nach %d Zeichen trotzdem gelesen" % cut)
	for k in 2000:
		var at := rng.randi_range(4, code.length() - 1)
		var ch := Code.ZEICHEN[rng.randi_range(0, 61)]
		if ch == code[at]:
			continue
		var wrong := code.left(at) + ch + code.substr(at + 1)
		var res := Code.decode(wrong)
		if not res.has("error") and _compare(BEISPIEL, res["level"]) != "":
			_fail("Falsches Zeichen an Stelle %d nicht bemerkt" % at)
	# Zufallstext
	for k in 3000:
		var junk := Code.PREFIX
		for j in rng.randi_range(0, 200):
			junk += Code.ZEICHEN[rng.randi_range(0, 61)]
		if not Code.decode(junk).has("error"):
			_fail("Zufallstext als Level gelesen: " + junk)
	# Zufaelliger Inhalt mit gueltiger Pruefsumme: darf nie abstuerzen
	var sound := 0
	for k in 3000:
		var body := PackedByteArray()
		for j in rng.randi_range(1, 120):
			body.append(rng.randi_range(0, 255))
		var res := Code._read_body(body)
		if res.has("level"):
			sound += 1
			if not Code.is_sound(res["level"]):
				_fail("Unbrauchbares Level durchgelassen")
	for t in ["", "Ballsino", "BLSN", "BLSN ", "Hallo BLSN1", "https://example.org/BLSN"]:
		if Code.decode(t).get("error", "") != "kein":
			_fail("'%s' ergab %s" % [t, Code.decode(t)])
	print("Fertig, %d Fehler (%d Zufallsinhalte waren gueltig)" % [_bad, sound])
	quit(1 if _bad > 0 else 0)


func _fail(t: String) -> void:
	_bad += 1
	if _bad < 30:
		print("FEHLER ", t)


## Leer, wenn beide Levels gleich sind (Zahlen auf den Schritt des Codes genau).
func _compare(a: Dictionary, b: Dictionary) -> String:
	for art in [["hero", []], ["dough", []]] + Code.ARTEN:
		var key: String = art[0]
		var x = a.get(key, [])
		var y = b.get(key, [])
		if key == "hero":
			x = [x]
			y = [y]
		if x.size() != y.size():
			return "%s: %d statt %d" % [key, y.size(), x.size()]
		for i in x.size():
			if not _same(x[i], y[i]):
				return "%s[%d]: %s statt %s" % [key, i, y[i], x[i]]
	return ""


func _same(x, y) -> bool:
	if x is Dictionary:
		if x.size() != y.size():
			return false
		for k in x:
			if not y.has(k) or not _same(x[k], y[k]):
				return false
		return true
	if x is Array:
		if x.size() != y.size():
			return false
		for i in x.size():
			if not _same(x[i], y[i]):
				return false
		return true
	if x is Vector2:
		return x.distance_to(y) < 0.01
	if x is Rect2:
		return x.is_equal_approx(y)
	return absf(float(x) - float(y)) <= 0.126
