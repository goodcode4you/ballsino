extends RefCounted
## Level-Daten. Spielfeld: 720 x 1280 Pixel, oben 0 bis 140 ist fuer Knoepfe reserviert.
##
## dough:  Rechtecke, die mit Knete gefuellt werden
## stones: Polygone aus festem Stein (nicht wegwischbar), als Liste von Punkten
## kullis: Startpunkte und Farben der Kugelwesen
## mampf:  Position des hungrigen Freundes

## kullis.skin: yellow, blue, red oder green

const ALL := [
	{
		"hint": "Wisch die Knete weg!",
		"dough_color": Color(1.0, 0.7, 0.4),
		"dough": [Rect2(20, 330, 680, 670)],
		"stones": [
			[Vector2(20, 1040), Vector2(450, 1200), Vector2(450, 1240), Vector2(20, 1240)],
		],
		"kullis": [
			{"pos": Vector2(160, 285), "skin": "yellow"},
		],
		"mampf": Vector2(585, 1184),
	},
	{
		"hint": "Zwei Kullis haben Hunger!",
		"dough_color": Color(1.0, 0.6, 0.72),
		"dough": [Rect2(20, 310, 680, 600)],
		"stones": [
			[Vector2(300, 560), Vector2(420, 560), Vector2(420, 640), Vector2(300, 640)],
			[Vector2(700, 1060), Vector2(260, 1200), Vector2(260, 1240), Vector2(700, 1240)],
		],
		"kullis": [
			{"pos": Vector2(200, 268), "skin": "yellow"},
			{"pos": Vector2(540, 268), "skin": "blue"},
		],
		"mampf": Vector2(135, 1184),
	},
	{
		"hint": "Hin und her!",
		"dough_color": Color(0.72, 0.62, 1.0),
		"dough": [Rect2(20, 310, 680, 740)],
		"stones": [
			[Vector2(260, 520), Vector2(700, 600), Vector2(700, 632), Vector2(260, 552)],
			[Vector2(20, 760), Vector2(480, 840), Vector2(480, 872), Vector2(20, 792)],
			[Vector2(700, 1080), Vector2(250, 1200), Vector2(250, 1240), Vector2(700, 1240)],
		],
		"kullis": [
			{"pos": Vector2(560, 268), "skin": "red"},
		],
		"mampf": Vector2(135, 1184),
	},
]
