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
]
