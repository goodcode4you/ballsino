extends RefCounted
## Neue, schwierigere Levels mit Bomben, Ziegelmauern, Loechern im Boden,
## Blasen und Karussell (Vorbild: Hungry Balls). Gleiches Format wie levels.gd.
## Zusaetzliche Schluessel:
## bricks:      Ziegelmauern als Rect2, eine Bombe sprengt sie weg
## bombs:       {pos}, rollt und faellt wie eine Kugel; explodiert bei hartem Aufprall,
##              wenn ein Felsen draufprallt oder zwei Bomben sich beruehren.
##              Kugeln in der Naehe der Explosion gehen kaputt.
## floor_holes: {x, w}, Loch im Boden; wer hineinfaellt, ist weg. Ein Felsbrocken stopft es.
## bubbles:     {pos}, steigt im freien Raum auf; traegt die Kugel, die sie beruehrt, 4 Sekunden nach oben
## carousels:   {pos, r, speed, spokes, angle}, Rad mit Speichen, dreht sich langsam

const FULL := [Rect2(20, 300, 680, 940)]

const ALL := [
	# 133 Bumm!
	{
		"hint": "Felsen auf die Bombe!",
		"dough_color": Color(1, 1, 1),
		"dough": FULL,
		"stones": [
			[Vector2(380, 560), Vector2(700, 560), Vector2(700, 590), Vector2(380, 590)],
		],
		"bricks": [Rect2(240, 820, 460, 40), Rect2(240, 860, 40, 380)],
		"bombs": [{"pos": Vector2(360, 770)}],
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
		"hint": "Felsen ins Loch!",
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
		"hint": "Die Blase trägt dich!",
		"dough_color": Color(1, 1, 1),
		"dough": FULL,
		"stones": [
			[Vector2(360, 520), Vector2(700, 520), Vector2(700, 550), Vector2(360, 550)],
			[Vector2(360, 550), Vector2(390, 550), Vector2(390, 730), Vector2(360, 730)],
			[Vector2(500, 700), Vector2(700, 700), Vector2(700, 730), Vector2(500, 730)],
		],
		"bubbles": [{"pos": Vector2(445, 1000)}],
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
		"hint": "Warte aufs richtige Fach!",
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
	# 137 Kettenreaktion
	{
		"hint": "Bombe zündet Bombe!",
		"dough_color": Color(1, 1, 1),
		"dough": FULL,
		"stones": [
			[Vector2(20, 560), Vector2(200, 560), Vector2(200, 590), Vector2(20, 590)],
		],
		"bricks": [Rect2(300, 900, 400, 40), Rect2(300, 940, 40, 300)],
		"bombs": [{"pos": Vector2(250, 760)}, {"pos": Vector2(390, 840)}],
		"boulders": [{"pos": Vector2(110, 508), "r": 50.0}],
		"hero": {"pos": Vector2(560, 270), "r": 36.0},
		"greens": [
			{"pos": Vector2(560, 620), "r": 24.0},
			{"pos": Vector2(120, 1209), "r": 30.0},
			{"pos": Vector2(450, 1201), "r": 38.0},
			{"pos": Vector2(610, 1193), "r": 46.0},
		],
	},
	# 138 Zwei Loecher
	{
		"hint": "Pass auf die Löcher auf!",
		"dough_color": Color(1, 1, 1),
		"dough": FULL,
		"stones": [
			[Vector2(300, 560), Vector2(460, 560), Vector2(460, 590), Vector2(300, 590)],
		],
		"floor_holes": [{"x": 250, "w": 90}, {"x": 500, "w": 90}],
		"boulders": [{"pos": Vector2(380, 502), "r": 58.0}],
		"hero": {"pos": Vector2(150, 270), "r": 36.0},
		"greens": [
			{"pos": Vector2(130, 700), "r": 24.0},
			{"pos": Vector2(375, 1209), "r": 30.0},
			{"pos": Vector2(625, 1201), "r": 38.0},
			{"pos": Vector2(100, 1195), "r": 44.0},
		],
	},
	# 139 Blase und Bombe
	{
		"hint": "Erst hoch, dann Bumm!",
		"dough_color": Color(1, 1, 1),
		"dough": FULL,
		"stones": [
			[Vector2(20, 560), Vector2(220, 560), Vector2(220, 590), Vector2(20, 590)],
			[Vector2(360, 520), Vector2(700, 520), Vector2(700, 550), Vector2(360, 550)],
			[Vector2(360, 550), Vector2(390, 550), Vector2(390, 730), Vector2(360, 730)],
			[Vector2(500, 700), Vector2(700, 700), Vector2(700, 730), Vector2(500, 730)],
		],
		"bricks": [Rect2(20, 960, 300, 40), Rect2(280, 1000, 40, 240)],
		"bombs": [{"pos": Vector2(255, 928)}],
		"boulders": [{"pos": Vector2(120, 508), "r": 50.0}],
		"bubbles": [{"pos": Vector2(445, 1050)}],
		"hero": {"pos": Vector2(300, 270), "r": 36.0},
		"greens": [
			{"pos": Vector2(580, 1209), "r": 24.0},
			{"pos": Vector2(620, 669), "r": 30.0},
			{"pos": Vector2(90, 1201), "r": 38.0},
			{"pos": Vector2(200, 1193), "r": 46.0},
		],
	},
	# 140 Grosses Karussell
	{
		"hint": "Hol sie aus dem Karussell!",
		"dough_color": Color(1, 1, 1),
		"dough": FULL,
		"stones": [],
		"carousels": [{"pos": Vector2(360, 720), "r": 170.0, "speed": 30.0, "spokes": 6}],
		"floor_holes": [{"x": 200, "w": 90}],
		"spikes": [{"pos": Vector2(360, 610), "r": 20.0}],
		"hero": {"pos": Vector2(360, 270), "r": 36.0},
		"greens": [
			{"pos": Vector2(455, 665), "r": 22.0},
			{"pos": Vector2(265, 775), "r": 26.0},
			{"pos": Vector2(600, 1205), "r": 32.0},
			{"pos": Vector2(450, 1197), "r": 40.0},
			{"pos": Vector2(90, 1191), "r": 46.0},
		],
	},
	# 141 Zwei Blasen
	{
		"hint": "Zwei Blasen, zwei Verstecke!",
		"dough_color": Color(1, 1, 1),
		"dough": FULL,
		"stones": [
			[Vector2(360, 520), Vector2(700, 520), Vector2(700, 550), Vector2(360, 550)],
			[Vector2(360, 550), Vector2(390, 550), Vector2(390, 730), Vector2(360, 730)],
			[Vector2(500, 700), Vector2(700, 700), Vector2(700, 730), Vector2(500, 730)],
			[Vector2(20, 800), Vector2(330, 800), Vector2(330, 830), Vector2(20, 830)],
			[Vector2(300, 830), Vector2(330, 830), Vector2(330, 1000), Vector2(300, 1000)],
			[Vector2(20, 970), Vector2(190, 970), Vector2(190, 1000), Vector2(20, 1000)],
		],
		"bubbles": [{"pos": Vector2(245, 1160)}, {"pos": Vector2(445, 1100)}],
		"hero": {"pos": Vector2(400, 270), "r": 36.0},
		"greens": [
			{"pos": Vector2(560, 1211), "r": 22.0},
			{"pos": Vector2(100, 939), "r": 26.0},
			{"pos": Vector2(620, 665), "r": 34.0},
			{"pos": Vector2(150, 640), "r": 40.0},
			{"pos": Vector2(640, 1191), "r": 46.0},
		],
	},
	# 142 Drei Bomben
	{
		"hint": "Drei Bomben, ein Felsen!",
		"dough_color": Color(1, 1, 1),
		"dough": FULL,
		"stones": [
			[Vector2(480, 520), Vector2(700, 520), Vector2(700, 550), Vector2(480, 550)],
		],
		"bricks": [Rect2(20, 760, 680, 40)],
		"bombs": [{"pos": Vector2(200, 728)}, {"pos": Vector2(360, 728)}, {"pos": Vector2(500, 728)}],
		"boulders": [{"pos": Vector2(610, 468), "r": 50.0}],
		"hero": {"pos": Vector2(130, 270), "r": 36.0},
		"greens": [
			{"pos": Vector2(330, 450), "r": 24.0},
			{"pos": Vector2(300, 1209), "r": 30.0},
			{"pos": Vector2(480, 1201), "r": 38.0},
			{"pos": Vector2(630, 1193), "r": 46.0},
		],
	},
	# 143 Karussell ueber dem Loch
	{
		"hint": "Erst das Loch stopfen!",
		"dough_color": Color(1, 1, 1),
		"dough": FULL,
		"stones": [
			[Vector2(20, 520), Vector2(170, 520), Vector2(170, 550), Vector2(20, 550)],
		],
		"carousels": [{"pos": Vector2(400, 820), "r": 160.0, "speed": 25.0, "spokes": 4}],
		"floor_holes": [{"x": 400, "w": 100}],
		"boulders": [{"pos": Vector2(95, 460), "r": 60.0}],
		"spikes": [{"pos": Vector2(333, 753), "r": 20.0}],
		"hero": {"pos": Vector2(450, 270), "r": 36.0},
		"greens": [
			{"pos": Vector2(467, 753), "r": 24.0},
			{"pos": Vector2(467, 887), "r": 28.0},
			{"pos": Vector2(120, 1205), "r": 34.0},
			{"pos": Vector2(630, 1197), "r": 42.0},
		],
	},
	# 144 Alles zusammen
	{
		"hint": "Felsen, Bombe, Loch: los!",
		"dough_color": Color(1, 1, 1),
		"dough": FULL,
		"stones": [
			[Vector2(400, 560), Vector2(700, 560), Vector2(700, 590), Vector2(400, 590)],
		],
		"bricks": [Rect2(380, 900, 320, 40), Rect2(380, 940, 40, 300)],
		"bombs": [{"pos": Vector2(430, 868)}],
		"floor_holes": [{"x": 200, "w": 90}],
		"boulders": [{"pos": Vector2(650, 508), "r": 50.0}],
		"hero": {"pos": Vector2(150, 270), "r": 36.0},
		"greens": [
			{"pos": Vector2(150, 650), "r": 24.0},
			{"pos": Vector2(300, 1209), "r": 30.0},
			{"pos": Vector2(500, 1201), "r": 38.0},
			{"pos": Vector2(630, 1193), "r": 46.0},
		],
	},
	# 145 Bombe schubsen
	{
		"hint": "Schubs die Bombe runter!",
		"dough_color": Color(1, 1, 1),
		"dough": FULL,
		"stones": [[Vector2(20, 560), Vector2(260, 560), Vector2(260, 590), Vector2(20, 590)]],
		"bricks": [Rect2(240, 880, 460, 40), Rect2(240, 920, 40, 320)],
		"bombs": [{"pos": Vector2(200, 528)}],
		"hero": {"pos": Vector2(130, 270), "r": 36.0},
		"greens": [
			{"pos": Vector2(560, 500), "r": 24.0},
			{"pos": Vector2(110, 1209), "r": 30.0},
			{"pos": Vector2(420, 1201), "r": 38.0},
			{"pos": Vector2(600, 1193), "r": 46.0},
		],
	},
	# 146 Laser stopfen
	{
		"hint": "Felsen vor den Laser!",
		"dough_color": Color(1, 1, 1),
		"dough": FULL,
		"stones": [[Vector2(20, 560), Vector2(260, 560), Vector2(260, 590), Vector2(20, 590)]],
		"lasers": [{"a": Vector2(360, 1238), "b": Vector2(360, 300), "on": 0.0, "off": 0.0, "phase": 0.0}],
		"boulders": [{"pos": Vector2(190, 503), "r": 55.0}],
		"hero": {"pos": Vector2(130, 270), "r": 36.0},
		"greens": [
			{"pos": Vector2(130, 720), "r": 24.0},
			{"pos": Vector2(600, 700), "r": 30.0},
			{"pos": Vector2(600, 1201), "r": 38.0},
			{"pos": Vector2(120, 1193), "r": 46.0},
		],
	},
	# 147 Bombenregen
	{
		"hint": "Nicht die mittlere Bombe!",
		"dough_color": Color(1, 1, 1),
		"dough": FULL,
		"stones": [],
		"bricks": [Rect2(20, 1000, 250, 40), Rect2(230, 1040, 40, 200), Rect2(450, 1000, 250, 40), Rect2(450, 1040, 40, 200)],
		"bombs": [{"pos": Vector2(200, 520)}, {"pos": Vector2(360, 520)}, {"pos": Vector2(520, 520)}],
		"hero": {"pos": Vector2(90, 270), "r": 36.0},
		"greens": [
			{"pos": Vector2(360, 1209), "r": 24.0},
			{"pos": Vector2(360, 780), "r": 30.0},
			{"pos": Vector2(100, 1201), "r": 38.0},
			{"pos": Vector2(610, 1193), "r": 46.0},
		],
	},
	# 148 Blasenhoehle
	{
		"hint": "Vorsicht vor den Blasen!",
		"dough_color": Color(1, 1, 1),
		"dough": [Rect2(20, 300, 680, 300), Rect2(20, 600, 150, 640), Rect2(550, 600, 150, 640), Rect2(170, 1000, 380, 240)],
		"stones": [],
		"bubbles": [{"pos": Vector2(260, 950)}, {"pos": Vector2(460, 950)}],
		"spikes": [{"pos": Vector2(470, 978), "r": 20.0}],
		"hero": {"pos": Vector2(360, 270), "r": 36.0},
		"greens": [
			{"pos": Vector2(330, 975), "r": 24.0},
			{"pos": Vector2(95, 1209), "r": 30.0},
			{"pos": Vector2(625, 1201), "r": 38.0},
			{"pos": Vector2(360, 1193), "r": 46.0},
		],
	},
	# 149 Zwei Karussells
	{
		"hint": "Zwei Räder, zwei Richtungen!",
		"dough_color": Color(1, 1, 1),
		"dough": FULL,
		"stones": [],
		"carousels": [{"pos": Vector2(220, 700), "r": 130.0, "speed": 30.0, "spokes": 3}, {"pos": Vector2(500, 900), "r": 130.0, "speed": -30.0, "spokes": 3}],
		"spikes": [{"pos": Vector2(150, 700), "r": 18.0}, {"pos": Vector2(535, 839), "r": 18.0}],
		"hero": {"pos": Vector2(360, 270), "r": 36.0},
		"greens": [
			{"pos": Vector2(255, 761), "r": 22.0},
			{"pos": Vector2(430, 900), "r": 26.0},
			{"pos": Vector2(110, 1205), "r": 32.0},
			{"pos": Vector2(640, 1197), "r": 40.0},
		],
	},
	# 150 Drei Loecher
	{
		"hint": "Drei Löcher, zwei Felsen!",
		"dough_color": Color(1, 1, 1),
		"dough": FULL,
		"stones": [[Vector2(20, 560), Vector2(250, 560), Vector2(250, 590), Vector2(20, 590)], [Vector2(470, 560), Vector2(700, 560), Vector2(700, 590), Vector2(470, 590)]],
		"floor_holes": [{"x": 170, "w": 90}, {"x": 360, "w": 90}, {"x": 550, "w": 90}],
		"boulders": [{"pos": Vector2(140, 503), "r": 55.0}, {"pos": Vector2(580, 503), "r": 55.0}],
		"hero": {"pos": Vector2(360, 270), "r": 36.0},
		"greens": [
			{"pos": Vector2(360, 700), "r": 24.0},
			{"pos": Vector2(265, 1209), "r": 30.0},
			{"pos": Vector2(455, 1201), "r": 38.0},
			{"pos": Vector2(650, 1195), "r": 44.0},
		],
	},
	# 151 Laserfalle
	{
		"hint": "Lass die linke Bombe liegen!",
		"dough_color": Color(1, 1, 1),
		"dough": FULL,
		"stones": [],
		"lasers": [{"a": Vector2(32, 1080), "b": Vector2(688, 1080), "on": 0.0, "off": 0.0, "phase": 0.0}],
		"bricks": [Rect2(40, 1030, 40, 100), Rect2(420, 960, 280, 40), Rect2(420, 1000, 40, 240)],
		"bombs": [{"pos": Vector2(130, 880)}, {"pos": Vector2(560, 800)}],
		"hero": {"pos": Vector2(360, 270), "r": 36.0},
		"greens": [
			{"pos": Vector2(250, 600), "r": 24.0},
			{"pos": Vector2(250, 1209), "r": 30.0},
			{"pos": Vector2(510, 1201), "r": 38.0},
			{"pos": Vector2(640, 1193), "r": 46.0},
		],
	},
	# 152 Finale
	{
		"hint": "Das Finale!",
		"dough_color": Color(1, 1, 1),
		"dough": FULL,
		"stones": [[Vector2(20, 880), Vector2(200, 880), Vector2(200, 910), Vector2(20, 910)]],
		"carousels": [{"pos": Vector2(360, 600), "r": 140.0, "speed": 25.0, "spokes": 4}],
		"floor_holes": [{"x": 360, "w": 100}],
		"boulders": [{"pos": Vector2(110, 825), "r": 55.0}],
		"bricks": [Rect2(480, 980, 220, 40), Rect2(480, 1020, 40, 220)],
		"bombs": [{"pos": Vector2(600, 820)}],
		"spikes": [{"pos": Vector2(289, 671), "r": 18.0}],
		"hero": {"pos": Vector2(360, 270), "r": 36.0},
		"greens": [
			{"pos": Vector2(431, 529), "r": 22.0},
			{"pos": Vector2(230, 1209), "r": 28.0},
			{"pos": Vector2(565, 1203), "r": 36.0},
			{"pos": Vector2(650, 1195), "r": 44.0},
		],
	},
	# 153 Bombe und Biene
	{
		"hint": "Schnell, die Biene kommt!",
		"dough_color": Color(1, 1, 1),
		"dough": FULL,
		"stones": [[Vector2(20, 560), Vector2(260, 560), Vector2(260, 590), Vector2(20, 590)]],
		"bricks": [Rect2(240, 880, 460, 40), Rect2(240, 920, 40, 320)],
		"bombs": [{"pos": Vector2(200, 528)}],
		"bees": [{"pos": Vector2(620, 420), "speed": 65.0}],
		"hero": {"pos": Vector2(130, 270), "r": 36.0},
		"greens": [
			{"pos": Vector2(560, 520), "r": 24.0},
			{"pos": Vector2(110, 1209), "r": 30.0},
			{"pos": Vector2(420, 1201), "r": 38.0},
			{"pos": Vector2(600, 1193), "r": 46.0},
		],
	},
	# 154 Blase und Laser
	{
		"hint": "Warte, bis der Laser aus ist!",
		"dough_color": Color(1, 1, 1),
		"dough": FULL,
		"stones": [[Vector2(360, 520), Vector2(700, 520), Vector2(700, 550), Vector2(360, 550)], [Vector2(360, 550), Vector2(390, 550), Vector2(390, 730), Vector2(360, 730)], [Vector2(500, 700), Vector2(700, 700), Vector2(700, 730), Vector2(500, 730)]],
		"bubbles": [{"pos": Vector2(445, 1000)}],
		"lasers": [{"a": Vector2(688, 850), "b": Vector2(392, 850), "on": 1.8, "off": 1.6, "phase": 0.0}],
		"hero": {"pos": Vector2(150, 270), "r": 36.0},
		"greens": [
			{"pos": Vector2(150, 620), "r": 24.0},
			{"pos": Vector2(620, 669), "r": 30.0},
			{"pos": Vector2(220, 1205), "r": 34.0},
			{"pos": Vector2(590, 1193), "r": 46.0},
		],
	},
	# 155 Bombe ins Loch
	{
		"hint": "Mittlere Bombe ins Loch!",
		"dough_color": Color(1, 1, 1),
		"dough": FULL,
		"stones": [],
		"bricks": [Rect2(20, 1000, 250, 40), Rect2(230, 1040, 40, 200), Rect2(450, 1000, 250, 40), Rect2(450, 1040, 40, 200)],
		"bombs": [{"pos": Vector2(200, 520)}, {"pos": Vector2(360, 520)}, {"pos": Vector2(520, 520)}],
		"floor_holes": [{"x": 360, "w": 90}],
		"hero": {"pos": Vector2(90, 270), "r": 36.0},
		"greens": [
			{"pos": Vector2(360, 800), "r": 24.0},
			{"pos": Vector2(130, 700), "r": 30.0},
			{"pos": Vector2(100, 1201), "r": 38.0},
			{"pos": Vector2(610, 1193), "r": 46.0},
		],
	},
	# 156 Karussell und Laser
	{
		"hint": "Rad und Laser!",
		"dough_color": Color(1, 1, 1),
		"dough": FULL,
		"stones": [],
		"carousels": [{"pos": Vector2(360, 650), "r": 150.0, "speed": 30.0, "spokes": 4}],
		"spikes": [{"pos": Vector2(296, 586), "r": 18.0}],
		"lasers": [{"a": Vector2(32, 900), "b": Vector2(688, 900), "on": 1.8, "off": 1.6, "phase": 0.8}],
		"hero": {"pos": Vector2(360, 270), "r": 36.0},
		"greens": [
			{"pos": Vector2(424, 586), "r": 22.0},
			{"pos": Vector2(296, 714), "r": 26.0},
			{"pos": Vector2(130, 1205), "r": 32.0},
			{"pos": Vector2(600, 1197), "r": 40.0},
		],
	},
	# 157 Zwei Kammern
	{
		"hint": "Zwei Kammern!",
		"dough_color": Color(1, 1, 1),
		"dough": FULL,
		"stones": [[Vector2(20, 620), Vector2(200, 620), Vector2(200, 650), Vector2(20, 650)], [Vector2(480, 560), Vector2(700, 560), Vector2(700, 590), Vector2(480, 590)]],
		"bricks": [Rect2(20, 900, 260, 40), Rect2(240, 940, 40, 300), Rect2(440, 900, 260, 40), Rect2(440, 940, 40, 300)],
		"bombs": [{"pos": Vector2(150, 588)}, {"pos": Vector2(480, 868)}],
		"boulders": [{"pos": Vector2(620, 508), "r": 50.0}],
		"hero": {"pos": Vector2(360, 270), "r": 36.0},
		"greens": [
			{"pos": Vector2(360, 700), "r": 24.0},
			{"pos": Vector2(360, 1209), "r": 30.0},
			{"pos": Vector2(120, 1201), "r": 38.0},
			{"pos": Vector2(590, 1193), "r": 46.0},
		],
	},
	# 158 Stachelregen
	{
		"hint": "Stachelkugeln ins Loch!",
		"dough_color": Color(1, 1, 1),
		"dough": FULL,
		"stones": [[Vector2(160, 560), Vector2(560, 560), Vector2(560, 590), Vector2(160, 590)]],
		"floor_holes": [{"x": 360, "w": 100}],
		"spikes": [{"pos": Vector2(220, 540), "r": 20.0}, {"pos": Vector2(300, 540), "r": 20.0}, {"pos": Vector2(420, 540), "r": 20.0}, {"pos": Vector2(500, 540), "r": 20.0}],
		"hero": {"pos": Vector2(360, 270), "r": 36.0},
		"greens": [
			{"pos": Vector2(90, 700), "r": 24.0},
			{"pos": Vector2(100, 1209), "r": 30.0},
			{"pos": Vector2(620, 1201), "r": 38.0},
			{"pos": Vector2(620, 800), "r": 44.0},
		],
	},
	# 159 Blase, Loch und Biene
	{
		"hint": "Blase hoch, Loch meiden!",
		"dough_color": Color(1, 1, 1),
		"dough": FULL,
		"stones": [[Vector2(360, 520), Vector2(700, 520), Vector2(700, 550), Vector2(360, 550)], [Vector2(360, 550), Vector2(390, 550), Vector2(390, 730), Vector2(360, 730)], [Vector2(500, 700), Vector2(700, 700), Vector2(700, 730), Vector2(500, 730)]],
		"bubbles": [{"pos": Vector2(445, 1000)}],
		"floor_holes": [{"x": 220, "w": 90}],
		"bees": [{"pos": Vector2(620, 1000), "speed": 60.0}],
		"hero": {"pos": Vector2(150, 270), "r": 36.0},
		"greens": [
			{"pos": Vector2(150, 620), "r": 24.0},
			{"pos": Vector2(620, 669), "r": 30.0},
			{"pos": Vector2(90, 1205), "r": 34.0},
			{"pos": Vector2(590, 1193), "r": 46.0},
		],
	},
	# 160 Laserkammer
	{
		"hint": "Nur das Dach sprengen!",
		"dough_color": Color(1, 1, 1),
		"dough": FULL,
		"stones": [],
		"bricks": [Rect2(420, 960, 280, 40), Rect2(420, 1000, 40, 240)],
		"bombs": [{"pos": Vector2(620, 700)}],
		"lasers": [{"a": Vector2(32, 1100), "b": Vector2(688, 1100), "on": 1.8, "off": 1.6, "phase": 0.0}],
		"hero": {"pos": Vector2(360, 270), "r": 36.0},
		"greens": [
			{"pos": Vector2(200, 600), "r": 24.0},
			{"pos": Vector2(200, 1209), "r": 30.0},
			{"pos": Vector2(520, 1201), "r": 38.0},
			{"pos": Vector2(630, 1193), "r": 46.0},
		],
	},
	# 161 Bienenkarussell
	{
		"hint": "Rad und Biene!",
		"dough_color": Color(1, 1, 1),
		"dough": FULL,
		"stones": [],
		"carousels": [{"pos": Vector2(360, 760), "r": 170.0, "speed": 25.0, "spokes": 4}],
		"spikes": [{"pos": Vector2(289, 689), "r": 22.0}],
		"bees": [{"pos": Vector2(620, 420), "speed": 60.0}],
		"hero": {"pos": Vector2(360, 270), "r": 36.0},
		"greens": [
			{"pos": Vector2(431, 689), "r": 22.0},
			{"pos": Vector2(289, 831), "r": 28.0},
			{"pos": Vector2(120, 1205), "r": 34.0},
			{"pos": Vector2(600, 1199), "r": 40.0},
		],
	},
	# 162 Lochfeld
	{
		"hint": "Vier Löcher!",
		"dough_color": Color(1, 1, 1),
		"dough": FULL,
		"stones": [[Vector2(20, 560), Vector2(220, 560), Vector2(220, 590), Vector2(20, 590)], [Vector2(500, 560), Vector2(700, 560), Vector2(700, 590), Vector2(500, 590)]],
		"boulders": [{"pos": Vector2(120, 508), "r": 50.0}, {"pos": Vector2(600, 508), "r": 50.0}],
		"floor_holes": [{"x": 150, "w": 80}, {"x": 300, "w": 80}, {"x": 450, "w": 80}, {"x": 600, "w": 80}],
		"hero": {"pos": Vector2(360, 270), "r": 36.0},
		"greens": [
			{"pos": Vector2(360, 700), "r": 24.0},
			{"pos": Vector2(670, 1211), "r": 28.0},
			{"pos": Vector2(375, 1209), "r": 30.0},
			{"pos": Vector2(130, 900), "r": 38.0},
			{"pos": Vector2(560, 850), "r": 46.0},
		],
	},
	# 163 Bombentreppe
	{
		"hint": "Felsen, Bombe, Bumm!",
		"dough_color": Color(1, 1, 1),
		"dough": FULL,
		"stones": [[Vector2(20, 560), Vector2(220, 560), Vector2(220, 590), Vector2(20, 590)], [Vector2(240, 700), Vector2(440, 700), Vector2(440, 730), Vector2(240, 730)], [Vector2(460, 840), Vector2(700, 840), Vector2(700, 870), Vector2(460, 870)]],
		"bricks": [Rect2(20, 1000, 680, 40)],
		"bombs": [{"pos": Vector2(340, 668)}, {"pos": Vector2(580, 808)}],
		"boulders": [{"pos": Vector2(120, 508), "r": 50.0}],
		"hero": {"pos": Vector2(360, 270), "r": 36.0},
		"greens": [
			{"pos": Vector2(600, 500), "r": 24.0},
			{"pos": Vector2(150, 1209), "r": 30.0},
			{"pos": Vector2(360, 1201), "r": 38.0},
			{"pos": Vector2(600, 1193), "r": 46.0},
		],
	},
	# 164 Grosses Finale
	{
		"hint": "Alles auf einmal!",
		"dough_color": Color(1, 1, 1),
		"dough": FULL,
		"stones": [[Vector2(460, 520), Vector2(700, 520), Vector2(700, 550), Vector2(460, 550)], [Vector2(460, 550), Vector2(490, 550), Vector2(490, 730), Vector2(460, 730)], [Vector2(580, 700), Vector2(700, 700), Vector2(700, 730), Vector2(580, 730)]],
		"bricks": [Rect2(20, 1060, 240, 40), Rect2(220, 1100, 40, 140)],
		"bombs": [{"pos": Vector2(140, 860)}],
		"bubbles": [{"pos": Vector2(535, 1000)}],
		"carousels": [{"pos": Vector2(230, 650), "r": 130.0, "speed": 25.0, "spokes": 3}],
		"floor_holes": [{"x": 360, "w": 90}],
		"spikes": [{"pos": Vector2(160, 650), "r": 18.0}],
		"hero": {"pos": Vector2(360, 270), "r": 36.0},
		"greens": [
			{"pos": Vector2(265, 711), "r": 22.0},
			{"pos": Vector2(640, 669), "r": 28.0},
			{"pos": Vector2(600, 1205), "r": 34.0},
			{"pos": Vector2(100, 1199), "r": 40.0},
			{"pos": Vector2(460, 1193), "r": 46.0},
		],
	},
]
