extends RefCounted
## Neue, schwierigere Levels mit Bomben, Ziegelmauern, Loechern im Boden,
## Blasen und Karussell (Vorbild: Hungry Balls). Gleiches Format wie levels.gd.
## Zusaetzliche Schluessel:
## bricks:      Ziegelmauern als Rect2, eine Bombe sprengt sie weg
## bombs:       {pos}, explodiert bei Beruehrung durch Kugel, Felsbrocken oder Stachelkugel
## floor_holes: {x, w}, Loch im Boden; wer hineinfaellt, ist weg. Ein Felsbrocken stopft es.
## bubbles:     {pos}, traegt die Kugel, die sie beruehrt, 4 Sekunden nach oben
## carousels:   {pos, r, speed, spokes, angle}, Rad mit Speichen, dreht sich langsam

const FULL := [Rect2(20, 300, 680, 940)]

const ALL := [
	# 133 Bumm!
	{
		"hint": "Lass den Felsen auf die Bombe fallen! Aber bleib weg.",
		"dough_color": Color(1, 1, 1),
		"dough": FULL,
		"stones": [
			[Vector2(380, 560), Vector2(700, 560), Vector2(700, 590), Vector2(380, 590)],
		],
		"bricks": [Rect2(240, 820, 460, 40), Rect2(240, 860, 40, 380)],
		"bombs": [{"pos": Vector2(410, 770)}],
		"boulders": [{"pos": Vector2(600, 508), "r": 50.0}],
		"hero": {"pos": Vector2(150, 270), "r": 36.0},
		"greens": [
			{"pos": Vector2(150, 520), "r": 24.0},
			{"pos": Vector2(130, 1209), "r": 30.0},
			{"pos": Vector2(420, 1201), "r": 38.0},
			{"pos": Vector2(600, 1193), "r": 46.0},
		],
	},
	# 134 Loch im Boden
	{
		"hint": "Stopf das Loch mit dem Felsen!",
		"dough_color": Color(1, 1, 1),
		"dough": FULL,
		"stones": [
			[Vector2(110, 560), Vector2(300, 560), Vector2(300, 590), Vector2(110, 590)],
		],
		"floor_holes": [{"x": 360, "w": 110}],
		"boulders": [{"pos": Vector2(205, 497), "r": 62.0}],
		"hero": {"pos": Vector2(560, 270), "r": 36.0},
		"greens": [
			{"pos": Vector2(550, 700), "r": 26.0},
			{"pos": Vector2(610, 1209), "r": 30.0},
			{"pos": Vector2(120, 1199), "r": 40.0},
		],
	},
	# 135 Blasen
	{
		"hint": "Die Blase trägt dich nach oben!",
		"dough_color": Color(1, 1, 1),
		"dough": FULL,
		"stones": [
			[Vector2(360, 520), Vector2(700, 520), Vector2(700, 550), Vector2(360, 550)],
			[Vector2(360, 550), Vector2(390, 550), Vector2(390, 730), Vector2(360, 730)],
			[Vector2(480, 700), Vector2(700, 700), Vector2(700, 730), Vector2(480, 730)],
		],
		"bubbles": [{"pos": Vector2(435, 1000)}],
		"hero": {"pos": Vector2(150, 270), "r": 36.0},
		"greens": [
			{"pos": Vector2(150, 620), "r": 24.0},
			{"pos": Vector2(620, 669), "r": 30.0},
			{"pos": Vector2(220, 1205), "r": 34.0},
			{"pos": Vector2(590, 1193), "r": 46.0},
		],
	},
	# 136 Karussell
	{
		"hint": "Warte, bis das richtige Fach oben ist!",
		"dough_color": Color(1, 1, 1),
		"dough": FULL,
		"stones": [],
		"carousels": [{"pos": Vector2(360, 760), "r": 170.0, "speed": 25.0, "spokes": 4}],
		"spikes": [{"pos": Vector2(289, 689), "r": 22.0}],
		"hero": {"pos": Vector2(360, 270), "r": 36.0},
		"greens": [
			{"pos": Vector2(431, 689), "r": 22.0},
			{"pos": Vector2(289, 831), "r": 28.0},
			{"pos": Vector2(120, 1205), "r": 34.0},
			{"pos": Vector2(600, 1199), "r": 40.0},
		],
	},
]
