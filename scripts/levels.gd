extends RefCounted
## Level-Daten. Spielfeld: 720 x 1280 Pixel, oben 0 bis 120 ist fuer Knoepfe reserviert.
## Innenraum: x von 20 bis 700, Boden bei y = 1240.
##
## Spielprinzip: Die rote Kugel (hero) frisst grüne Kugeln, die kleiner sind,
## und waechst dabei (neuer Radius = Wurzel aus r^2 + 0.7 * g^2).
## Gleich grosse oder groessere Gruene fressen die rote Kugel.
## Die rote Kugel kann nur nach unten rollen: kleinere Gruene liegen deshalb
## weiter oben, die grossen weiter unten. Ziel: alle Gruenen fressen.
##
## dough:  Rechtecke, die mit Sand gefuellt werden. Um alle Kugeln bleibt
##         automatisch ein Hohlraum frei.
## stones: Polygone aus festem Stein (nicht wegwischbar)

const FULL := [Rect2(20, 300, 680, 940)]

const ALL := [
	# 1 Erster Happen
	{
		"hint": "Wisch zur grünen Kugel!",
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
]
