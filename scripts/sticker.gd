extends RefCounted
## Sticker-Album: 8 Seiten mit je 9 Stickern. Den ersten Sticker gibt es nach
## dem ersten geschafften Level, danach alle EVERY Level einen neuen, Seite
## fuer Seite. Die Bilder (assets/stickers) baut tools/sticker.py aus
## Microsofts Fluent Emoji (MIT-Lizenz, siehe assets/LIZENZEN.txt).

const EVERY := 3
const PER_PAGE := 9
const PAGES := [
	{"name": "Bauernhof", "color": Color(0.84, 0.94, 0.74),
		"ids": ["kuh", "schwein", "huhn", "pferd", "schaf", "hund", "katze", "hase", "ente"]},
	{"name": "Obst", "color": Color(1.0, 0.93, 0.7),
		"ids": ["apfel", "banane", "erdbeere", "kirschen", "trauben", "melone", "birne", "mandarine", "ananas"]},
	{"name": "Meer", "color": Color(0.76, 0.89, 1.0),
		"ids": ["fisch", "krake", "krebs", "wal", "delfin", "schildkroete", "muschel", "kugelfisch", "robbe"]},
	{"name": "Zoo", "color": Color(1.0, 0.86, 0.7),
		"ids": ["loewe", "elefant", "giraffe", "affe", "zebra", "tiger", "baer", "panda", "pinguin"]},
	{"name": "Garten", "color": Color(1.0, 0.85, 0.9),
		"ids": ["marienkaefer", "biene", "schmetterling", "schnecke", "sonnenblume", "tulpe", "pilz", "igel", "frosch"]},
	{"name": "Fahrzeuge", "color": Color(0.85, 0.89, 0.97),
		"ids": ["auto", "lok", "flugzeug", "rakete", "traktor", "feuerwehr", "segelboot", "helikopter", "bus"]},
	{"name": "Süsses", "color": Color(0.97, 0.84, 0.96),
		"ids": ["glace", "donut", "lolli", "cupcake", "guetzli", "torte", "schokolade", "bonbon", "pfannkuchen"]},
	{"name": "Fest und Himmel", "color": Color(0.87, 0.85, 1.0),
		"ids": ["sonne", "mond", "stern", "regenbogen", "ballon", "geschenk", "christbaum", "schneemann", "konfetti"]},
]


static func total() -> int:
	return PAGES.size() * PER_PAGE


## So viele Sticker gehoeren zu so vielen geschafften Levels.
static func earned(done: int) -> int:
	if done <= 0:
		return 0
	return mini(total(), 1 + (done - 1) / EVERY)


static func id_at(i: int) -> String:
	return PAGES[i / PER_PAGE]["ids"][i % PER_PAGE]


static func tex(i: int) -> Texture2D:
	return load("res://assets/stickers/%s.png" % id_at(i))
