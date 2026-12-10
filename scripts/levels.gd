extends RefCounted
## Level-Daten. Spielfeld: 720 x 1280 Pixel, oben 0 bis 120 ist fuer Knoepfe reserviert.
## Innenraum: x von 20 bis 700, Boden bei y = 1240.
##
## Spielprinzip: Die gruene Kugel (hero) frisst rote Kugeln, die kleiner sind,
## und waechst dabei (neuer Radius = Wurzel aus r^2 + 0.7 * g^2).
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
		"hero": {"pos": Vector2(360, 270), "r": 24.0},
		"greens": [
			{"pos": Vector2(360, 900), "r": 16.0},
		],
	},
	# 2 Erst klein, dann gross
	{
		"hint": "Erst die Kleine!",
		"dough_color": Color(1.0, 0.6, 0.72),
		"dough": FULL,
		"stones": [],
		"hero": {"pos": Vector2(360, 270), "r": 24.0},
		"greens": [
			{"pos": Vector2(170, 640), "r": 18.0},
			{"pos": Vector2(530, 1000), "r": 26.0},
		],
	},
	# 3 Nicht direkt nach unten!
	{
		"hint": "Nicht gleich nach unten!",
		"dough_color": Color(0.72, 0.62, 1.0),
		"dough": FULL,
		"stones": [],
		"hero": {"pos": Vector2(360, 270), "r": 24.0},
		"greens": [
			{"pos": Vector2(150, 560), "r": 16.0},
			{"pos": Vector2(570, 800), "r": 20.0},
			{"pos": Vector2(360, 1110), "r": 30.0},
		],
	},
	# 4 Treppe
	{
		"hint": "Schritt für Schritt!",
		"dough_color": Color(0.55, 0.85, 0.5),
		"dough": FULL,
		"stones": [],
		"hero": {"pos": Vector2(520, 270), "r": 24.0},
		"greens": [
			{"pos": Vector2(200, 520), "r": 14.0},
			{"pos": Vector2(520, 690), "r": 18.0},
			{"pos": Vector2(200, 870), "r": 22.0},
			{"pos": Vector2(520, 1070), "r": 28.0},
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
		"hero": {"pos": Vector2(360, 380), "r": 24.0},
		"greens": [
			{"pos": Vector2(120, 650), "r": 18.0},
			{"pos": Vector2(580, 820), "r": 26.0},
			{"pos": Vector2(200, 1150), "r": 34.0},
		],
	},
	# 6 Links, rechts, links
	{
		"hint": "Wer ist kleiner?",
		"dough_color": Color(0.5, 0.78, 1.0),
		"dough": FULL,
		"stones": [],
		"hero": {"pos": Vector2(360, 270), "r": 24.0},
		"greens": [
			{"pos": Vector2(130, 520), "r": 16.0},
			{"pos": Vector2(590, 700), "r": 18.0},
			{"pos": Vector2(130, 900), "r": 24.0},
			{"pos": Vector2(300, 1050), "r": 36.0},
			{"pos": Vector2(590, 1185), "r": 40.0},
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
		"hero": {"pos": Vector2(110, 270), "r": 24.0},
		"greens": [
			{"pos": Vector2(600, 820), "r": 18.0},
			{"pos": Vector2(200, 1150), "r": 26.0},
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
		"hero": {"pos": Vector2(360, 270), "r": 24.0},
		"greens": [
			{"pos": Vector2(560, 450), "r": 14.0},
			{"pos": Vector2(160, 600), "r": 16.0},
			{"pos": Vector2(560, 800), "r": 22.0},
			{"pos": Vector2(160, 1000), "r": 28.0},
			{"pos": Vector2(520, 1180), "r": 34.0},
		],
	},
	# 9 Kippen
	{
		"hint": "Kipp das Handy, dann rollt die Kugel!",
		"dough_color": Color(0.75, 0.85, 1.0),
		"dough": FULL,
		"stones": [
			[Vector2(20, 640), Vector2(600, 640), Vector2(600, 680), Vector2(20, 680)],
			[Vector2(160, 960), Vector2(700, 960), Vector2(700, 1000), Vector2(160, 1000)],
		],
		"hero": {"pos": Vector2(110, 616), "r": 24.0},
		"greens": [
			{"pos": Vector2(300, 626), "r": 14.0},
			{"pos": Vector2(450, 622), "r": 18.0},
			{"pos": Vector2(560, 618), "r": 22.0},
			{"pos": Vector2(520, 932), "r": 28.0},
			{"pos": Vector2(340, 928), "r": 32.0},
			{"pos": Vector2(360, 1200), "r": 40.0},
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
		"hero": {"pos": Vector2(360, 270), "r": 24.0},
		"greens": [
			{"pos": Vector2(120, 1077), "r": 16.0},
			{"pos": Vector2(520, 1094), "r": 26.0},
			{"pos": Vector2(650, 1046), "r": 30.0},
		],
	},
	# 11 Umweg
	{
		"hint": "Achtung! Die Mitte ist noch zu gross.",
		"dough_color": Color(0.85, 1.0, 0.7),
		"dough": FULL,
		"stones": [
		],
		"hero": {"pos": Vector2(360, 270), "r": 24.0},
		"greens": [
			{"pos": Vector2(150, 520), "r": 14.0},
			{"pos": Vector2(360, 760), "r": 26.0},
			{"pos": Vector2(150, 1000), "r": 22.0},
			{"pos": Vector2(570, 1000), "r": 20.0},
			{"pos": Vector2(360, 1190), "r": 30.0},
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
		"hero": {"pos": Vector2(600, 270), "r": 24.0},
		"greens": [
			{"pos": Vector2(120, 780), "r": 16.0},
			{"pos": Vector2(560, 960), "r": 22.0},
			{"pos": Vector2(200, 1180), "r": 30.0},
		],
	},
	# 13 Kleine Schar
	{
		"hint": "Friss zuerst die Kleinen!",
		"dough_color": Color(0.8, 0.95, 1.0),
		"dough": FULL,
		"stones": [
		],
		"hero": {"pos": Vector2(360, 270), "r": 24.0},
		"greens": [
			{"pos": Vector2(150, 480), "r": 12.0},
			{"pos": Vector2(360, 520), "r": 12.0},
			{"pos": Vector2(570, 480), "r": 12.0},
			{"pos": Vector2(150, 760), "r": 12.0},
			{"pos": Vector2(360, 800), "r": 12.0},
			{"pos": Vector2(570, 760), "r": 12.0},
			{"pos": Vector2(360, 1180), "r": 32.0},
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
		"hero": {"pos": Vector2(60, 496), "r": 24.0},
		"greens": [
			{"pos": Vector2(150, 506), "r": 14.0},
			{"pos": Vector2(320, 682), "r": 18.0},
			{"pos": Vector2(500, 858), "r": 22.0},
			{"pos": Vector2(650, 1032), "r": 28.0},
			{"pos": Vector2(300, 1206), "r": 34.0},
		],
	},
	# 15 Grosser Fisch
	{
		"hint": "Werde zum grossen Fisch!",
		"dough_color": Color(0.7, 0.9, 0.95),
		"dough": FULL,
		"stones": [
		],
		"hero": {"pos": Vector2(360, 270), "r": 24.0},
		"greens": [
			{"pos": Vector2(600, 400), "r": 16.0},
			{"pos": Vector2(120, 560), "r": 20.0},
			{"pos": Vector2(600, 740), "r": 24.0},
			{"pos": Vector2(120, 920), "r": 30.0},
			{"pos": Vector2(600, 1100), "r": 36.0},
			{"pos": Vector2(200, 1196), "r": 44.0},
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
		"hero": {"pos": Vector2(360, 270), "r": 24.0},
		"greens": [
			{"pos": Vector2(150, 420), "r": 12.0},
			{"pos": Vector2(570, 420), "r": 12.0},
			{"pos": Vector2(360, 620), "r": 20.0},
			{"pos": Vector2(150, 850), "r": 26.0},
			{"pos": Vector2(570, 850), "r": 26.0},
			{"pos": Vector2(360, 1180), "r": 40.0},
		],
	},
	# 17 Nicht zu frueh
	{
		"hint": "Nicht zu früh nach unten!",
		"dough_color": Color(1.0, 0.8, 0.6),
		"dough": FULL,
		"stones": [
		],
		"hero": {"pos": Vector2(360, 270), "r": 24.0},
		"greens": [
			{"pos": Vector2(130, 520), "r": 14.0},
			{"pos": Vector2(360, 560), "r": 26.0},
			{"pos": Vector2(590, 760), "r": 16.0},
			{"pos": Vector2(360, 1190), "r": 34.0},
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
		"hero": {"pos": Vector2(200, 270), "r": 24.0},
		"greens": [
			{"pos": Vector2(600, 348), "r": 30.0},
			{"pos": Vector2(150, 640), "r": 14.0},
			{"pos": Vector2(520, 860), "r": 18.0},
			{"pos": Vector2(200, 1100), "r": 22.0},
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
			[Vector2(20, 1080), Vector2(560, 1080), Vector2(560, 1120), Vector2(20, 1120)],
		],
		"hero": {"pos": Vector2(100, 536), "r": 24.0},
		"greens": [
			{"pos": Vector2(400, 546), "r": 14.0},
			{"pos": Vector2(300, 802), "r": 18.0},
			{"pos": Vector2(150, 1058), "r": 22.0},
			{"pos": Vector2(600, 1212), "r": 28.0},
		],
	},
	# 20 Zwillinge
	{
		"hint": "Erst klein, dann die Zwillinge!",
		"dough_color": Color(1.0, 0.75, 0.8),
		"dough": FULL,
		"stones": [
		],
		"hero": {"pos": Vector2(360, 270), "r": 24.0},
		"greens": [
			{"pos": Vector2(360, 480), "r": 12.0},
			{"pos": Vector2(200, 760), "r": 24.0},
			{"pos": Vector2(520, 760), "r": 24.0},
			{"pos": Vector2(130, 1050), "r": 14.0},
			{"pos": Vector2(360, 1190), "r": 36.0},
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
		"hero": {"pos": Vector2(80, 270), "r": 24.0},
		"greens": [
			{"pos": Vector2(440, 466), "r": 14.0},
			{"pos": Vector2(300, 702), "r": 18.0},
			{"pos": Vector2(440, 938), "r": 22.0},
			{"pos": Vector2(600, 1210), "r": 30.0},
		],
	},
	# 22 Grosse Mitte
	{
		"hint": "Die Mitte ist die Grösste!",
		"dough_color": Color(0.8, 0.95, 0.9),
		"dough": FULL,
		"stones": [
		],
		"hero": {"pos": Vector2(360, 270), "r": 24.0},
		"greens": [
			{"pos": Vector2(130, 480), "r": 12.0},
			{"pos": Vector2(590, 480), "r": 12.0},
			{"pos": Vector2(130, 1050), "r": 12.0},
			{"pos": Vector2(590, 1050), "r": 12.0},
			{"pos": Vector2(360, 470), "r": 16.0},
			{"pos": Vector2(130, 760), "r": 20.0},
			{"pos": Vector2(590, 760), "r": 30.0},
			{"pos": Vector2(360, 760), "r": 40.0},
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
		"hero": {"pos": Vector2(360, 270), "r": 24.0},
		"greens": [
			{"pos": Vector2(130, 480), "r": 14.0},
			{"pos": Vector2(590, 480), "r": 14.0},
			{"pos": Vector2(360, 640), "r": 20.0},
			{"pos": Vector2(130, 880), "r": 26.0},
			{"pos": Vector2(590, 920), "r": 34.0},
			{"pos": Vector2(300, 1190), "r": 42.0},
		],
	},
	# 24 Loch im Boden
	{
		"hint": "Fall nicht zu früh durchs Loch!",
		"dough_color": Color(0.85, 0.85, 1.0),
		"dough": FULL,
		"stones": [
			[Vector2(20, 700), Vector2(300, 700), Vector2(300, 740), Vector2(20, 740)],
			[Vector2(420, 700), Vector2(700, 700), Vector2(700, 740), Vector2(420, 740)],
		],
		"hero": {"pos": Vector2(360, 270), "r": 24.0},
		"greens": [
			{"pos": Vector2(130, 480), "r": 12.0},
			{"pos": Vector2(590, 480), "r": 16.0},
			{"pos": Vector2(160, 678), "r": 22.0},
			{"pos": Vector2(560, 678), "r": 22.0},
			{"pos": Vector2(360, 940), "r": 30.0},
			{"pos": Vector2(360, 1190), "r": 38.0},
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
			[Vector2(140, 860), Vector2(320, 860), Vector2(320, 900), Vector2(140, 900)],
			[Vector2(20, 1040), Vector2(140, 1040), Vector2(140, 1080), Vector2(20, 1080)],
		],
		"hero": {"pos": Vector2(640, 476), "r": 24.0},
		"greens": [
			{"pos": Vector2(560, 486), "r": 14.0},
			{"pos": Vector2(380, 662), "r": 18.0},
			{"pos": Vector2(200, 836), "r": 24.0},
			{"pos": Vector2(80, 1010), "r": 30.0},
			{"pos": Vector2(600, 1200), "r": 38.0},
			{"pos": Vector2(280, 1194), "r": 46.0},
		],
	},
	# 26 Wimmelbild
	{
		"hint": "So viele Kugeln!",
		"dough_color": Color(0.9, 0.8, 1.0),
		"dough": FULL,
		"stones": [
		],
		"hero": {"pos": Vector2(360, 270), "r": 24.0},
		"greens": [
			{"pos": Vector2(130, 460), "r": 12.0},
			{"pos": Vector2(590, 460), "r": 12.0},
			{"pos": Vector2(360, 560), "r": 14.0},
			{"pos": Vector2(130, 760), "r": 18.0},
			{"pos": Vector2(590, 800), "r": 24.0},
			{"pos": Vector2(130, 1060), "r": 32.0},
			{"pos": Vector2(480, 1190), "r": 40.0},
		],
	},
	# 27 Riesen
	{
		"hint": "Werde zum Riesen!",
		"dough_color": Color(0.75, 0.9, 0.8),
		"dough": FULL,
		"stones": [
		],
		"hero": {"pos": Vector2(360, 270), "r": 24.0},
		"greens": [
			{"pos": Vector2(130, 480), "r": 16.0},
			{"pos": Vector2(590, 560), "r": 20.0},
			{"pos": Vector2(130, 760), "r": 26.0},
			{"pos": Vector2(590, 880), "r": 32.0},
			{"pos": Vector2(180, 1060), "r": 40.0},
			{"pos": Vector2(520, 1190), "r": 50.0},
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
		"hero": {"pos": Vector2(360, 420), "r": 24.0},
		"greens": [
			{"pos": Vector2(110, 364), "r": 36.0},
			{"pos": Vector2(610, 356), "r": 44.0},
			{"pos": Vector2(150, 700), "r": 12.0},
			{"pos": Vector2(570, 700), "r": 14.0},
			{"pos": Vector2(360, 850), "r": 16.0},
			{"pos": Vector2(150, 1050), "r": 22.0},
			{"pos": Vector2(570, 1100), "r": 28.0},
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
		"hero": {"pos": Vector2(360, 270), "r": 24.0},
		"greens": [
			{"pos": Vector2(130, 480), "r": 14.0},
			{"pos": Vector2(590, 520), "r": 18.0},
			{"pos": Vector2(360, 640), "r": 22.0},
			{"pos": Vector2(130, 860), "r": 28.0},
			{"pos": Vector2(590, 880), "r": 34.0},
			{"pos": Vector2(150, 1005), "r": 42.0},
			{"pos": Vector2(360, 1080), "r": 52.0},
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
		"hero": {"pos": Vector2(360, 270), "r": 24.0},
		"greens": [
			{"pos": Vector2(130, 450), "r": 12.0},
			{"pos": Vector2(590, 450), "r": 12.0},
			{"pos": Vector2(360, 520), "r": 16.0},
			{"pos": Vector2(130, 700), "r": 20.0},
			{"pos": Vector2(590, 700), "r": 26.0},
			{"pos": Vector2(130, 950), "r": 26.0},
			{"pos": Vector2(590, 960), "r": 34.0},
			{"pos": Vector2(200, 1180), "r": 44.0},
			{"pos": Vector2(520, 1180), "r": 54.0},
		],
	},
	# 31 Erst durch die Enge
	{
		"hint": "Erst durch die Enge, dann fressen!",
		"dough_color": Color(0.8, 1.0, 0.8),
		"dough": FULL,
		"stones": [
			[Vector2(20, 560), Vector2(334, 560), Vector2(334, 600), Vector2(20, 600)],
			[Vector2(386, 560), Vector2(700, 560), Vector2(700, 600), Vector2(386, 600)],
		],
		"hero": {"pos": Vector2(360, 270), "r": 24.0},
		"greens": [
			{"pos": Vector2(240, 470), "r": 16.0},
			{"pos": Vector2(150, 800), "r": 18.0},
			{"pos": Vector2(560, 950), "r": 22.0},
			{"pos": Vector2(300, 1180), "r": 28.0},
		],
	},
	# 32 Zwei Engen
	{
		"hint": "Nicht zu dick werden vor der Enge!",
		"dough_color": Color(0.95, 0.85, 1.0),
		"dough": FULL,
		"stones": [
			[Vector2(20, 500), Vector2(160, 500), Vector2(160, 540), Vector2(20, 540)],
			[Vector2(212, 500), Vector2(700, 500), Vector2(700, 540), Vector2(212, 540)],
			[Vector2(20, 850), Vector2(520, 850), Vector2(520, 890), Vector2(20, 890)],
			[Vector2(576, 850), Vector2(700, 850), Vector2(700, 890), Vector2(576, 890)],
		],
		"hero": {"pos": Vector2(186, 270), "r": 24.0},
		"greens": [
			{"pos": Vector2(330, 430), "r": 12.0},
			{"pos": Vector2(300, 700), "r": 14.0},
			{"pos": Vector2(440, 720), "r": 16.0},
			{"pos": Vector2(600, 1000), "r": 20.0},
			{"pos": Vector2(200, 1190), "r": 28.0},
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
		"hero": {"pos": Vector2(360, 270), "r": 24.0},
		"greens": [
			{"pos": Vector2(110, 806), "r": 14.0},
			{"pos": Vector2(600, 802), "r": 18.0},
			{"pos": Vector2(100, 1216), "r": 24.0},
			{"pos": Vector2(620, 1210), "r": 30.0},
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
		"hero": {"pos": Vector2(360, 270), "r": 24.0},
		"greens": [
			{"pos": Vector2(360, 678), "r": 20.0},
			{"pos": Vector2(90, 1222), "r": 14.0},
			{"pos": Vector2(630, 1220), "r": 16.0},
			{"pos": Vector2(360, 1212), "r": 28.0},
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
		"hero": {"pos": Vector2(130, 270), "r": 24.0},
		"greens": [
			{"pos": Vector2(130, 700), "r": 14.0},
			{"pos": Vector2(590, 700), "r": 18.0},
			{"pos": Vector2(590, 1000), "r": 22.0},
			{"pos": Vector2(480, 1205), "r": 28.0},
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
		"hero": {"pos": Vector2(130, 270), "r": 24.0},
		"greens": [
			{"pos": Vector2(130, 700), "r": 14.0},
			{"pos": Vector2(360, 750), "r": 16.0},
			{"pos": Vector2(590, 750), "r": 20.0},
			{"pos": Vector2(590, 1200), "r": 26.0},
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
		"hero": {"pos": Vector2(130, 270), "r": 24.0},
		"greens": [
			{"pos": Vector2(130, 560), "r": 14.0},
			{"pos": Vector2(600, 900), "r": 18.0},
			{"pos": Vector2(200, 1150), "r": 24.0},
			{"pos": Vector2(550, 1200), "r": 28.0},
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
		"hero": {"pos": Vector2(360, 270), "r": 24.0},
		"greens": [
			{"pos": Vector2(150, 500), "r": 14.0},
			{"pos": Vector2(560, 860), "r": 18.0},
			{"pos": Vector2(150, 1050), "r": 22.0},
			{"pos": Vector2(500, 1200), "r": 28.0},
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
		"hero": {"pos": Vector2(100, 270), "r": 24.0},
		"greens": [
			{"pos": Vector2(300, 450), "r": 14.0},
			{"pos": Vector2(620, 720), "r": 18.0},
			{"pos": Vector2(120, 1050), "r": 22.0},
			{"pos": Vector2(560, 1200), "r": 30.0},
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
		"hero": {"pos": Vector2(360, 270), "r": 24.0},
		"greens": [
			{"pos": Vector2(130, 520), "r": 14.0},
			{"pos": Vector2(130, 880), "r": 18.0},
			{"pos": Vector2(560, 1050), "r": 22.0},
			{"pos": Vector2(300, 1200), "r": 28.0},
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
		"hero": {"pos": Vector2(360, 270), "r": 24.0},
		"greens": [
			{"pos": Vector2(580, 460), "r": 14.0},
			{"pos": Vector2(130, 760), "r": 16.0},
			{"pos": Vector2(600, 800), "r": 20.0},
			{"pos": Vector2(130, 1100), "r": 26.0},
			{"pos": Vector2(500, 1200), "r": 32.0},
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
		"hero": {"pos": Vector2(130, 270), "r": 24.0},
		"greens": [
			{"pos": Vector2(130, 500), "r": 14.0},
			{"pos": Vector2(360, 820), "r": 18.0},
			{"pos": Vector2(590, 700), "r": 22.0},
			{"pos": Vector2(130, 1000), "r": 26.0},
			{"pos": Vector2(500, 1200), "r": 34.0},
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
			[Vector2(120, 744), Vector2(300, 744), Vector2(300, 780), Vector2(120, 780)],
		],
		"hero": {"pos": Vector2(560, 270), "r": 24.0},
		"greens": [
			{"pos": Vector2(560, 500), "r": 14.0},
			{"pos": Vector2(560, 900), "r": 18.0},
			{"pos": Vector2(150, 1100), "r": 22.0},
			{"pos": Vector2(500, 1200), "r": 28.0},
		],
		"lasers": [
			{"a": Vector2(32, 700), "b": Vector2(688, 700), "on": 0.0, "off": 0.0, "phase": 0.0},
		],
		"boulders": [
			{"pos": Vector2(210, 560), "r": 44.0},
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
		"hero": {"pos": Vector2(150, 270), "r": 24.0},
		"greens": [
			{"pos": Vector2(150, 500), "r": 14.0},
			{"pos": Vector2(400, 700), "r": 18.0},
			{"pos": Vector2(150, 1100), "r": 24.0},
			{"pos": Vector2(380, 1200), "r": 30.0},
		],
		"lasers": [
			{"a": Vector2(688, 900), "b": Vector2(32, 900), "on": 0.0, "off": 0.0, "phase": 0.0},
		],
		"boulders": [
			{"pos": Vector2(600, 720), "r": 40.0},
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
		"hero": {"pos": Vector2(360, 270), "r": 24.0},
		"greens": [
			{"pos": Vector2(100, 604), "r": 16.0},
			{"pos": Vector2(600, 600), "r": 20.0},
			{"pos": Vector2(100, 1212), "r": 28.0},
			{"pos": Vector2(620, 1218), "r": 22.0},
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
		"hero": {"pos": Vector2(360, 270), "r": 24.0},
		"greens": [
			{"pos": Vector2(150, 550), "r": 14.0},
			{"pos": Vector2(620, 880), "r": 18.0},
			{"pos": Vector2(200, 1150), "r": 22.0},
			{"pos": Vector2(560, 1200), "r": 28.0},
		],
		"fans": [
			{"pos": Vector2(20, 900), "angle": 90.0, "length": 560.0, "strength": 1700.0},
		],
		"spikes": [
			{"pos": Vector2(360, 700), "r": 22.0},
		],
	},
	# 47 Stachelkugeln
	{
		"hint": "Stachelkugeln nicht berühren!",
		"dough_color": Color(1.0, 0.85, 0.9),
		"dough": FULL,
		"stones": [
		],
		"hero": {"pos": Vector2(360, 270), "r": 24.0},
		"greens": [
			{"pos": Vector2(130, 520), "r": 14.0},
			{"pos": Vector2(590, 720), "r": 18.0},
			{"pos": Vector2(360, 1060), "r": 22.0},
			{"pos": Vector2(130, 1200), "r": 28.0},
		],
		"spikes": [
			{"pos": Vector2(360, 600), "r": 26.0},
			{"pos": Vector2(200, 880), "r": 22.0},
			{"pos": Vector2(560, 960), "r": 22.0},
		],
	},
	# 48 Rollende Stacheln
	{
		"hint": "Vorsicht, die Stachelkugel rollt!",
		"dough_color": Color(0.95, 0.9, 0.7),
		"dough": FULL,
		"stones": [
		],
		"hero": {"pos": Vector2(150, 270), "r": 24.0},
		"greens": [
			{"pos": Vector2(150, 600), "r": 14.0},
			{"pos": Vector2(560, 850), "r": 18.0},
			{"pos": Vector2(150, 1100), "r": 24.0},
			{"pos": Vector2(450, 1200), "r": 30.0},
		],
		"spikes": [
			{"pos": Vector2(560, 480), "r": 24.0},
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
		"hero": {"pos": Vector2(60, 496), "r": 24.0},
		"greens": [
			{"pos": Vector2(180, 506), "r": 14.0},
			{"pos": Vector2(380, 702), "r": 18.0},
			{"pos": Vector2(600, 898), "r": 22.0},
			{"pos": Vector2(200, 1210), "r": 30.0},
		],
		"spikes": [
			{"pos": Vector2(130, 800), "r": 22.0},
			{"pos": Vector2(560, 1100), "r": 22.0},
		],
	},
	# 50 Mittelboss
	{
		"hint": "Laser und Stacheln! Du schaffst das.",
		"dough_color": Color(1.0, 0.8, 0.65),
		"dough": FULL,
		"stones": [
		],
		"hero": {"pos": Vector2(360, 270), "r": 24.0},
		"greens": [
			{"pos": Vector2(130, 460), "r": 12.0},
			{"pos": Vector2(590, 460), "r": 16.0},
			{"pos": Vector2(130, 900), "r": 20.0},
			{"pos": Vector2(590, 950), "r": 26.0},
			{"pos": Vector2(360, 1200), "r": 34.0},
		],
		"lasers": [
			{"a": Vector2(32, 560), "b": Vector2(688, 560), "on": 1.5, "off": 2.0, "phase": 0.0},
		],
		"spikes": [
			{"pos": Vector2(360, 760), "r": 24.0},
		],
	},
	# 51 Fels vor den Laser
	{
		"hint": "Lass den Felsen vor den Laser fallen!",
		"dough_color": Color(0.8, 1.0, 0.9),
		"dough": FULL,
		"stones": [
			[Vector2(120, 840), Vector2(320, 840), Vector2(320, 870), Vector2(120, 870)],
		],
		"hero": {"pos": Vector2(560, 270), "r": 24.0},
		"greens": [
			{"pos": Vector2(560, 560), "r": 14.0},
			{"pos": Vector2(130, 560), "r": 18.0},
			{"pos": Vector2(560, 1000), "r": 22.0},
			{"pos": Vector2(130, 1200), "r": 28.0},
		],
		"lasers": [
			{"a": Vector2(32, 800), "b": Vector2(688, 800), "on": 0.0, "off": 0.0, "phase": 0.0},
		],
		"boulders": [
			{"pos": Vector2(220, 620), "r": 40.0},
		],
	},
	# 52 Stachelregen
	{
		"hint": "Wenn du gräbst, fallen Stacheln!",
		"dough_color": Color(0.95, 0.85, 1.0),
		"dough": FULL,
		"stones": [
		],
		"hero": {"pos": Vector2(360, 270), "r": 24.0},
		"greens": [
			{"pos": Vector2(360, 600), "r": 14.0},
			{"pos": Vector2(130, 850), "r": 18.0},
			{"pos": Vector2(590, 850), "r": 22.0},
			{"pos": Vector2(360, 1200), "r": 30.0},
		],
		"spikes": [
			{"pos": Vector2(200, 420), "r": 16.0},
			{"pos": Vector2(520, 420), "r": 16.0},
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
		"hero": {"pos": Vector2(130, 270), "r": 24.0},
		"greens": [
			{"pos": Vector2(130, 700), "r": 14.0},
			{"pos": Vector2(590, 560), "r": 18.0},
			{"pos": Vector2(590, 950), "r": 22.0},
			{"pos": Vector2(480, 1205), "r": 28.0},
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
		"hero": {"pos": Vector2(360, 270), "r": 24.0},
		"greens": [
			{"pos": Vector2(360, 520), "r": 14.0},
			{"pos": Vector2(130, 950), "r": 18.0},
			{"pos": Vector2(590, 950), "r": 22.0},
			{"pos": Vector2(360, 1200), "r": 30.0},
		],
		"bees": [
			{"pos": Vector2(360, 800), "sight": 200.0, "speed": 95.0},
		],
		"spikes": [
			{"pos": Vector2(180, 700), "r": 20.0},
			{"pos": Vector2(540, 700), "r": 20.0},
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
		"hero": {"pos": Vector2(360, 270), "r": 24.0},
		"greens": [
			{"pos": Vector2(360, 500), "r": 14.0},
			{"pos": Vector2(130, 700), "r": 18.0},
			{"pos": Vector2(590, 1000), "r": 22.0},
			{"pos": Vector2(130, 1200), "r": 28.0},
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
		"hero": {"pos": Vector2(360, 270), "r": 24.0},
		"greens": [
			{"pos": Vector2(360, 500), "r": 22.0},
			{"pos": Vector2(70, 744), "r": 14.0},
			{"pos": Vector2(650, 740), "r": 18.0},
			{"pos": Vector2(360, 1212), "r": 28.0},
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
		"hero": {"pos": Vector2(80, 270), "r": 24.0},
		"greens": [
			{"pos": Vector2(440, 466), "r": 14.0},
			{"pos": Vector2(300, 702), "r": 18.0},
			{"pos": Vector2(440, 938), "r": 22.0},
			{"pos": Vector2(300, 1210), "r": 30.0},
		],
		"spikes": [
			{"pos": Vector2(640, 610), "r": 18.0},
			{"pos": Vector2(60, 850), "r": 18.0},
			{"pos": Vector2(660, 1090), "r": 18.0},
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
		"hero": {"pos": Vector2(150, 270), "r": 24.0},
		"greens": [
			{"pos": Vector2(150, 560), "r": 14.0},
			{"pos": Vector2(360, 800), "r": 18.0},
			{"pos": Vector2(150, 1150), "r": 22.0},
			{"pos": Vector2(600, 1200), "r": 28.0},
		],
		"lasers": [
			{"a": Vector2(688, 1000), "b": Vector2(32, 1000), "on": 0.0, "off": 0.0, "phase": 0.0},
		],
		"boulders": [
			{"pos": Vector2(560, 780), "r": 46.0},
		],
	},
	# 59 Fast geschafft
	{
		"hint": "Fast geschafft! Biene, Laser, Stacheln.",
		"dough_color": Color(1.0, 0.85, 0.85),
		"dough": FULL,
		"stones": [
		],
		"hero": {"pos": Vector2(360, 270), "r": 24.0},
		"greens": [
			{"pos": Vector2(130, 450), "r": 12.0},
			{"pos": Vector2(590, 450), "r": 14.0},
			{"pos": Vector2(130, 820), "r": 18.0},
			{"pos": Vector2(590, 800), "r": 22.0},
			{"pos": Vector2(360, 1050), "r": 28.0},
			{"pos": Vector2(150, 1200), "r": 36.0},
		],
		"bees": [
			{"pos": Vector2(520, 620), "sight": 190.0, "speed": 95.0},
		],
		"lasers": [
			{"a": Vector2(32, 940), "b": Vector2(688, 940), "on": 1.5, "off": 1.5, "phase": 0.0},
		],
		"spikes": [
			{"pos": Vector2(300, 700), "r": 20.0},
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
		"hero": {"pos": Vector2(130, 270), "r": 24.0},
		"greens": [
			{"pos": Vector2(130, 560), "r": 14.0},
			{"pos": Vector2(590, 600), "r": 18.0},
			{"pos": Vector2(470, 900), "r": 22.0},
			{"pos": Vector2(620, 1210), "r": 28.0},
			{"pos": Vector2(470, 1205), "r": 34.0},
		],
		"portals": [
			{"a": Vector2(130, 1190), "b": Vector2(590, 380)},
		],
		"spikes": [
			{"pos": Vector2(100, 860), "r": 20.0},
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
		"hero": {"pos": Vector2(360, 270), "r": 24.0},
		"greens": [
			{"pos": Vector2(150, 520), "r": 14.0},
			{"pos": Vector2(590, 700), "r": 18.0},
			{"pos": Vector2(560, 1000), "r": 22.0},
			{"pos": Vector2(560, 1210), "r": 28.0},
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
			[Vector2(20, 620), Vector2(330, 620), Vector2(330, 660), Vector2(20, 660)],
			[Vector2(382, 620), Vector2(700, 620), Vector2(700, 660), Vector2(382, 660)],
		],
		"hero": {"pos": Vector2(360, 270), "r": 24.0},
		"greens": [
			{"pos": Vector2(200, 520), "r": 14.0},
			{"pos": Vector2(560, 500), "r": 16.0},
			{"pos": Vector2(150, 900), "r": 18.0},
			{"pos": Vector2(560, 1050), "r": 24.0},
			{"pos": Vector2(360, 1205), "r": 30.0},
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
		"hero": {"pos": Vector2(130, 270), "r": 24.0},
		"greens": [
			{"pos": Vector2(130, 600), "r": 14.0},
			{"pos": Vector2(590, 600), "r": 18.0},
			{"pos": Vector2(130, 1000), "r": 20.0},
			{"pos": Vector2(590, 1000), "r": 24.0},
			{"pos": Vector2(360, 1205), "r": 30.0},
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
		"hero": {"pos": Vector2(130, 270), "r": 24.0},
		"greens": [
			{"pos": Vector2(130, 560), "r": 14.0},
			{"pos": Vector2(400, 700), "r": 18.0},
			{"pos": Vector2(130, 950), "r": 22.0},
			{"pos": Vector2(560, 1200), "r": 30.0},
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
		"hero": {"pos": Vector2(360, 270), "r": 24.0},
		"greens": [
			{"pos": Vector2(110, 806), "r": 14.0},
			{"pos": Vector2(610, 802), "r": 18.0},
			{"pos": Vector2(620, 1218), "r": 22.0},
			{"pos": Vector2(110, 1212), "r": 28.0},
		],
		"springs": [
			{"pos": Vector2(360, 1240), "angle": 0.0},
		],
		"spikes": [
			{"pos": Vector2(360, 420), "r": 18.0},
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
		"hero": {"pos": Vector2(150, 270), "r": 24.0},
		"greens": [
			{"pos": Vector2(150, 560), "r": 14.0},
			{"pos": Vector2(420, 620), "r": 18.0},
			{"pos": Vector2(150, 860), "r": 22.0},
			{"pos": Vector2(600, 1200), "r": 28.0},
			{"pos": Vector2(300, 1205), "r": 34.0},
		],
		"lasers": [
			{"a": Vector2(688, 1000), "b": Vector2(32, 1000), "on": 0.0, "off": 0.0, "phase": 0.0},
		],
		"boulders": [
			{"pos": Vector2(560, 780), "r": 46.0},
		],
		"thorns": [
			{"a": Vector2(24, 760), "b": Vector2(260, 760)},
		],
	},
]
