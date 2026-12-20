extends RefCounted
## Level-Daten. Spielfeld: 720 x 1280 Pixel, oben 0 bis 120 ist fuer Knoepfe reserviert.
## Innenraum: x von 20 bis 700, Boden bei y = 1240.
##
## Spielprinzip: Die gruene Kugel (hero) frisst rote Kugeln, die kleiner sind,
## und waechst dabei (Start meist r = 36; neuer Radius = Wurzel aus r^2 + 0.7 * g^2).
## Gleich grosse oder groessere Rote fressen die gruene Kugel.
## Ohne Kippen rollt die Kugel nur nach unten: kleinere Rote liegen deshalb
## weiter oben, die grossen weiter unten. Mit Kippen des Handys geht es auch
## seitwaerts und leicht bergauf. Ziel: alle Roten fressen.
## (Der Schluessel "greens" heisst aus historischen Gruenden noch so.)
##
## dough:  Rechtecke, die mit Sand gefuellt werden. Um alle Kugeln bleibt
##         automatisch ein Hohlraum frei.
## stones: Polygone aus festem Stein (nicht wegwischbar)
## Optional:
## springs: Trampoline {pos, angle (Grad, 0 = nach oben), power}
## portals: Portale {a, b}, nur in eine Richtung: hinein bei a, heraus bei b
## lasers:  {a, b, on, off, phase}, on/off in Sekunden (0 = immer an); beruehren = verloren
## bees:    {pos, sight, speed}, jagen die gruene Kugel in der Naehe; beruehren = verloren
## fans:     Ventilatoren {pos, angle, length, strength}, blasen Kugeln weg
## boulders: Felsbrocken {pos, r}, rollen und schieben sich, blockieren Laser
## spikes:   Stachelkugeln {pos, r}, rollen wie die Kugeln; beruehren = verloren
## thorns:   feste Dornen {a, b}, Spitzen zeigen links von a nach b (a links, b rechts = nach oben)

const FULL := [Rect2(20, 300, 680, 940)]

const ALL := [
	# 1 Erster Happen
	{
		"hint": "Wisch zur roten Kugel!",
		"dough_color": Color(1.0, 0.7, 0.4),
		"dough": FULL,
		"stones": [],
		"hero": {"pos": Vector2(360, 270), "r": 36.0},
		"greens": [
			{"pos": Vector2(360, 900), "r": 24.0},
		],
	},
	# 2 Erst klein, dann gross
	{
		"hint": "Erst die Kleine!",
		"dough_color": Color(1.0, 0.6, 0.72),
		"dough": FULL,
		"stones": [],
		"hero": {"pos": Vector2(360, 270), "r": 36.0},
		"greens": [
			{"pos": Vector2(170, 640), "r": 27.0},
			{"pos": Vector2(530, 1000), "r": 39.0},
		],
	},
	# 3 Nicht direkt nach unten!
	{
		"hint": "Nicht gleich nach unten!",
		"dough_color": Color(0.72, 0.62, 1.0),
		"dough": FULL,
		"stones": [],
		"hero": {"pos": Vector2(360, 270), "r": 36.0},
		"greens": [
			{"pos": Vector2(150, 560), "r": 24.0},
			{"pos": Vector2(570, 800), "r": 30.0},
			{"pos": Vector2(360, 1110), "r": 45.0},
		],
	},
	# 4 Treppe
	{
		"hint": "Schritt für Schritt!",
		"dough_color": Color(0.55, 0.85, 0.5),
		"dough": FULL,
		"stones": [],
		"hero": {"pos": Vector2(520, 270), "r": 36.0},
		"greens": [
			{"pos": Vector2(200, 520), "r": 21.0},
			{"pos": Vector2(520, 690), "r": 27.0},
			{"pos": Vector2(200, 870), "r": 33.0},
			{"pos": Vector2(520, 1070), "r": 42.0},
		],
	},
	# 5 Stein im Weg
	{
		"hint": "Um den Stein herum!",
		"dough_color": Color(1.0, 0.82, 0.35),
		"dough": FULL,
		"stones": [
			[Vector2(280, 420), Vector2(440, 420), Vector2(440, 500), Vector2(280, 500)],
			[Vector2(300, 960), Vector2(700, 900), Vector2(700, 932), Vector2(300, 992)],
		],
		"hero": {"pos": Vector2(360, 374), "r": 36.0},
		"greens": [
			{"pos": Vector2(120, 650), "r": 27.0},
			{"pos": Vector2(580, 820), "r": 39.0},
			{"pos": Vector2(200, 1150), "r": 51.0},
		],
	},
	# 6 Links, rechts, links
	{
		"hint": "Wer ist kleiner?",
		"dough_color": Color(0.5, 0.78, 1.0),
		"dough": FULL,
		"stones": [],
		"hero": {"pos": Vector2(360, 270), "r": 36.0},
		"greens": [
			{"pos": Vector2(130, 520), "r": 24.0},
			{"pos": Vector2(590, 700), "r": 27.0},
			{"pos": Vector2(130, 900), "r": 36.0},
			{"pos": Vector2(300, 1050), "r": 54.0},
			{"pos": Vector2(590, 1179), "r": 60.0},
		],
	},
	# 7 Rutschbahn
	{
		"hint": "Ab auf die Rutschbahn!",
		"dough_color": Color(1.0, 0.6, 0.45),
		"dough": FULL,
		"stones": [
			[Vector2(20, 520), Vector2(480, 680), Vector2(480, 712), Vector2(20, 552)],
		],
		"hero": {"pos": Vector2(110, 270), "r": 36.0},
		"greens": [
			{"pos": Vector2(600, 820), "r": 27.0},
			{"pos": Vector2(200, 1150), "r": 39.0},
		],
	},
	# 8 Finale
	{
		"hint": "Das grosse Finale!",
		"dough_color": Color(1.0, 0.62, 0.62),
		"dough": FULL,
		"stones": [
			[Vector2(300, 640), Vector2(420, 640), Vector2(420, 700), Vector2(300, 700)],
		],
		"hero": {"pos": Vector2(360, 270), "r": 36.0},
		"greens": [
			{"pos": Vector2(560, 450), "r": 21.0},
			{"pos": Vector2(160, 600), "r": 24.0},
			{"pos": Vector2(560, 800), "r": 33.0},
			{"pos": Vector2(160, 1000), "r": 42.0},
			{"pos": Vector2(520, 1180), "r": 51.0},
		],
	},
	# 9 Kippen
	{
		"hint": "Kipp das Handy, dann rollt die Kugel!",
		"dough_color": Color(0.75, 0.85, 1.0),
		"dough": FULL,
		"stones": [
			[Vector2(20, 640), Vector2(580, 640), Vector2(580, 680), Vector2(20, 680)],
			[Vector2(160, 960), Vector2(700, 960), Vector2(700, 1000), Vector2(160, 1000)],
		],
		"hero": {"pos": Vector2(110, 604), "r": 36.0},
		"greens": [
			{"pos": Vector2(300, 618), "r": 21.0},
			{"pos": Vector2(450, 612), "r": 27.0},
			{"pos": Vector2(564, 606), "r": 33.0},
			{"pos": Vector2(520, 918), "r": 42.0},
			{"pos": Vector2(340, 912), "r": 48.0},
			{"pos": Vector2(360, 1179), "r": 60.0},
		],
	},
	# 10 Bergauf
	{
		"hint": "Kipp das Handy, um bergauf zu rollen!",
		"dough_color": Color(1.0, 0.82, 0.55),
		"dough": FULL,
		"stones": [
			[Vector2(20, 1060), Vector2(360, 1180), Vector2(360, 1240), Vector2(20, 1240)],
			[Vector2(700, 1060), Vector2(360, 1180), Vector2(360, 1240), Vector2(700, 1240)],
		],
		"hero": {"pos": Vector2(360, 270), "r": 36.0},
		"greens": [
			{"pos": Vector2(123, 1069), "r": 24.0},
			{"pos": Vector2(516, 1082), "r": 39.0},
			{"pos": Vector2(645, 1031), "r": 45.0},
		],
	},
	# 11 Umweg
	{
		"hint": "Achtung! Die Mitte ist noch zu gross.",
		"dough_color": Color(0.85, 1.0, 0.7),
		"dough": FULL,
		"stones": [
		],
		"hero": {"pos": Vector2(360, 270), "r": 36.0},
		"greens": [
			{"pos": Vector2(150, 520), "r": 21.0},
			{"pos": Vector2(360, 760), "r": 39.0},
			{"pos": Vector2(150, 1000), "r": 33.0},
			{"pos": Vector2(570, 1000), "r": 30.0},
			{"pos": Vector2(360, 1190), "r": 45.0},
		],
	},
	# 12 Brett
	{
		"hint": "Rutsch runter und kipp zurück!",
		"dough_color": Color(1.0, 0.7, 0.85),
		"dough": FULL,
		"stones": [
			[Vector2(700, 560), Vector2(240, 720), Vector2(240, 752), Vector2(700, 592)],
		],
		"hero": {"pos": Vector2(600, 270), "r": 36.0},
		"greens": [
			{"pos": Vector2(120, 780), "r": 24.0},
			{"pos": Vector2(560, 960), "r": 33.0},
			{"pos": Vector2(200, 1180), "r": 45.0},
		],
	},
	# 13 Kleine Schar
	{
		"hint": "Friss zuerst die Kleinen!",
		"dough_color": Color(0.8, 0.95, 1.0),
		"dough": FULL,
		"stones": [
		],
		"hero": {"pos": Vector2(360, 270), "r": 36.0},
		"greens": [
			{"pos": Vector2(150, 480), "r": 18.0},
			{"pos": Vector2(360, 520), "r": 18.0},
			{"pos": Vector2(570, 480), "r": 18.0},
			{"pos": Vector2(150, 760), "r": 18.0},
			{"pos": Vector2(360, 800), "r": 18.0},
			{"pos": Vector2(570, 760), "r": 18.0},
			{"pos": Vector2(360, 1180), "r": 48.0},
		],
	},
	# 14 Treppe
	{
		"hint": "Hüpf die Treppe runter!",
		"dough_color": Color(1.0, 0.88, 0.6),
		"dough": FULL,
		"stones": [
			[Vector2(20, 520), Vector2(200, 520), Vector2(200, 560), Vector2(20, 560)],
			[Vector2(200, 700), Vector2(380, 700), Vector2(380, 740), Vector2(200, 740)],
			[Vector2(380, 880), Vector2(560, 880), Vector2(560, 920), Vector2(380, 920)],
			[Vector2(560, 1060), Vector2(700, 1060), Vector2(700, 1100), Vector2(560, 1100)],
		],
		"hero": {"pos": Vector2(60, 484), "r": 36.0},
		"greens": [
			{"pos": Vector2(150, 498), "r": 21.0},
			{"pos": Vector2(320, 672), "r": 27.0},
			{"pos": Vector2(500, 846), "r": 33.0},
			{"pos": Vector2(650, 1018), "r": 42.0},
			{"pos": Vector2(300, 1188), "r": 51.0},
		],
	},
	# 15 Grosser Fisch
	{
		"hint": "Werde zum grossen Fisch!",
		"dough_color": Color(0.7, 0.9, 0.95),
		"dough": FULL,
		"stones": [
		],
		"hero": {"pos": Vector2(360, 270), "r": 36.0},
		"greens": [
			{"pos": Vector2(600, 400), "r": 24.0},
			{"pos": Vector2(120, 560), "r": 30.0},
			{"pos": Vector2(600, 740), "r": 36.0},
			{"pos": Vector2(120, 920), "r": 45.0},
			{"pos": Vector2(600, 1100), "r": 54.0},
			{"pos": Vector2(200, 1173), "r": 66.0},
		],
	},
	# 16 Superfinale
	{
		"hint": "Das Superfinale!",
		"dough_color": Color(1.0, 0.75, 0.6),
		"dough": FULL,
		"stones": [
			[Vector2(300, 500), Vector2(420, 500), Vector2(420, 540), Vector2(300, 540)],
		],
		"hero": {"pos": Vector2(360, 270), "r": 36.0},
		"greens": [
			{"pos": Vector2(150, 420), "r": 18.0},
			{"pos": Vector2(570, 420), "r": 18.0},
			{"pos": Vector2(360, 620), "r": 30.0},
			{"pos": Vector2(150, 850), "r": 39.0},
			{"pos": Vector2(570, 850), "r": 39.0},
			{"pos": Vector2(360, 1179), "r": 60.0},
		],
	},
	# 17 Nicht zu frueh
	{
		"hint": "Nicht zu früh nach unten!",
		"dough_color": Color(1.0, 0.8, 0.6),
		"dough": FULL,
		"stones": [
		],
		"hero": {"pos": Vector2(360, 270), "r": 36.0},
		"greens": [
			{"pos": Vector2(130, 520), "r": 21.0},
			{"pos": Vector2(360, 560), "r": 39.0},
			{"pos": Vector2(590, 760), "r": 24.0},
			{"pos": Vector2(360, 1188), "r": 51.0},
		],
	},
	# 18 Vorsicht oben
	{
		"hint": "Die Grosse oben kommt erst zum Schluss!",
		"dough_color": Color(0.8, 0.9, 1.0),
		"dough": FULL,
		"stones": [
			[Vector2(500, 380), Vector2(700, 380), Vector2(700, 410), Vector2(500, 410)],
		],
		"hero": {"pos": Vector2(200, 270), "r": 36.0},
		"greens": [
			{"pos": Vector2(600, 333), "r": 45.0},
			{"pos": Vector2(150, 640), "r": 21.0},
			{"pos": Vector2(520, 860), "r": 27.0},
			{"pos": Vector2(200, 1100), "r": 33.0},
		],
	},
	# 19 Zickzack
	{
		"hint": "Kipp nach links, kipp nach rechts!",
		"dough_color": Color(0.9, 1.0, 0.75),
		"dough": FULL,
		"stones": [
			[Vector2(20, 560), Vector2(560, 560), Vector2(560, 600), Vector2(20, 600)],
			[Vector2(160, 820), Vector2(700, 820), Vector2(700, 860), Vector2(160, 860)],
			[Vector2(20, 1020), Vector2(560, 1020), Vector2(560, 1060), Vector2(20, 1060)],
		],
		"hero": {"pos": Vector2(100, 524), "r": 36.0},
		"greens": [
			{"pos": Vector2(400, 538), "r": 21.0},
			{"pos": Vector2(300, 792), "r": 27.0},
			{"pos": Vector2(150, 1094), "r": 33.0},
			{"pos": Vector2(600, 1197), "r": 42.0},
		],
	},
	# 20 Zwillinge
	{
		"hint": "Erst klein, dann die Zwillinge!",
		"dough_color": Color(1.0, 0.75, 0.8),
		"dough": FULL,
		"stones": [
		],
		"hero": {"pos": Vector2(360, 270), "r": 36.0},
		"greens": [
			{"pos": Vector2(360, 480), "r": 18.0},
			{"pos": Vector2(200, 760), "r": 36.0},
			{"pos": Vector2(520, 760), "r": 36.0},
			{"pos": Vector2(130, 1050), "r": 21.0},
			{"pos": Vector2(360, 1185), "r": 54.0},
		],
	},
	# 21 Labyrinth
	{
		"hint": "Find den Weg durchs Labyrinth!",
		"dough_color": Color(0.95, 0.85, 0.65),
		"dough": FULL,
		"stones": [
			[Vector2(20, 480), Vector2(520, 480), Vector2(520, 510), Vector2(20, 510)],
			[Vector2(200, 720), Vector2(700, 720), Vector2(700, 750), Vector2(200, 750)],
			[Vector2(20, 960), Vector2(520, 960), Vector2(520, 990), Vector2(20, 990)],
		],
		"hero": {"pos": Vector2(80, 270), "r": 36.0},
		"greens": [
			{"pos": Vector2(440, 458), "r": 21.0},
			{"pos": Vector2(300, 692), "r": 27.0},
			{"pos": Vector2(440, 926), "r": 33.0},
			{"pos": Vector2(600, 1194), "r": 45.0},
		],
	},
	# 22 Grosse Mitte
	{
		"hint": "Die Mitte ist die Grösste!",
		"dough_color": Color(0.8, 0.95, 0.9),
		"dough": FULL,
		"stones": [
		],
		"hero": {"pos": Vector2(360, 270), "r": 36.0},
		"greens": [
			{"pos": Vector2(130, 480), "r": 18.0},
			{"pos": Vector2(590, 480), "r": 18.0},
			{"pos": Vector2(130, 1050), "r": 18.0},
			{"pos": Vector2(590, 1050), "r": 18.0},
			{"pos": Vector2(360, 470), "r": 24.0},
			{"pos": Vector2(130, 760), "r": 30.0},
			{"pos": Vector2(590, 760), "r": 45.0},
			{"pos": Vector2(360, 760), "r": 60.0},
		],
	},
	# 23 Kugelregen
	{
		"hint": "Wer ist der Grösste?",
		"dough_color": Color(1.0, 0.85, 0.7),
		"dough": FULL,
		"stones": [
			[Vector2(260, 780), Vector2(460, 780), Vector2(460, 810), Vector2(260, 810)],
		],
		"hero": {"pos": Vector2(360, 270), "r": 36.0},
		"greens": [
			{"pos": Vector2(130, 480), "r": 21.0},
			{"pos": Vector2(590, 480), "r": 21.0},
			{"pos": Vector2(360, 640), "r": 30.0},
			{"pos": Vector2(130, 880), "r": 39.0},
			{"pos": Vector2(590, 920), "r": 51.0},
			{"pos": Vector2(300, 1176), "r": 63.0},
		],
	},
	# 24 Loch im Boden
	{
		"hint": "Fall nicht zu früh durchs Loch!",
		"dough_color": Color(0.85, 0.85, 1.0),
		"dough": FULL,
		"stones": [
			[Vector2(20, 700), Vector2(270, 700), Vector2(270, 740), Vector2(20, 740)],
			[Vector2(450, 700), Vector2(700, 700), Vector2(700, 740), Vector2(450, 740)],
		],
		"hero": {"pos": Vector2(360, 270), "r": 36.0},
		"greens": [
			{"pos": Vector2(130, 480), "r": 18.0},
			{"pos": Vector2(590, 480), "r": 24.0},
			{"pos": Vector2(160, 666), "r": 33.0},
			{"pos": Vector2(560, 666), "r": 33.0},
			{"pos": Vector2(360, 940), "r": 45.0},
			{"pos": Vector2(360, 1182), "r": 57.0},
		],
	},
	# 25 Treppe und zurueck
	{
		"hint": "Runter und mit Kippen wieder zurück!",
		"dough_color": Color(1.0, 0.9, 0.6),
		"dough": FULL,
		"stones": [
			[Vector2(500, 500), Vector2(700, 500), Vector2(700, 540), Vector2(500, 540)],
			[Vector2(320, 680), Vector2(500, 680), Vector2(500, 720), Vector2(320, 720)],
			[Vector2(182, 860), Vector2(320, 860), Vector2(320, 900), Vector2(182, 900)],
			[Vector2(20, 1040), Vector2(140, 1040), Vector2(140, 1080), Vector2(20, 1080)],
		],
		"hero": {"pos": Vector2(640, 464), "r": 36.0},
		"greens": [
			{"pos": Vector2(560, 478), "r": 21.0},
			{"pos": Vector2(380, 652), "r": 27.0},
			{"pos": Vector2(200, 824), "r": 36.0},
			{"pos": Vector2(80, 994), "r": 45.0},
			{"pos": Vector2(600, 1182), "r": 57.0},
			{"pos": Vector2(280, 1170), "r": 69.0},
		],
	},
	# 26 Wimmelbild
	{
		"hint": "So viele Kugeln!",
		"dough_color": Color(0.9, 0.8, 1.0),
		"dough": FULL,
		"stones": [
		],
		"hero": {"pos": Vector2(360, 270), "r": 36.0},
		"greens": [
			{"pos": Vector2(130, 460), "r": 18.0},
			{"pos": Vector2(590, 460), "r": 18.0},
			{"pos": Vector2(360, 560), "r": 21.0},
			{"pos": Vector2(130, 760), "r": 27.0},
			{"pos": Vector2(590, 800), "r": 36.0},
			{"pos": Vector2(130, 1060), "r": 48.0},
			{"pos": Vector2(480, 1179), "r": 60.0},
		],
	},
	# 27 Riesen
	{
		"hint": "Werde zum Riesen!",
		"dough_color": Color(0.75, 0.9, 0.8),
		"dough": FULL,
		"stones": [
		],
		"hero": {"pos": Vector2(360, 270), "r": 36.0},
		"greens": [
			{"pos": Vector2(130, 480), "r": 24.0},
			{"pos": Vector2(590, 560), "r": 30.0},
			{"pos": Vector2(130, 760), "r": 39.0},
			{"pos": Vector2(590, 880), "r": 48.0},
			{"pos": Vector2(180, 1060), "r": 60.0},
			{"pos": Vector2(520, 1164), "r": 75.0},
		],
	},
	# 28 Ueberkopf
	{
		"hint": "Pass auf, was von oben kommt!",
		"dough_color": Color(1.0, 0.78, 0.7),
		"dough": FULL,
		"stones": [
			[Vector2(20, 400), Vector2(200, 400), Vector2(200, 430), Vector2(20, 430)],
			[Vector2(520, 400), Vector2(700, 400), Vector2(700, 430), Vector2(520, 430)],
		],
		"hero": {"pos": Vector2(360, 420), "r": 36.0},
		"greens": [
			{"pos": Vector2(110, 346), "r": 54.0},
			{"pos": Vector2(610, 334), "r": 66.0},
			{"pos": Vector2(150, 700), "r": 18.0},
			{"pos": Vector2(570, 700), "r": 21.0},
			{"pos": Vector2(360, 850), "r": 24.0},
			{"pos": Vector2(150, 1050), "r": 33.0},
			{"pos": Vector2(570, 1100), "r": 42.0},
		],
	},
	# 29 Tal der Riesen
	{
		"hint": "Ganz unten wartet der Riese!",
		"dough_color": Color(0.95, 0.9, 0.7),
		"dough": FULL,
		"stones": [
			[Vector2(20, 1000), Vector2(360, 1140), Vector2(360, 1240), Vector2(20, 1240)],
			[Vector2(700, 1000), Vector2(360, 1140), Vector2(360, 1240), Vector2(700, 1240)],
		],
		"hero": {"pos": Vector2(360, 270), "r": 36.0},
		"greens": [
			{"pos": Vector2(130, 480), "r": 21.0},
			{"pos": Vector2(590, 520), "r": 27.0},
			{"pos": Vector2(360, 640), "r": 33.0},
			{"pos": Vector2(130, 860), "r": 42.0},
			{"pos": Vector2(590, 880), "r": 51.0},
			{"pos": Vector2(158, 986), "r": 63.0},
			{"pos": Vector2(367, 1049), "r": 78.0},
		],
	},
	# 30 Meister
	{
		"hint": "Du bist der Ballsino-Meister!",
		"dough_color": Color(1.0, 0.82, 0.5),
		"dough": FULL,
		"stones": [
			[Vector2(300, 800), Vector2(420, 800), Vector2(420, 840), Vector2(300, 840)],
		],
		"hero": {"pos": Vector2(360, 270), "r": 36.0},
		"greens": [
			{"pos": Vector2(130, 450), "r": 18.0},
			{"pos": Vector2(590, 450), "r": 18.0},
			{"pos": Vector2(360, 520), "r": 24.0},
			{"pos": Vector2(130, 700), "r": 30.0},
			{"pos": Vector2(590, 700), "r": 39.0},
			{"pos": Vector2(130, 950), "r": 39.0},
			{"pos": Vector2(590, 960), "r": 51.0},
			{"pos": Vector2(200, 1173), "r": 66.0},
			{"pos": Vector2(520, 1158), "r": 81.0},
		],
	},
	# 31 Erst durch die Enge
	{
		"hint": "Erst durch die Enge, dann fressen!",
		"dough_color": Color(0.8, 1.0, 0.8),
		"dough": FULL,
		"stones": [
			[Vector2(20, 560), Vector2(321, 560), Vector2(321, 600), Vector2(20, 600)],
			[Vector2(399, 560), Vector2(700, 560), Vector2(700, 600), Vector2(399, 600)],
		],
		"hero": {"pos": Vector2(360, 270), "r": 36.0},
		"greens": [
			{"pos": Vector2(240, 470), "r": 24.0},
			{"pos": Vector2(150, 800), "r": 27.0},
			{"pos": Vector2(560, 950), "r": 33.0},
			{"pos": Vector2(300, 1180), "r": 42.0},
		],
	},
	# 32 Zwei Engen
	{
		"hint": "Nicht zu dick werden vor der Enge!",
		"dough_color": Color(0.95, 0.85, 1.0),
		"dough": FULL,
		"stones": [
			[Vector2(20, 500), Vector2(147, 500), Vector2(147, 540), Vector2(20, 540)],
			[Vector2(225, 500), Vector2(700, 500), Vector2(700, 540), Vector2(225, 540)],
			[Vector2(20, 850), Vector2(506, 850), Vector2(506, 890), Vector2(20, 890)],
			[Vector2(590, 850), Vector2(700, 850), Vector2(700, 890), Vector2(590, 890)],
		],
		"hero": {"pos": Vector2(186, 270), "r": 36.0},
		"greens": [
			{"pos": Vector2(330, 430), "r": 18.0},
			{"pos": Vector2(300, 700), "r": 21.0},
			{"pos": Vector2(440, 720), "r": 24.0},
			{"pos": Vector2(600, 1000), "r": 30.0},
			{"pos": Vector2(200, 1190), "r": 42.0},
		],
	},
	# 33 Trampolin
	{
		"hint": "Hüpf aufs Trampolin!",
		"dough_color": Color(1.0, 0.85, 0.6),
		"dough": [Rect2(20, 300, 680, 300)],
		"stones": [
			[Vector2(20, 820), Vector2(220, 820), Vector2(220, 850), Vector2(20, 850)],
			[Vector2(500, 820), Vector2(700, 820), Vector2(700, 850), Vector2(500, 850)],
		],
		"hero": {"pos": Vector2(360, 270), "r": 36.0},
		"greens": [
			{"pos": Vector2(110, 798), "r": 21.0},
			{"pos": Vector2(600, 792), "r": 27.0},
			{"pos": Vector2(100, 1203), "r": 36.0},
			{"pos": Vector2(620, 1194), "r": 45.0},
		],
		"springs": [
			{"pos": Vector2(360, 1240), "angle": 0.0},
		],
	},
	# 34 Hoch hinaus
	{
		"hint": "Spring hoch zur Mitte!",
		"dough_color": Color(0.85, 0.95, 1.0),
		"dough": [Rect2(20, 300, 680, 280)],
		"stones": [
			[Vector2(260, 700), Vector2(460, 700), Vector2(460, 730), Vector2(260, 730)],
		],
		"hero": {"pos": Vector2(360, 270), "r": 36.0},
		"greens": [
			{"pos": Vector2(360, 668), "r": 30.0},
			{"pos": Vector2(90, 1218), "r": 21.0},
			{"pos": Vector2(630, 1215), "r": 24.0},
			{"pos": Vector2(360, 1197), "r": 42.0},
		],
		"springs": [
			{"pos": Vector2(200, 1240), "angle": 12.0},
			{"pos": Vector2(520, 1240), "angle": -12.0},
		],
	},
	# 35 Portal
	{
		"hint": "Spring ins Portal!",
		"dough_color": Color(0.9, 0.8, 1.0),
		"dough": FULL,
		"stones": [
			[Vector2(340, 300), Vector2(380, 300), Vector2(380, 1240), Vector2(340, 1240)],
		],
		"hero": {"pos": Vector2(130, 270), "r": 36.0},
		"greens": [
			{"pos": Vector2(130, 700), "r": 21.0},
			{"pos": Vector2(590, 700), "r": 27.0},
			{"pos": Vector2(590, 1000), "r": 33.0},
			{"pos": Vector2(480, 1197), "r": 42.0},
		],
		"portals": [
			{"a": Vector2(130, 1190), "b": Vector2(590, 420)},
		],
	},
	# 36 Portal-Kette
	{
		"hint": "Von Portal zu Portal!",
		"dough_color": Color(0.8, 0.9, 1.0),
		"dough": FULL,
		"stones": [
			[Vector2(240, 300), Vector2(260, 300), Vector2(260, 1240), Vector2(240, 1240)],
			[Vector2(460, 300), Vector2(480, 300), Vector2(480, 1240), Vector2(460, 1240)],
		],
		"hero": {"pos": Vector2(130, 270), "r": 36.0},
		"greens": [
			{"pos": Vector2(130, 700), "r": 21.0},
			{"pos": Vector2(360, 750), "r": 24.0},
			{"pos": Vector2(590, 750), "r": 30.0},
			{"pos": Vector2(590, 1200), "r": 39.0},
		],
		"portals": [
			{"a": Vector2(130, 1190), "b": Vector2(360, 400)},
			{"a": Vector2(360, 1190), "b": Vector2(590, 400)},
		],
	},
	# 37 Laser
	{
		"hint": "Nicht den Laser berühren!",
		"dough_color": Color(1.0, 0.85, 0.85),
		"dough": FULL,
		"stones": [
			[Vector2(500, 680), Vector2(540, 680), Vector2(540, 720), Vector2(500, 720)],
		],
		"hero": {"pos": Vector2(130, 270), "r": 36.0},
		"greens": [
			{"pos": Vector2(130, 560), "r": 21.0},
			{"pos": Vector2(600, 900), "r": 27.0},
			{"pos": Vector2(200, 1150), "r": 36.0},
			{"pos": Vector2(550, 1197), "r": 42.0},
		],
		"lasers": [
			{"a": Vector2(32, 700), "b": Vector2(500, 700), "on": 0.0, "off": 0.0, "phase": 0.0},
		],
	},
	# 38 Blink-Laser
	{
		"hint": "Warte, bis der Laser aus ist!",
		"dough_color": Color(0.9, 0.95, 0.8),
		"dough": FULL,
		"stones": [
		],
		"hero": {"pos": Vector2(360, 270), "r": 36.0},
		"greens": [
			{"pos": Vector2(150, 500), "r": 21.0},
			{"pos": Vector2(560, 860), "r": 27.0},
			{"pos": Vector2(150, 1050), "r": 33.0},
			{"pos": Vector2(500, 1197), "r": 42.0},
		],
		"lasers": [
			{"a": Vector2(32, 640), "b": Vector2(688, 640), "on": 2.0, "off": 2.0, "phase": 0.0},
		],
	},
	# 39 Laser-Gitter
	{
		"hint": "Zwei Laser! Pass gut auf.",
		"dough_color": Color(1.0, 0.9, 0.7),
		"dough": FULL,
		"stones": [
			[Vector2(480, 540), Vector2(520, 540), Vector2(520, 580), Vector2(480, 580)],
			[Vector2(200, 880), Vector2(240, 880), Vector2(240, 920), Vector2(200, 920)],
		],
		"hero": {"pos": Vector2(100, 270), "r": 36.0},
		"greens": [
			{"pos": Vector2(300, 450), "r": 21.0},
			{"pos": Vector2(620, 720), "r": 27.0},
			{"pos": Vector2(120, 1050), "r": 33.0},
			{"pos": Vector2(560, 1194), "r": 45.0},
		],
		"lasers": [
			{"a": Vector2(32, 560), "b": Vector2(480, 560), "on": 0.0, "off": 0.0, "phase": 0.0},
			{"a": Vector2(246, 900), "b": Vector2(688, 900), "on": 1.5, "off": 1.5, "phase": 0.0},
		],
	},
	# 40 Achtung Biene
	{
		"hint": "Die Biene jagt dich! Weich aus.",
		"dough_color": Color(0.85, 1.0, 0.85),
		"dough": FULL,
		"stones": [
		],
		"hero": {"pos": Vector2(360, 270), "r": 36.0},
		"greens": [
			{"pos": Vector2(130, 520), "r": 21.0},
			{"pos": Vector2(130, 880), "r": 27.0},
			{"pos": Vector2(560, 1050), "r": 33.0},
			{"pos": Vector2(300, 1197), "r": 42.0},
		],
		"bees": [
			{"pos": Vector2(520, 700), "sight": 230.0, "speed": 95.0},
		],
	},
	# 41 Bienenstock
	{
		"hint": "Zwei Bienen! Sei schnell.",
		"dough_color": Color(1.0, 0.9, 0.6),
		"dough": FULL,
		"stones": [
		],
		"hero": {"pos": Vector2(360, 270), "r": 36.0},
		"greens": [
			{"pos": Vector2(580, 460), "r": 21.0},
			{"pos": Vector2(130, 760), "r": 24.0},
			{"pos": Vector2(600, 800), "r": 30.0},
			{"pos": Vector2(130, 1100), "r": 39.0},
			{"pos": Vector2(500, 1191), "r": 48.0},
		],
		"bees": [
			{"pos": Vector2(200, 600), "sight": 200.0, "speed": 95.0},
			{"pos": Vector2(520, 950), "sight": 200.0, "speed": 95.0},
		],
	},
	# 42 Alles zusammen
	{
		"hint": "Laser, Biene und Portal!",
		"dough_color": Color(0.9, 0.85, 1.0),
		"dough": FULL,
		"stones": [
		],
		"hero": {"pos": Vector2(130, 270), "r": 36.0},
		"greens": [
			{"pos": Vector2(130, 500), "r": 21.0},
			{"pos": Vector2(360, 820), "r": 27.0},
			{"pos": Vector2(590, 700), "r": 33.0},
			{"pos": Vector2(130, 1000), "r": 39.0},
			{"pos": Vector2(500, 1188), "r": 51.0},
		],
		"lasers": [
			{"a": Vector2(32, 600), "b": Vector2(688, 600), "on": 1.5, "off": 2.0, "phase": 0.0},
		],
		"bees": [
			{"pos": Vector2(560, 950), "sight": 200.0, "speed": 95.0},
		],
		"portals": [
			{"a": Vector2(130, 1190), "b": Vector2(590, 380)},
		],
	},
	# 43 Fels gegen Laser
	{
		"hint": "Lass den Felsen vor den Laser rollen!",
		"dough_color": Color(0.9, 0.88, 0.8),
		"dough": FULL,
		"stones": [
			[Vector2(170, 744), Vector2(300, 744), Vector2(300, 780), Vector2(170, 780)],
		],
		"hero": {"pos": Vector2(560, 270), "r": 36.0},
		"greens": [
			{"pos": Vector2(560, 500), "r": 21.0},
			{"pos": Vector2(560, 900), "r": 27.0},
			{"pos": Vector2(150, 1100), "r": 33.0},
			{"pos": Vector2(500, 1197), "r": 42.0},
		],
		"lasers": [
			{"a": Vector2(32, 700), "b": Vector2(688, 700), "on": 0.0, "off": 0.0, "phase": 0.0},
		],
		"boulders": [
			{"pos": Vector2(210, 560), "r": 55.0},
		],
	},
	# 44 Felsen fallen
	{
		"hint": "Der Felsen schützt dich vor dem Laser.",
		"dough_color": Color(0.85, 0.9, 1.0),
		"dough": FULL,
		"stones": [
			[Vector2(480, 940), Vector2(700, 940), Vector2(700, 970), Vector2(480, 970)],
		],
		"hero": {"pos": Vector2(150, 270), "r": 36.0},
		"greens": [
			{"pos": Vector2(150, 500), "r": 21.0},
			{"pos": Vector2(400, 700), "r": 27.0},
			{"pos": Vector2(150, 1100), "r": 36.0},
			{"pos": Vector2(380, 1194), "r": 45.0},
		],
		"lasers": [
			{"a": Vector2(688, 900), "b": Vector2(32, 900), "on": 0.0, "off": 0.0, "phase": 0.0},
		],
		"boulders": [
			{"pos": Vector2(600, 720), "r": 50.0},
		],
	},
	# 45 Ventilator
	{
		"hint": "Der Wind trägt dich nach oben!",
		"dough_color": Color(0.8, 0.95, 1.0),
		"dough": [Rect2(20, 300, 680, 250)],
		"stones": [
			[Vector2(20, 620), Vector2(200, 620), Vector2(200, 650), Vector2(20, 650)],
			[Vector2(520, 620), Vector2(700, 620), Vector2(700, 650), Vector2(520, 650)],
		],
		"hero": {"pos": Vector2(360, 270), "r": 36.0},
		"greens": [
			{"pos": Vector2(100, 596), "r": 24.0},
			{"pos": Vector2(600, 590), "r": 30.0},
			{"pos": Vector2(100, 1197), "r": 42.0},
			{"pos": Vector2(620, 1206), "r": 33.0},
		],
		"fans": [
			{"pos": Vector2(360, 1240), "angle": 0.0, "length": 600.0, "strength": 1900.0},
		],
	},
	# 46 Windkanal
	{
		"hint": "Der Wind bläst dich zur Seite!",
		"dough_color": Color(0.9, 1.0, 0.85),
		"dough": FULL,
		"stones": [
		],
		"hero": {"pos": Vector2(360, 270), "r": 36.0},
		"greens": [
			{"pos": Vector2(150, 550), "r": 21.0},
			{"pos": Vector2(620, 880), "r": 27.0},
			{"pos": Vector2(200, 1150), "r": 33.0},
			{"pos": Vector2(560, 1197), "r": 42.0},
		],
		"fans": [
			{"pos": Vector2(20, 900), "angle": 90.0, "length": 560.0, "strength": 1700.0},
		],
		"spikes": [
			{"pos": Vector2(360, 700), "r": 33.0},
		],
	},
	# 47 Stachelkugeln
	{
		"hint": "Stachelkugeln nicht berühren!",
		"dough_color": Color(1.0, 0.85, 0.9),
		"dough": FULL,
		"stones": [
		],
		"hero": {"pos": Vector2(360, 270), "r": 36.0},
		"greens": [
			{"pos": Vector2(130, 520), "r": 21.0},
			{"pos": Vector2(590, 720), "r": 27.0},
			{"pos": Vector2(360, 1060), "r": 33.0},
			{"pos": Vector2(130, 1197), "r": 42.0},
		],
		"spikes": [
			{"pos": Vector2(360, 600), "r": 39.0},
			{"pos": Vector2(200, 880), "r": 33.0},
			{"pos": Vector2(560, 960), "r": 33.0},
		],
	},
	# 48 Rollende Stacheln
	{
		"hint": "Vorsicht, die Stachelkugel rollt!",
		"dough_color": Color(0.95, 0.9, 0.7),
		"dough": FULL,
		"stones": [
		],
		"hero": {"pos": Vector2(150, 270), "r": 36.0},
		"greens": [
			{"pos": Vector2(150, 600), "r": 21.0},
			{"pos": Vector2(560, 850), "r": 27.0},
			{"pos": Vector2(150, 1100), "r": 36.0},
			{"pos": Vector2(450, 1194), "r": 45.0},
		],
		"spikes": [
			{"pos": Vector2(560, 480), "r": 36.0},
		],
	},
	# 49 Stachel-Treppe
	{
		"hint": "Hüpf vorbei an den Stacheln!",
		"dough_color": Color(0.85, 0.85, 1.0),
		"dough": FULL,
		"stones": [
			[Vector2(20, 520), Vector2(240, 520), Vector2(240, 560), Vector2(20, 560)],
			[Vector2(240, 720), Vector2(460, 720), Vector2(460, 760), Vector2(240, 760)],
			[Vector2(460, 920), Vector2(700, 920), Vector2(700, 960), Vector2(460, 960)],
		],
		"hero": {"pos": Vector2(60, 484), "r": 36.0},
		"greens": [
			{"pos": Vector2(180, 498), "r": 21.0},
			{"pos": Vector2(380, 692), "r": 27.0},
			{"pos": Vector2(600, 886), "r": 33.0},
			{"pos": Vector2(200, 1194), "r": 45.0},
		],
		"spikes": [
			{"pos": Vector2(130, 800), "r": 33.0},
			{"pos": Vector2(560, 1100), "r": 33.0},
		],
	},
	# 50 Mittelboss
	{
		"hint": "Laser und Stacheln! Du schaffst das.",
		"dough_color": Color(1.0, 0.8, 0.65),
		"dough": FULL,
		"stones": [
		],
		"hero": {"pos": Vector2(360, 270), "r": 36.0},
		"greens": [
			{"pos": Vector2(130, 460), "r": 18.0},
			{"pos": Vector2(590, 460), "r": 24.0},
			{"pos": Vector2(130, 900), "r": 30.0},
			{"pos": Vector2(590, 950), "r": 39.0},
			{"pos": Vector2(360, 1188), "r": 51.0},
		],
		"lasers": [
			{"a": Vector2(32, 560), "b": Vector2(688, 560), "on": 1.5, "off": 2.0, "phase": 0.0},
		],
		"spikes": [
			{"pos": Vector2(360, 760), "r": 36.0},
		],
	},
	# 51 Fels vor den Laser
	{
		"hint": "Lass den Felsen vor den Laser fallen!",
		"dough_color": Color(0.8, 1.0, 0.9),
		"dough": FULL,
		"stones": [
			[Vector2(170, 840), Vector2(320, 840), Vector2(320, 870), Vector2(170, 870)],
		],
		"hero": {"pos": Vector2(560, 270), "r": 36.0},
		"greens": [
			{"pos": Vector2(560, 560), "r": 21.0},
			{"pos": Vector2(130, 560), "r": 27.0},
			{"pos": Vector2(560, 1000), "r": 33.0},
			{"pos": Vector2(130, 1197), "r": 42.0},
		],
		"lasers": [
			{"a": Vector2(32, 800), "b": Vector2(688, 800), "on": 0.0, "off": 0.0, "phase": 0.0},
		],
		"boulders": [
			{"pos": Vector2(220, 620), "r": 50.0},
		],
	},
	# 52 Stachelregen
	{
		"hint": "Wenn du gräbst, fallen Stacheln!",
		"dough_color": Color(0.95, 0.85, 1.0),
		"dough": FULL,
		"stones": [
		],
		"hero": {"pos": Vector2(360, 270), "r": 36.0},
		"greens": [
			{"pos": Vector2(360, 600), "r": 21.0},
			{"pos": Vector2(130, 850), "r": 27.0},
			{"pos": Vector2(590, 850), "r": 33.0},
			{"pos": Vector2(360, 1194), "r": 45.0},
		],
		"spikes": [
			{"pos": Vector2(200, 420), "r": 24.0},
			{"pos": Vector2(520, 420), "r": 24.0},
		],
	},
	# 53 Portal und Laser
	{
		"hint": "Durchs Portal, dann aufgepasst!",
		"dough_color": Color(0.9, 0.8, 1.0),
		"dough": FULL,
		"stones": [
			[Vector2(340, 300), Vector2(380, 300), Vector2(380, 1240), Vector2(340, 1240)],
		],
		"hero": {"pos": Vector2(130, 270), "r": 36.0},
		"greens": [
			{"pos": Vector2(130, 700), "r": 21.0},
			{"pos": Vector2(590, 560), "r": 27.0},
			{"pos": Vector2(590, 950), "r": 33.0},
			{"pos": Vector2(480, 1197), "r": 42.0},
		],
		"portals": [
			{"a": Vector2(130, 1190), "b": Vector2(590, 400)},
		],
		"lasers": [
			{"a": Vector2(384, 760), "b": Vector2(688, 760), "on": 1.5, "off": 1.5, "phase": 0.0},
		],
	},
	# 54 Bienenwiese
	{
		"hint": "Die Biene wohnt zwischen den Stacheln.",
		"dough_color": Color(0.85, 1.0, 0.8),
		"dough": FULL,
		"stones": [
		],
		"hero": {"pos": Vector2(360, 270), "r": 36.0},
		"greens": [
			{"pos": Vector2(360, 520), "r": 21.0},
			{"pos": Vector2(130, 950), "r": 27.0},
			{"pos": Vector2(590, 950), "r": 33.0},
			{"pos": Vector2(360, 1194), "r": 45.0},
		],
		"bees": [
			{"pos": Vector2(360, 800), "sight": 200.0, "speed": 95.0},
		],
		"spikes": [
			{"pos": Vector2(180, 700), "r": 30.0},
			{"pos": Vector2(540, 700), "r": 30.0},
		],
	},
	# 55 Wind von rechts
	{
		"hint": "Wind von rechts und ein Laser unten!",
		"dough_color": Color(1.0, 0.9, 0.75),
		"dough": FULL,
		"stones": [
			[Vector2(440, 880), Vector2(480, 880), Vector2(480, 920), Vector2(440, 920)],
		],
		"hero": {"pos": Vector2(360, 270), "r": 36.0},
		"greens": [
			{"pos": Vector2(360, 500), "r": 21.0},
			{"pos": Vector2(130, 700), "r": 27.0},
			{"pos": Vector2(590, 1000), "r": 33.0},
			{"pos": Vector2(130, 1197), "r": 42.0},
		],
		"fans": [
			{"pos": Vector2(700, 700), "angle": -90.0, "length": 600.0, "strength": 1700.0},
		],
		"lasers": [
			{"a": Vector2(32, 900), "b": Vector2(440, 900), "on": 0.0, "off": 0.0, "phase": 0.0},
		],
	},
	# 56 Doppel-Ventilator
	{
		"hint": "Lass dich hochwehen!",
		"dough_color": Color(0.8, 0.9, 1.0),
		"dough": [Rect2(20, 300, 680, 180)],
		"stones": [
			[Vector2(280, 520), Vector2(440, 520), Vector2(440, 550), Vector2(280, 550)],
			[Vector2(20, 760), Vector2(120, 760), Vector2(120, 790), Vector2(20, 790)],
			[Vector2(600, 760), Vector2(700, 760), Vector2(700, 790), Vector2(600, 790)],
		],
		"hero": {"pos": Vector2(360, 270), "r": 36.0},
		"greens": [
			{"pos": Vector2(360, 486), "r": 33.0},
			{"pos": Vector2(70, 737), "r": 21.0},
			{"pos": Vector2(650, 731), "r": 27.0},
			{"pos": Vector2(360, 1197), "r": 42.0},
		],
		"fans": [
			{"pos": Vector2(180, 1240), "angle": 0.0, "length": 700.0, "strength": 1900.0},
			{"pos": Vector2(540, 1240), "angle": 0.0, "length": 700.0, "strength": 1900.0},
		],
	},
	# 57 Stachel-Labyrinth
	{
		"hint": "Find den Weg an den Stacheln vorbei!",
		"dough_color": Color(0.95, 0.85, 0.7),
		"dough": FULL,
		"stones": [
			[Vector2(20, 480), Vector2(520, 480), Vector2(520, 510), Vector2(20, 510)],
			[Vector2(200, 720), Vector2(700, 720), Vector2(700, 750), Vector2(200, 750)],
			[Vector2(20, 960), Vector2(520, 960), Vector2(520, 990), Vector2(20, 990)],
		],
		"hero": {"pos": Vector2(80, 270), "r": 36.0},
		"greens": [
			{"pos": Vector2(440, 458), "r": 21.0},
			{"pos": Vector2(300, 692), "r": 27.0},
			{"pos": Vector2(440, 926), "r": 33.0},
			{"pos": Vector2(300, 1194), "r": 45.0},
		],
		"spikes": [
			{"pos": Vector2(640, 610), "r": 27.0},
			{"pos": Vector2(60, 850), "r": 27.0},
			{"pos": Vector2(660, 1090), "r": 27.0},
		],
	},
	# 58 Felsbruecke
	{
		"hint": "Der Fels muss in den Laser!",
		"dough_color": Color(0.9, 0.9, 0.8),
		"dough": FULL,
		"stones": [
			[Vector2(460, 1046), Vector2(700, 1046), Vector2(700, 1080), Vector2(460, 1080)],
		],
		"hero": {"pos": Vector2(150, 270), "r": 36.0},
		"greens": [
			{"pos": Vector2(150, 560), "r": 21.0},
			{"pos": Vector2(360, 800), "r": 27.0},
			{"pos": Vector2(150, 1150), "r": 33.0},
			{"pos": Vector2(600, 1197), "r": 42.0},
		],
		"lasers": [
			{"a": Vector2(688, 1000), "b": Vector2(32, 1000), "on": 0.0, "off": 0.0, "phase": 0.0},
		],
		"boulders": [
			{"pos": Vector2(560, 780), "r": 57.5},
		],
	},
	# 59 Fast geschafft
	{
		"hint": "Fast geschafft! Biene, Laser, Stacheln.",
		"dough_color": Color(1.0, 0.85, 0.85),
		"dough": FULL,
		"stones": [
		],
		"hero": {"pos": Vector2(360, 270), "r": 36.0},
		"greens": [
			{"pos": Vector2(130, 450), "r": 18.0},
			{"pos": Vector2(590, 450), "r": 21.0},
			{"pos": Vector2(130, 820), "r": 27.0},
			{"pos": Vector2(590, 800), "r": 33.0},
			{"pos": Vector2(360, 1050), "r": 42.0},
			{"pos": Vector2(150, 1185), "r": 54.0},
		],
		"bees": [
			{"pos": Vector2(520, 620), "sight": 190.0, "speed": 95.0},
		],
		"lasers": [
			{"a": Vector2(32, 940), "b": Vector2(688, 940), "on": 1.5, "off": 1.5, "phase": 0.0},
		],
		"spikes": [
			{"pos": Vector2(300, 700), "r": 30.0},
		],
	},
	# 60 Grosses Finale
	{
		"hint": "Das grosse Finale mit allem!",
		"dough_color": Color(1.0, 0.8, 0.55),
		"dough": FULL,
		"stones": [
			[Vector2(340, 300), Vector2(380, 300), Vector2(380, 1240), Vector2(340, 1240)],
		],
		"hero": {"pos": Vector2(130, 270), "r": 36.0},
		"greens": [
			{"pos": Vector2(130, 560), "r": 21.0},
			{"pos": Vector2(590, 600), "r": 27.0},
			{"pos": Vector2(470, 900), "r": 33.0},
			{"pos": Vector2(620, 1197), "r": 42.0},
			{"pos": Vector2(470, 1188), "r": 51.0},
		],
		"portals": [
			{"a": Vector2(130, 1190), "b": Vector2(590, 380)},
		],
		"spikes": [
			{"pos": Vector2(100, 860), "r": 30.0},
		],
		"bees": [
			{"pos": Vector2(600, 820), "sight": 170.0, "speed": 95.0},
		],
		"lasers": [
			{"a": Vector2(384, 1000), "b": Vector2(688, 1000), "on": 1.5, "off": 2.0, "phase": 0.0},
		],
	},
	# 61 Dornen
	{
		"hint": "Spitze Dornen! Nicht berühren.",
		"dough_color": Color(0.9, 1.0, 0.8),
		"dough": FULL,
		"stones": [
			[Vector2(20, 800), Vector2(360, 800), Vector2(360, 830), Vector2(20, 830)],
		],
		"hero": {"pos": Vector2(360, 270), "r": 36.0},
		"greens": [
			{"pos": Vector2(150, 520), "r": 21.0},
			{"pos": Vector2(590, 700), "r": 27.0},
			{"pos": Vector2(560, 1000), "r": 33.0},
			{"pos": Vector2(560, 1197), "r": 42.0},
		],
		"thorns": [
			{"a": Vector2(20, 1240), "b": Vector2(420, 1240)},
			{"a": Vector2(24, 800), "b": Vector2(356, 800)},
		],
	},
	# 62 Enge und Dornen
	{
		"hint": "Erst durch die Enge, die Dornen meiden!",
		"dough_color": Color(1.0, 0.9, 0.75),
		"dough": FULL,
		"stones": [
			[Vector2(20, 620), Vector2(317, 620), Vector2(317, 660), Vector2(20, 660)],
			[Vector2(395, 620), Vector2(700, 620), Vector2(700, 660), Vector2(395, 660)],
		],
		"hero": {"pos": Vector2(360, 270), "r": 36.0},
		"greens": [
			{"pos": Vector2(200, 520), "r": 21.0},
			{"pos": Vector2(560, 500), "r": 24.0},
			{"pos": Vector2(150, 900), "r": 27.0},
			{"pos": Vector2(560, 1050), "r": 36.0},
			{"pos": Vector2(360, 1194), "r": 45.0},
		],
		"thorns": [
			{"a": Vector2(24, 620), "b": Vector2(300, 620)},
			{"a": Vector2(412, 620), "b": Vector2(696, 620)},
		],
	},
	# 63 Dornenwand
	{
		"hint": "Die Wand hat Dornen!",
		"dough_color": Color(0.85, 0.9, 1.0),
		"dough": FULL,
		"stones": [
			[Vector2(330, 500), Vector2(390, 500), Vector2(390, 1100), Vector2(330, 1100)],
		],
		"hero": {"pos": Vector2(130, 270), "r": 36.0},
		"greens": [
			{"pos": Vector2(130, 600), "r": 21.0},
			{"pos": Vector2(590, 600), "r": 27.0},
			{"pos": Vector2(130, 1000), "r": 30.0},
			{"pos": Vector2(590, 1000), "r": 36.0},
			{"pos": Vector2(360, 1194), "r": 45.0},
		],
		"thorns": [
			{"a": Vector2(330, 1100), "b": Vector2(330, 500)},
			{"a": Vector2(390, 500), "b": Vector2(390, 1100)},
		],
	},
	# 64 Biene im Sand
	{
		"hint": "Grab nicht zu früh zur Biene!",
		"dough_color": Color(1.0, 0.88, 0.6),
		"dough": FULL,
		"stones": [
		],
		"hero": {"pos": Vector2(130, 270), "r": 36.0},
		"greens": [
			{"pos": Vector2(130, 560), "r": 21.0},
			{"pos": Vector2(400, 700), "r": 27.0},
			{"pos": Vector2(130, 950), "r": 33.0},
			{"pos": Vector2(560, 1194), "r": 45.0},
		],
		"bees": [
			{"pos": Vector2(590, 420), "speed": 80.0},
		],
	},
	# 65 Stachel-Trampolin
	{
		"hint": "Hüpf über die Stacheln!",
		"dough_color": Color(0.9, 0.85, 1.0),
		"dough": [Rect2(20, 300, 680, 260)],
		"stones": [
			[Vector2(20, 820), Vector2(200, 820), Vector2(200, 850), Vector2(20, 850)],
			[Vector2(520, 820), Vector2(700, 820), Vector2(700, 850), Vector2(520, 850)],
		],
		"hero": {"pos": Vector2(360, 270), "r": 36.0},
		"greens": [
			{"pos": Vector2(110, 798), "r": 21.0},
			{"pos": Vector2(610, 792), "r": 27.0},
			{"pos": Vector2(620, 1206), "r": 33.0},
			{"pos": Vector2(110, 1197), "r": 42.0},
		],
		"springs": [
			{"pos": Vector2(360, 1240), "angle": 0.0},
		],
		"spikes": [
			{"pos": Vector2(360, 420), "r": 27.0},
		],
	},
	# 66 Dornen-Finale
	{
		"hint": "Dornen, Laser und Felsen!",
		"dough_color": Color(1.0, 0.8, 0.6),
		"dough": FULL,
		"stones": [
			[Vector2(20, 760), Vector2(260, 760), Vector2(260, 790), Vector2(20, 790)],
			[Vector2(460, 1046), Vector2(700, 1046), Vector2(700, 1080), Vector2(460, 1080)],
		],
		"hero": {"pos": Vector2(150, 270), "r": 36.0},
		"greens": [
			{"pos": Vector2(150, 560), "r": 21.0},
			{"pos": Vector2(420, 620), "r": 27.0},
			{"pos": Vector2(150, 860), "r": 33.0},
			{"pos": Vector2(600, 1197), "r": 42.0},
			{"pos": Vector2(300, 1188), "r": 51.0},
		],
		"lasers": [
			{"a": Vector2(688, 1000), "b": Vector2(32, 1000), "on": 0.0, "off": 0.0, "phase": 0.0},
		],
		"boulders": [
			{"pos": Vector2(560, 780), "r": 57.5},
		],
		"thorns": [
			{"a": Vector2(24, 760), "b": Vector2(260, 760)},
		],
	},
]
