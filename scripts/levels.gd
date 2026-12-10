extends RefCounted
## Level-Daten. Spielfeld: 720 x 1280 Pixel, oben 0 bis 120 ist fuer Knoepfe reserviert.
## Innenraum: x von 20 bis 700, Boden bei y = 1240. Kulli-Radius 32.
##
## dough:  Rechtecke, die mit Sand gefuellt werden. Um Kullis und Mampf bleibt
##         automatisch Platz frei, Kullis duerfen also im Sand vergraben sein.
## stones: Polygone aus festem Stein (nicht wegwischbar), als Liste von Punkten
## kullis: Startpunkte und Aussehen (skin: yellow, blue, red, green)
## mampf:  Mitte des hungrigen Freundes; auf dem Boden ist das y = 1184,
##         auf einem Stein: Oberkante des Steins minus 56

const ALL := [
	# 1 Einstieg: einmal nach unten wischen
	{
		"hint": "Wisch den Sand weg!",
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
	# 2 Zwei Kullis, ein Stein im Weg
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
	# 3 Hin und her ueber zwei Bretter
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
	# 4 Lange Rutschbahn
	{
		"hint": "Ab auf die Rutschbahn!",
		"dough_color": Color(0.55, 0.85, 0.5),
		"dough": [Rect2(20, 310, 680, 800)],
		"stones": [
			[Vector2(20, 600), Vector2(540, 860), Vector2(540, 892), Vector2(20, 632)],
		],
		"kullis": [
			{"pos": Vector2(90, 268), "skin": "green"},
		],
		"mampf": Vector2(615, 1184),
	},
	# 5 Drei Freunde, Mampf in der Mitte
	{
		"hint": "Alle drei zu Mampf!",
		"dough_color": Color(1.0, 0.82, 0.35),
		"dough": [Rect2(20, 310, 680, 720)],
		"stones": [
			[Vector2(20, 1060), Vector2(280, 1200), Vector2(280, 1240), Vector2(20, 1240)],
			[Vector2(700, 1060), Vector2(440, 1200), Vector2(440, 1240), Vector2(700, 1240)],
		],
		"kullis": [
			{"pos": Vector2(150, 268), "skin": "yellow"},
			{"pos": Vector2(360, 268), "skin": "blue"},
			{"pos": Vector2(570, 268), "skin": "green"},
		],
		"mampf": Vector2(360, 1184),
	},
	# 6 Langer Zickzack
	{
		"hint": "Zickzack!",
		"dough_color": Color(0.5, 0.78, 1.0),
		"dough": [Rect2(20, 310, 680, 700)],
		"stones": [
			[Vector2(300, 540), Vector2(700, 480), Vector2(700, 512), Vector2(300, 572)],
			[Vector2(20, 660), Vector2(420, 720), Vector2(420, 752), Vector2(20, 692)],
			[Vector2(300, 900), Vector2(700, 840), Vector2(700, 872), Vector2(300, 932)],
			[Vector2(20, 1040), Vector2(420, 1180), Vector2(420, 1240), Vector2(20, 1240)],
		],
		"kullis": [
			{"pos": Vector2(600, 268), "skin": "red"},
		],
		"mampf": Vector2(600, 1184),
	},
	# 7 Zwei Wege, eine Mauer dazwischen
	{
		"hint": "Links und rechts!",
		"dough_color": Color(1.0, 0.6, 0.45),
		"dough": [Rect2(20, 310, 680, 720)],
		"stones": [
			[Vector2(340, 480), Vector2(380, 480), Vector2(380, 980), Vector2(340, 980)],
			[Vector2(20, 1060), Vector2(280, 1200), Vector2(280, 1240), Vector2(20, 1240)],
			[Vector2(700, 1060), Vector2(440, 1200), Vector2(440, 1240), Vector2(700, 1240)],
		],
		"kullis": [
			{"pos": Vector2(180, 268), "skin": "blue"},
			{"pos": Vector2(540, 268), "skin": "yellow"},
		],
		"mampf": Vector2(360, 1184),
	},
	# 8 Der Trichter
	{
		"hint": "Durch den Trichter!",
		"dough_color": Color(0.85, 0.6, 1.0),
		"dough": [Rect2(20, 310, 680, 720)],
		"stones": [
			[Vector2(20, 700), Vector2(320, 820), Vector2(320, 852), Vector2(20, 732)],
			[Vector2(700, 700), Vector2(400, 820), Vector2(400, 852), Vector2(700, 732)],
			[Vector2(700, 1060), Vector2(260, 1200), Vector2(260, 1240), Vector2(700, 1240)],
		],
		"kullis": [
			{"pos": Vector2(580, 268), "skin": "green"},
		],
		"mampf": Vector2(135, 1184),
	},
	# 9 Vier auf einen Streich
	{
		"hint": "Vier Kullis!",
		"dough_color": Color(1.0, 0.72, 0.5),
		"dough": [Rect2(20, 310, 680, 660)],
		"stones": [
			[Vector2(20, 1000), Vector2(560, 1200), Vector2(560, 1240), Vector2(20, 1240)],
		],
		"kullis": [
			{"pos": Vector2(110, 268), "skin": "yellow"},
			{"pos": Vector2(250, 268), "skin": "blue"},
			{"pos": Vector2(390, 268), "skin": "red"},
			{"pos": Vector2(530, 268), "skin": "green"},
		],
		"mampf": Vector2(630, 1184),
	},
	# 10 Mampf auf der Insel
	{
		"hint": "Mampf sitzt auf der Insel!",
		"dough_color": Color(0.6, 0.9, 0.75),
		"dough": [Rect2(20, 310, 680, 280)],
		"stones": [
			[Vector2(20, 600), Vector2(300, 720), Vector2(300, 752), Vector2(20, 632)],
			[Vector2(700, 600), Vector2(420, 720), Vector2(420, 752), Vector2(700, 632)],
			[Vector2(240, 900), Vector2(480, 900), Vector2(480, 950), Vector2(240, 950)],
		],
		"kullis": [
			{"pos": Vector2(100, 268), "skin": "red"},
			{"pos": Vector2(620, 268), "skin": "blue"},
		],
		"mampf": Vector2(360, 844),
	},
	# 11 Vergraben im Sand
	{
		"hint": "Grab den Kulli aus!",
		"dough_color": Color(1.0, 0.78, 0.45),
		"dough": [Rect2(20, 310, 680, 790)],
		"stones": [
			[Vector2(20, 580), Vector2(360, 640), Vector2(360, 672), Vector2(20, 612)],
			[Vector2(20, 1100), Vector2(480, 1200), Vector2(480, 1240), Vector2(20, 1240)],
		],
		"kullis": [
			{"pos": Vector2(90, 540), "skin": "yellow"},
		],
		"mampf": Vector2(605, 1184),
	},
	# 12 Finale: drei vergrabene Kullis
	{
		"hint": "Das grosse Finale!",
		"dough_color": Color(1.0, 0.62, 0.62),
		"dough": [Rect2(20, 310, 680, 740)],
		"stones": [
			[Vector2(20, 1060), Vector2(280, 1200), Vector2(280, 1240), Vector2(20, 1240)],
			[Vector2(700, 1060), Vector2(440, 1200), Vector2(440, 1240), Vector2(700, 1240)],
			[Vector2(300, 800), Vector2(420, 800), Vector2(360, 740)],
		],
		"kullis": [
			{"pos": Vector2(150, 430), "skin": "green"},
			{"pos": Vector2(360, 600), "skin": "red"},
			{"pos": Vector2(570, 430), "skin": "blue"},
		],
		"mampf": Vector2(360, 1184),
	},
]
