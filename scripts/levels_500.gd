extends RefCounted
## Levels 401-500 (Welt 19-23): die Levels 301-400 gespiegelt, mit schnelleren
## Bienen, Lasern und Raedern und zusaetzlichen Stachelkugeln.
## Erzeugt mit tools/levelgen5.gd, nicht von Hand aendern.

const FULL := [Rect2(20, 300, 680, 940)]

const ALL := [
	# 401 Spiegel (aus 186)
	{
	"bees": [{
	"pos": Vector2(100, 1000),
	"speed": 73.0
	}],
	"bombs": [{
	"pos": Vector2(520, 528)
	}],
	"bricks": [Rect2(20, 880, 460, 40), Rect2(440, 920, 40, 320)],
	"dough": [Rect2(20, 300, 680, 940)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(160, 500),
	"r": 22.0
	}, {
	"pos": Vector2(610, 800),
	"r": 26.0
	}, {
	"pos": Vector2(610, 1209),
	"r": 30.0
	}, {
	"pos": Vector2(300, 1201),
	"r": 38.0
	}, {
	"pos": Vector2(120, 1193),
	"r": 46.0
	}],
	"hero": {
	"pos": Vector2(590, 270),
	"r": 36.0
	},
	"hint": "Schubs schnell!",
	"spikes": [{
	"pos": Vector2(160, 700),
	"r": 20.0
	}, {
	"pos": Vector2(279, 754),
	"r": 16.0
	}, {
	"pos": Vector2(356, 977),
	"r": 16.0
	}],
	"stones": [[Vector2(700, 560), Vector2(460, 560), Vector2(460, 590), Vector2(700, 590)]]
	},
	# 402 Spiegel (aus 187)
	{
	"bees": [{
	"pos": Vector2(100, 420),
	"speed": 67.0
	}],
	"boulders": [{
	"pos": Vector2(530, 503),
	"r": 55.0
	}],
	"dough": [Rect2(20, 300, 680, 940)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(590, 720),
	"r": 24.0
	}, {
	"pos": Vector2(120, 700),
	"r": 30.0
	}, {
	"pos": Vector2(120, 1201),
	"r": 38.0
	}, {
	"pos": Vector2(600, 1193),
	"r": 46.0
	}],
	"hero": {
	"pos": Vector2(590, 270),
	"r": 36.0
	},
	"hint": "Laser, Laser, Biene!",
	"lasers": [{
	"a": Vector2(360, 1238),
	"b": Vector2(360, 300),
	"off": 0.0,
	"on": 0.0,
	"phase": 0.0
	}, {
	"a": Vector2(688, 950),
	"b": Vector2(32, 950),
	"off": 1.0,
	"on": 2.0,
	"phase": 0
	}],
	"spikes": [{
	"pos": Vector2(421, 877),
	"r": 16.0
	}, {
	"pos": Vector2(212, 841),
	"r": 16.0
	}],
	"stones": [[Vector2(700, 560), Vector2(460, 560), Vector2(460, 590), Vector2(700, 590)]]
	},
	# 403 Spiegel (aus 188)
	{
	"bombs": [{
	"pos": Vector2(200, 728)
	}, {
	"pos": Vector2(360, 728)
	}, {
	"pos": Vector2(500, 728)
	}],
	"boulders": [{
	"pos": Vector2(610, 468),
	"r": 50.0
	}],
	"bricks": [Rect2(20, 760, 680, 40)],
	"dough": [Rect2(20, 300, 680, 940)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(330, 450),
	"r": 22.0
	}, {
	"pos": Vector2(130, 450),
	"r": 28.0
	}, {
	"pos": Vector2(300, 1209),
	"r": 30.0
	}, {
	"pos": Vector2(480, 1201),
	"r": 38.0
	}, {
	"pos": Vector2(630, 1193),
	"r": 46.0
	}],
	"hero": {
	"pos": Vector2(360, 270),
	"r": 36.0
	},
	"hint": "Bomben und Stacheln!",
	"lasers": [{
	"a": Vector2(32, 1010),
	"b": Vector2(688, 1010),
	"off": 1.3,
	"on": 1.8,
	"phase": 0.3
	}],
	"spikes": [{
	"pos": Vector2(250, 600),
	"r": 18.0
	}, {
	"pos": Vector2(420, 600),
	"r": 18.0
	}, {
	"pos": Vector2(539, 897),
	"r": 16.0
	}, {
	"pos": Vector2(324, 859),
	"r": 16.0
	}],
	"stones": [[Vector2(700, 520), Vector2(480, 520), Vector2(480, 550), Vector2(700, 550)]]
	},
	# 404 Spiegel (aus 189)
	{
	"bees": [{
	"pos": Vector2(100, 1000),
	"speed": 67.0
	}],
	"bombs": [{
	"pos": Vector2(380, 668)
	}, {
	"pos": Vector2(140, 808)
	}],
	"boulders": [{
	"pos": Vector2(600, 508),
	"r": 50.0
	}],
	"bricks": [Rect2(20, 1000, 680, 40)],
	"dough": [Rect2(20, 300, 680, 940)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(120, 500),
	"r": 22.0
	}, {
	"pos": Vector2(470, 1209),
	"r": 26.0
	}, {
	"pos": Vector2(570, 1209),
	"r": 30.0
	}, {
	"pos": Vector2(360, 1201),
	"r": 38.0
	}, {
	"pos": Vector2(120, 1193),
	"r": 46.0
	}],
	"hero": {
	"pos": Vector2(360, 270),
	"r": 36.0
	},
	"hint": "Treppe, Laser, Biene!",
	"lasers": [{
	"a": Vector2(688, 940),
	"b": Vector2(32, 940),
	"off": 1.3,
	"on": 1.8,
	"phase": 0.6
	}],
	"spikes": [{
	"pos": Vector2(438, 493),
	"r": 16.0
	}, {
	"pos": Vector2(600, 725),
	"r": 16.0
	}],
	"stones": [[Vector2(700, 560), Vector2(500, 560), Vector2(500, 590), Vector2(700, 590)], [Vector2(480, 700), Vector2(280, 700), Vector2(280, 730), Vector2(480, 730)], [Vector2(260, 840), Vector2(20, 840), Vector2(20, 870), Vector2(260, 870)]]
	},
	# 405 Spiegel (aus 190)
	{
	"bombs": [{
	"pos": Vector2(520, 520)
	}, {
	"pos": Vector2(360, 520)
	}, {
	"pos": Vector2(200, 520)
	}],
	"bricks": [Rect2(450, 1000, 250, 40), Rect2(450, 1040, 40, 200), Rect2(20, 1000, 250, 40), Rect2(230, 1040, 40, 200)],
	"dough": [Rect2(20, 300, 680, 940)],
	"dough_color": Color(1, 1, 1, 1),
	"floor_holes": [{
	"w": 90,
	"x": 360.0
	}],
	"greens": [{
	"pos": Vector2(360, 780),
	"r": 24.0
	}, {
	"pos": Vector2(590, 700),
	"r": 30.0
	}, {
	"pos": Vector2(620, 1201),
	"r": 38.0
	}, {
	"pos": Vector2(110, 1193),
	"r": 46.0
	}],
	"hero": {
	"pos": Vector2(630, 270),
	"r": 36.0
	},
	"hint": "Nur zwei Bomben!",
	"lasers": [{
	"a": Vector2(688, 880),
	"b": Vector2(32, 880),
	"off": 1.3,
	"on": 1.8,
	"phase": 0.2
	}],
	"spikes": [{
	"pos": Vector2(218, 769),
	"r": 16.0
	}, {
	"pos": Vector2(146, 628),
	"r": 16.0
	}],
	"stones": []
	},
	# 406 Spiegel (aus 191)
	{
	"bees": [{
	"pos": Vector2(100, 1000),
	"speed": 67.0
	}],
	"bubbles": [{
	"pos": Vector2(475, 1160)
	}, {
	"pos": Vector2(275, 1100)
	}],
	"dough": [Rect2(20, 300, 680, 940)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(160, 1211),
	"r": 22.0
	}, {
	"pos": Vector2(620, 939),
	"r": 26.0
	}, {
	"pos": Vector2(100, 665),
	"r": 34.0
	}, {
	"pos": Vector2(570, 640),
	"r": 40.0
	}, {
	"pos": Vector2(80, 1191),
	"r": 46.0
	}],
	"hero": {
	"pos": Vector2(320, 270),
	"r": 36.0
	},
	"hint": "Blasen und Biene!",
	"spikes": [{
	"pos": Vector2(171, 436),
	"r": 16.0
	}, {
	"pos": Vector2(634, 1130),
	"r": 16.0
	}],
	"stones": [[Vector2(360, 520), Vector2(20, 520), Vector2(20, 550), Vector2(360, 550)], [Vector2(360, 550), Vector2(330, 550), Vector2(330, 730), Vector2(360, 730)], [Vector2(220, 700), Vector2(20, 700), Vector2(20, 730), Vector2(220, 730)], [Vector2(700, 800), Vector2(390, 800), Vector2(390, 830), Vector2(700, 830)], [Vector2(420, 830), Vector2(390, 830), Vector2(390, 1000), Vector2(420, 1000)], [Vector2(700, 970), Vector2(530, 970), Vector2(530, 1000), Vector2(700, 1000)]]
	},
	# 407 Spiegel (aus 192)
	{
	"boulders": [{
	"pos": Vector2(600, 508),
	"r": 50.0
	}, {
	"pos": Vector2(120, 508),
	"r": 50.0
	}],
	"dough": [Rect2(20, 300, 680, 940)],
	"dough_color": Color(1, 1, 1, 1),
	"floor_holes": [{
	"w": 80,
	"x": 570.0
	}, {
	"w": 80,
	"x": 420.0
	}, {
	"w": 80,
	"x": 270.0
	}, {
	"w": 80,
	"x": 120.0
	}],
	"greens": [{
	"pos": Vector2(360, 700),
	"r": 24.0
	}, {
	"pos": Vector2(50, 1211),
	"r": 28.0
	}, {
	"pos": Vector2(345, 1209),
	"r": 30.0
	}, {
	"pos": Vector2(590, 900),
	"r": 38.0
	}, {
	"pos": Vector2(160, 850),
	"r": 46.0
	}],
	"hero": {
	"pos": Vector2(360, 270),
	"r": 36.0
	},
	"hint": "Löcher und Laser!",
	"lasers": [{
	"a": Vector2(688, 1010),
	"b": Vector2(32, 1010),
	"off": 1.3,
	"on": 1.8,
	"phase": 0.5
	}],
	"spikes": [{
	"pos": Vector2(360, 560),
	"r": 18.0
	}, {
	"pos": Vector2(649, 1065),
	"r": 16.0
	}],
	"stones": [[Vector2(700, 560), Vector2(500, 560), Vector2(500, 590), Vector2(700, 590)], [Vector2(220, 560), Vector2(20, 560), Vector2(20, 590), Vector2(220, 590)]]
	},
	# 408 Spiegel (aus 193)
	{
	"bombs": [{
	"pos": Vector2(405, 868)
	}],
	"boulders": [{
	"pos": Vector2(650, 508),
	"r": 50.0
	}],
	"bricks": [Rect2(380, 900, 320, 40), Rect2(380, 940, 40, 300)],
	"dough": [Rect2(20, 300, 680, 940)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(150, 650),
	"r": 22.0
	}, {
	"pos": Vector2(150, 950),
	"r": 26.0
	}, {
	"pos": Vector2(90, 1209),
	"r": 30.0
	}, {
	"pos": Vector2(300, 1205),
	"r": 34.0
	}, {
	"pos": Vector2(500, 1201),
	"r": 40.0
	}, {
	"pos": Vector2(630, 1193),
	"r": 46.0
	}],
	"hero": {
	"pos": Vector2(360, 270),
	"r": 36.0
	},
	"hint": "Felsen, Bombe, Stacheln!",
	"lasers": [{
	"a": Vector2(32, 760),
	"b": Vector2(688, 760),
	"off": 1.3,
	"on": 1.8,
	"phase": 0.7
	}],
	"spikes": [{
	"pos": Vector2(250, 560),
	"r": 18.0
	}, {
	"pos": Vector2(522, 475),
	"r": 16.0
	}, {
	"pos": Vector2(256, 826),
	"r": 16.0
	}],
	"stones": [[Vector2(700, 560), Vector2(400, 560), Vector2(400, 590), Vector2(700, 590)]]
	},
	# 409 Spiegel (aus 194)
	{
	"bees": [{
	"pos": Vector2(100, 420),
	"speed": 73.0
	}],
	"carousels": [{
	"angle": 0.0,
	"pos": Vector2(360, 760),
	"r": 170.0,
	"speed": -46.0,
	"spokes": 4
	}],
	"dough": [Rect2(20, 300, 680, 940)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(289, 689),
	"r": 22.0
	}, {
	"pos": Vector2(431, 831),
	"r": 26.0
	}, {
	"pos": Vector2(600, 1205),
	"r": 32.0
	}, {
	"pos": Vector2(120, 1199),
	"r": 38.0
	}, {
	"pos": Vector2(360, 1195),
	"r": 44.0
	}],
	"hero": {
	"pos": Vector2(360, 270),
	"r": 36.0
	},
	"hint": "Rad, Laser, Biene!",
	"lasers": [{
	"a": Vector2(688, 1010),
	"b": Vector2(32, 1010),
	"off": 1.3,
	"on": 1.8,
	"phase": 0.5
	}],
	"spikes": [{
	"pos": Vector2(431, 689),
	"r": 22.0
	}, {
	"pos": Vector2(558, 504),
	"r": 16.0
	}, {
	"pos": Vector2(193, 556),
	"r": 16.0
	}],
	"stones": []
	},
	# 410 Spiegel (aus 195)
	{
	"bees": [{
	"pos": Vector2(620, 420),
	"speed": 73.0
	}],
	"bubbles": [{
	"pos": Vector2(445, 1000)
	}],
	"dough": [Rect2(20, 300, 680, 940)],
	"dough_color": Color(1, 1, 1, 1),
	"floor_holes": [{
	"w": 90,
	"x": 220.0
	}],
	"greens": [{
	"pos": Vector2(150, 620),
	"r": 22.0
	}, {
	"pos": Vector2(620, 669),
	"r": 28.0
	}, {
	"pos": Vector2(90, 1205),
	"r": 34.0
	}, {
	"pos": Vector2(590, 1193),
	"r": 40.0
	}, {
	"pos": Vector2(130, 950),
	"r": 46.0
	}],
	"hero": {
	"pos": Vector2(150, 270),
	"r": 36.0
	},
	"hint": "Blase, Loch, Biene!",
	"spikes": [{
	"pos": Vector2(605, 909),
	"r": 16.0
	}, {
	"pos": Vector2(608, 1030),
	"r": 16.0
	}],
	"stones": [[Vector2(700, 520), Vector2(360, 520), Vector2(360, 550), Vector2(700, 550)], [Vector2(390, 550), Vector2(360, 550), Vector2(360, 730), Vector2(390, 730)], [Vector2(700, 700), Vector2(500, 700), Vector2(500, 730), Vector2(700, 730)]]
	},
	# 411 Spiegel (aus 196)
	{
	"bees": [{
	"pos": Vector2(620, 1000),
	"speed": 73.0
	}],
	"bombs": [{
	"pos": Vector2(200, 528)
	}],
	"bricks": [Rect2(240, 880, 460, 40), Rect2(240, 920, 40, 320)],
	"dough": [Rect2(20, 300, 680, 940)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(560, 500),
	"r": 22.0
	}, {
	"pos": Vector2(110, 1000),
	"r": 28.0
	}, {
	"pos": Vector2(110, 1209),
	"r": 30.0
	}, {
	"pos": Vector2(420, 1201),
	"r": 38.0
	}, {
	"pos": Vector2(600, 1193),
	"r": 46.0
	}],
	"hero": {
	"pos": Vector2(130, 270),
	"r": 36.0
	},
	"hint": "Schubs, Laser, Biene!",
	"lasers": [{
	"a": Vector2(32, 760),
	"b": Vector2(688, 760),
	"off": 1.3,
	"on": 1.8,
	"phase": 0.4
	}],
	"spikes": [{
	"pos": Vector2(468, 1014),
	"r": 16.0
	}, {
	"pos": Vector2(622, 641),
	"r": 16.0
	}],
	"stones": [[Vector2(260, 560), Vector2(20, 560), Vector2(20, 590), Vector2(260, 590)]]
	},
	# 412 Spiegel (aus 197)
	{
	"boulders": [{
	"pos": Vector2(190, 503),
	"r": 55.0
	}],
	"dough": [Rect2(20, 300, 680, 940)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(130, 720),
	"r": 24.0
	}, {
	"pos": Vector2(600, 700),
	"r": 30.0
	}, {
	"pos": Vector2(600, 1201),
	"r": 38.0
	}, {
	"pos": Vector2(120, 1193),
	"r": 46.0
	}],
	"hero": {
	"pos": Vector2(130, 270),
	"r": 36.0
	},
	"hint": "Laser und Stacheln!",
	"lasers": [{
	"a": Vector2(360, 1238),
	"b": Vector2(360, 300),
	"off": 0.0,
	"on": 0.0,
	"phase": 0.0
	}, {
	"a": Vector2(32, 950),
	"b": Vector2(688, 950),
	"off": 1.0,
	"on": 2.0,
	"phase": 0.3
	}],
	"spikes": [{
	"pos": Vector2(600, 480),
	"r": 18.0
	}, {
	"pos": Vector2(491, 875),
	"r": 16.0
	}, {
	"pos": Vector2(415, 421),
	"r": 16.0
	}],
	"stones": [[Vector2(260, 560), Vector2(20, 560), Vector2(20, 590), Vector2(260, 590)]]
	},
	# 413 Spiegel (aus 198)
	{
	"bees": [{
	"pos": Vector2(620, 420),
	"speed": 73.0
	}],
	"bombs": [{
	"pos": Vector2(520, 728)
	}, {
	"pos": Vector2(360, 728)
	}, {
	"pos": Vector2(220, 728)
	}],
	"boulders": [{
	"pos": Vector2(110, 468),
	"r": 50.0
	}],
	"bricks": [Rect2(20, 760, 680, 40)],
	"dough": [Rect2(20, 300, 680, 940)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(390, 450),
	"r": 22.0
	}, {
	"pos": Vector2(420, 1209),
	"r": 30.0
	}, {
	"pos": Vector2(240, 1201),
	"r": 38.0
	}, {
	"pos": Vector2(90, 1193),
	"r": 46.0
	}],
	"hero": {
	"pos": Vector2(360, 270),
	"r": 36.0
	},
	"hint": "Kette, Laser, Biene!",
	"lasers": [{
	"a": Vector2(688, 1010),
	"b": Vector2(32, 1010),
	"off": 1.3,
	"on": 1.8,
	"phase": 0.3
	}],
	"spikes": [{
	"pos": Vector2(570, 574),
	"r": 16.0
	}, {
	"pos": Vector2(211, 925),
	"r": 16.0
	}],
	"stones": [[Vector2(240, 520), Vector2(20, 520), Vector2(20, 550), Vector2(240, 550)]]
	},
	# 414 Spiegel (aus 199)
	{
	"bombs": [{
	"pos": Vector2(340, 668)
	}, {
	"pos": Vector2(580, 808)
	}],
	"boulders": [{
	"pos": Vector2(120, 508),
	"r": 50.0
	}],
	"bricks": [Rect2(20, 1000, 680, 40)],
	"dough": [Rect2(20, 300, 680, 940)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(600, 500),
	"r": 24.0
	}, {
	"pos": Vector2(150, 1209),
	"r": 30.0
	}, {
	"pos": Vector2(360, 1201),
	"r": 38.0
	}, {
	"pos": Vector2(600, 1193),
	"r": 46.0
	}],
	"hero": {
	"pos": Vector2(360, 270),
	"r": 36.0
	},
	"hint": "Treppe, Laser, Stacheln!",
	"lasers": [{
	"a": Vector2(32, 940),
	"b": Vector2(688, 940),
	"off": 1.0,
	"on": 2.0,
	"phase": 0.6
	}],
	"spikes": [{
	"pos": Vector2(330, 500),
	"r": 18.0
	}, {
	"pos": Vector2(135, 776),
	"r": 16.0
	}, {
	"pos": Vector2(426, 572),
	"r": 16.0
	}],
	"stones": [[Vector2(220, 560), Vector2(20, 560), Vector2(20, 590), Vector2(220, 590)], [Vector2(440, 700), Vector2(240, 700), Vector2(240, 730), Vector2(440, 730)], [Vector2(700, 840), Vector2(460, 840), Vector2(460, 870), Vector2(700, 870)]]
	},
	# 415 Spiegel (aus 200)
	{
	"bombs": [{
	"pos": Vector2(580, 860)
	}],
	"bricks": [Rect2(460, 1060, 240, 40), Rect2(460, 1100, 40, 140)],
	"bubbles": [{
	"pos": Vector2(185, 1060)
	}],
	"carousels": [{
	"angle": 0.0,
	"pos": Vector2(490, 650),
	"r": 130.0,
	"speed": -35.0,
	"spokes": 3
	}],
	"dough": [Rect2(20, 300, 680, 940)],
	"dough_color": Color(1, 1, 1, 1),
	"floor_holes": [{
	"w": 90,
	"x": 360.0
	}],
	"greens": [{
	"pos": Vector2(455, 711),
	"r": 22.0
	}, {
	"pos": Vector2(80, 669),
	"r": 28.0
	}, {
	"pos": Vector2(120, 1205),
	"r": 34.0
	}, {
	"pos": Vector2(620, 1199),
	"r": 40.0
	}, {
	"pos": Vector2(260, 1193),
	"r": 46.0
	}],
	"hero": {
	"pos": Vector2(360, 270),
	"r": 36.0
	},
	"hint": "Level 200!",
	"lasers": [{
	"a": Vector2(688, 950),
	"b": Vector2(32, 950),
	"off": 1.0,
	"on": 2.0,
	"phase": 0
	}],
	"spikes": [{
	"pos": Vector2(560, 650),
	"r": 18.0
	}, {
	"pos": Vector2(540, 476),
	"r": 16.0
	}, {
	"pos": Vector2(219, 801),
	"r": 16.0
	}],
	"stones": [[Vector2(260, 520), Vector2(20, 520), Vector2(20, 550), Vector2(260, 550)], [Vector2(260, 550), Vector2(230, 550), Vector2(230, 730), Vector2(260, 730)], [Vector2(140, 700), Vector2(20, 700), Vector2(20, 730), Vector2(140, 730)]]
	},
	# 416 Spiegel (aus 234)
	{
	"bees": [{
	"pos": Vector2(100, 420),
	"speed": 80.0
	}],
	"bubbles": [{
	"pos": Vector2(275, 1000)
	}],
	"dough": [Rect2(20, 300, 680, 940)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(570, 620),
	"r": 22.0
	}, {
	"pos": Vector2(100, 669),
	"r": 28.0
	}, {
	"pos": Vector2(630, 1205),
	"r": 34.0
	}, {
	"pos": Vector2(130, 1193),
	"r": 40.0
	}, {
	"pos": Vector2(590, 950),
	"r": 46.0
	}],
	"hero": {
	"pos": Vector2(570, 270),
	"r": 36.0
	},
	"hint": "Blase und Laser und Biene!",
	"lasers": [{
	"a": Vector2(32, 850),
	"b": Vector2(328, 850),
	"off": 1.0,
	"on": 1.8,
	"phase": 0.0
	}],
	"spikes": [{
	"pos": Vector2(479, 496),
	"r": 16.0
	}, {
	"pos": Vector2(451, 829),
	"r": 16.0
	}],
	"stones": [[Vector2(360, 520), Vector2(20, 520), Vector2(20, 550), Vector2(360, 550)], [Vector2(360, 550), Vector2(330, 550), Vector2(330, 730), Vector2(360, 730)], [Vector2(220, 700), Vector2(20, 700), Vector2(20, 730), Vector2(220, 730)]]
	},
	# 417 Spiegel (aus 235)
	{
	"dough": [Rect2(20, 300, 680, 940)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(360, 880),
	"r": 22.0
	}, {
	"pos": Vector2(360, 1205),
	"r": 28.0
	}, {
	"pos": Vector2(610, 560),
	"r": 34.0
	}, {
	"pos": Vector2(110, 560),
	"r": 40.0
	}, {
	"pos": Vector2(360, 470),
	"r": 46.0
	}],
	"hero": {
	"pos": Vector2(520, 270),
	"r": 36.0
	},
	"hint": "Laser-V und Laser!",
	"lasers": [{
	"a": Vector2(680, 1236),
	"b": Vector2(440, 640),
	"off": 0.0,
	"on": 0.0,
	"phase": 0.0
	}, {
	"a": Vector2(40, 1236),
	"b": Vector2(280, 640),
	"off": 0.0,
	"on": 0.0,
	"phase": 0.0
	}, {
	"a": Vector2(688, 1100),
	"b": Vector2(32, 1100),
	"off": 1.0,
	"on": 2.1,
	"phase": 0.58
	}],
	"spikes": [{
	"pos": Vector2(635, 877),
	"r": 16.0
	}, {
	"pos": Vector2(201, 683),
	"r": 16.0
	}],
	"stones": []
	},
	# 418 Spiegel (aus 237)
	{
	"dough": [Rect2(20, 300, 680, 940)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(570, 500),
	"r": 22.0
	}, {
	"pos": Vector2(150, 500),
	"r": 26.0
	}, {
	"pos": Vector2(600, 1209),
	"r": 30.0
	}, {
	"pos": Vector2(360, 1205),
	"r": 34.0
	}, {
	"pos": Vector2(120, 1199),
	"r": 40.0
	}],
	"hero": {
	"pos": Vector2(360, 270),
	"r": 36.0
	},
	"hint": "Vorsicht, Stacheln!",
	"spikes": [{
	"pos": Vector2(600, 760),
	"r": 14.0
	}, {
	"pos": Vector2(360, 820),
	"r": 14.0
	}, {
	"pos": Vector2(120, 760),
	"r": 14.0
	}, {
	"pos": Vector2(600, 1000),
	"r": 14.0
	}, {
	"pos": Vector2(120, 1000),
	"r": 14.0
	}, {
	"pos": Vector2(344, 620),
	"r": 16.0
	}, {
	"pos": Vector2(552, 637),
	"r": 16.0
	}],
	"stones": [[Vector2(490, 640), Vector2(470, 640), Vector2(470, 1240), Vector2(490, 1240)], [Vector2(250, 640), Vector2(230, 640), Vector2(230, 1240), Vector2(250, 1240)]]
	},
	# 419 Spiegel (aus 238)
	{
	"bees": [{
	"pos": Vector2(360, 1100),
	"speed": 82.0
	}],
	"dough": [Rect2(20, 300, 680, 940)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(635, 725),
	"r": 22.0
	}, {
	"pos": Vector2(85, 725),
	"r": 26.0
	}, {
	"pos": Vector2(630, 1209),
	"r": 30.0
	}, {
	"pos": Vector2(630, 1000),
	"r": 34.0
	}, {
	"pos": Vector2(90, 1199),
	"r": 40.0
	}, {
	"pos": Vector2(90, 950),
	"r": 46.0
	}],
	"hero": {
	"pos": Vector2(630, 270),
	"r": 36.0
	},
	"hint": "Wanderlaser und Biene!",
	"lasers": [{
	"a": Vector2(360, 300),
	"b": Vector2(360, 1238),
	"move": Vector2(-190, 0),
	"off": 0.0,
	"on": 0.0,
	"period": 5.4,
	"phase": 0.0
	}],
	"spikes": [{
	"pos": Vector2(85, 552),
	"r": 16.0
	}, {
	"pos": Vector2(107, 428),
	"r": 16.0
	}],
	"stones": [[Vector2(700, 760), Vector2(580, 760), Vector2(580, 790), Vector2(700, 790)], [Vector2(140, 760), Vector2(20, 760), Vector2(20, 790), Vector2(140, 790)]]
	},
	# 420 Spiegel (aus 244)
	{
	"bees": [{
	"pos": Vector2(100, 1000),
	"speed": 84.0
	}],
	"bubbles": [{
	"pos": Vector2(475, 1160)
	}, {
	"pos": Vector2(275, 1100)
	}],
	"dough": [Rect2(20, 300, 680, 940)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(160, 1211),
	"r": 22.0
	}, {
	"pos": Vector2(620, 939),
	"r": 26.0
	}, {
	"pos": Vector2(100, 665),
	"r": 34.0
	}, {
	"pos": Vector2(570, 640),
	"r": 40.0
	}, {
	"pos": Vector2(80, 1191),
	"r": 46.0
	}],
	"hero": {
	"pos": Vector2(320, 270),
	"r": 36.0
	},
	"hint": "Zwei Blasen und Biene!",
	"spikes": [{
	"pos": Vector2(597, 1099),
	"r": 16.0
	}, {
	"pos": Vector2(407, 463),
	"r": 16.0
	}],
	"stones": [[Vector2(360, 520), Vector2(20, 520), Vector2(20, 550), Vector2(360, 550)], [Vector2(360, 550), Vector2(330, 550), Vector2(330, 730), Vector2(360, 730)], [Vector2(220, 700), Vector2(20, 700), Vector2(20, 730), Vector2(220, 730)], [Vector2(700, 800), Vector2(390, 800), Vector2(390, 830), Vector2(700, 830)], [Vector2(420, 830), Vector2(390, 830), Vector2(390, 1000), Vector2(420, 1000)], [Vector2(700, 970), Vector2(530, 970), Vector2(530, 1000), Vector2(700, 1000)]]
	},
	# 421 Spiegel (aus 248)
	{
	"dough": [Rect2(20, 300, 680, 940)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(150, 500),
	"r": 22.0
	}, {
	"pos": Vector2(560, 480),
	"r": 26.0
	}, {
	"pos": Vector2(110, 1209),
	"r": 30.0
	}, {
	"pos": Vector2(360, 1201),
	"r": 38.0
	}, {
	"pos": Vector2(610, 1193),
	"r": 46.0
	}],
	"hero": {
	"pos": Vector2(360, 270),
	"r": 36.0
	},
	"hint": "Wanderlaser und Stacheln!",
	"lasers": [{
	"a": Vector2(32, 760),
	"b": Vector2(688, 760),
	"move": Vector2(0, 120),
	"off": 0.0,
	"on": 0.0,
	"period": 4.5,
	"phase": 0.0
	}],
	"spikes": [{
	"pos": Vector2(360, 560),
	"r": 16.0
	}, {
	"pos": Vector2(320, 1052),
	"r": 16.0
	}, {
	"pos": Vector2(561, 968),
	"r": 16.0
	}],
	"stones": []
	},
	# 422 Spiegel (aus 249)
	{
	"bees": [{
	"pos": Vector2(620, 420),
	"speed": 86.0
	}],
	"bubbles": [{
	"pos": Vector2(445, 1000)
	}],
	"dough": [Rect2(20, 300, 680, 940)],
	"dough_color": Color(1, 1, 1, 1),
	"floor_holes": [{
	"w": 90,
	"x": 220.0
	}],
	"greens": [{
	"pos": Vector2(150, 620),
	"r": 22.0
	}, {
	"pos": Vector2(620, 669),
	"r": 28.0
	}, {
	"pos": Vector2(90, 1205),
	"r": 34.0
	}, {
	"pos": Vector2(590, 1193),
	"r": 40.0
	}, {
	"pos": Vector2(130, 950),
	"r": 46.0
	}],
	"hero": {
	"pos": Vector2(150, 270),
	"r": 36.0
	},
	"hint": "Blase und Loch und Biene!",
	"spikes": [{
	"pos": Vector2(475, 427),
	"r": 16.0
	}, {
	"pos": Vector2(531, 891),
	"r": 16.0
	}],
	"stones": [[Vector2(700, 520), Vector2(360, 520), Vector2(360, 550), Vector2(700, 550)], [Vector2(390, 550), Vector2(360, 550), Vector2(360, 730), Vector2(390, 730)], [Vector2(700, 700), Vector2(500, 700), Vector2(500, 730), Vector2(700, 730)]]
	},
	# 423 Spiegel (aus 250)
	{
	"bees": [{
	"pos": Vector2(100, 420),
	"speed": 84.0
	}],
	"bombs": [{
	"pos": Vector2(580, 860)
	}],
	"bricks": [Rect2(460, 1060, 240, 40), Rect2(460, 1100, 40, 140)],
	"bubbles": [{
	"pos": Vector2(185, 1060)
	}],
	"carousels": [{
	"angle": 0.0,
	"pos": Vector2(490, 650),
	"r": 130.0,
	"speed": -35.0,
	"spokes": 3
	}],
	"dough": [Rect2(20, 300, 680, 940)],
	"dough_color": Color(1, 1, 1, 1),
	"floor_holes": [{
	"w": 90,
	"x": 360.0
	}],
	"greens": [{
	"pos": Vector2(455, 711),
	"r": 22.0
	}, {
	"pos": Vector2(80, 669),
	"r": 28.0
	}, {
	"pos": Vector2(120, 1205),
	"r": 34.0
	}, {
	"pos": Vector2(620, 1199),
	"r": 40.0
	}, {
	"pos": Vector2(260, 1193),
	"r": 46.0
	}],
	"hero": {
	"pos": Vector2(360, 270),
	"r": 36.0
	},
	"hint": "Level 250!",
	"lasers": [{
	"a": Vector2(688, 950),
	"b": Vector2(32, 950),
	"off": 0.9,
	"on": 2.2,
	"phase": 0
	}],
	"spikes": [{
	"pos": Vector2(560, 650),
	"r": 18.0
	}, {
	"pos": Vector2(241, 793),
	"r": 16.0
	}, {
	"pos": Vector2(631, 457),
	"r": 16.0
	}],
	"stones": [[Vector2(260, 520), Vector2(20, 520), Vector2(20, 550), Vector2(260, 550)], [Vector2(260, 550), Vector2(230, 550), Vector2(230, 730), Vector2(260, 730)], [Vector2(140, 700), Vector2(20, 700), Vector2(20, 730), Vector2(140, 730)]]
	},
	# 424 Spiegel (aus 254)
	{
	"bees": [{
	"pos": Vector2(590, 1000),
	"speed": 66.0
	}],
	"boulders": [{
	"pos": Vector2(520, 440),
	"r": 44.0
	}],
	"dough": [Rect2(20, 300, 680, 940)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(520, 640),
	"r": 22.0
	}, {
	"pos": Vector2(190, 880),
	"r": 26.0
	}, {
	"pos": Vector2(160, 640),
	"r": 30.0
	}, {
	"pos": Vector2(610, 1205),
	"r": 36.0
	}, {
	"pos": Vector2(120, 1199),
	"r": 42.0
	}],
	"hero": {
	"pos": Vector2(160, 270),
	"r": 36.0
	},
	"hint": "Felsen in den Laser!",
	"lasers": [{
	"a": Vector2(688, 760),
	"b": Vector2(380, 760),
	"off": 0.0,
	"on": 0.0,
	"phase": 0.0
	}, {
	"a": Vector2(32, 1000),
	"b": Vector2(340, 1000),
	"off": 0.0,
	"on": 0.0,
	"phase": 0.0
	}],
	"spikes": [{
	"pos": Vector2(190, 1100),
	"r": 18.0
	}, {
	"pos": Vector2(247, 511),
	"r": 16.0
	}, {
	"pos": Vector2(89, 485),
	"r": 16.0
	}],
	"stones": [[Vector2(380, 520), Vector2(340, 520), Vector2(340, 1160), Vector2(380, 1160)]]
	},
	# 425 Spiegel (aus 255)
	{
	"bees": [{
	"pos": Vector2(100, 420),
	"speed": 67.0
	}],
	"dough": [Rect2(20, 300, 680, 940)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(550, 640),
	"r": 22.0
	}, {
	"pos": Vector2(170, 640),
	"r": 26.0
	}, {
	"pos": Vector2(500, 1000),
	"r": 30.0
	}, {
	"pos": Vector2(610, 1205),
	"r": 36.0
	}, {
	"pos": Vector2(220, 1000),
	"r": 40.0
	}, {
	"pos": Vector2(110, 1193),
	"r": 46.0
	}],
	"hero": {
	"pos": Vector2(360, 270),
	"r": 36.0
	},
	"hint": "Nicht in die Mitte!",
	"lasers": [{
	"a": Vector2(688, 1090),
	"b": Vector2(32, 1090),
	"off": 0.9,
	"on": 2.2,
	"phase": 1.48
	}],
	"spikes": [{
	"pos": Vector2(360, 720),
	"r": 18.0
	}, {
	"pos": Vector2(638, 962),
	"r": 16.0
	}, {
	"pos": Vector2(498, 770),
	"r": 16.0
	}],
	"stones": [[Vector2(669, 442), Vector2(409, 632), Vector2(391, 608), Vector2(651, 418)], [Vector2(69, 418), Vector2(329, 608), Vector2(311, 632), Vector2(51, 442)], [Vector2(375, 760), Vector2(345, 760), Vector2(345, 1100), Vector2(375, 1100)]]
	},
	# 426 Spiegel (aus 260)
	{
	"dough": [Rect2(20, 300, 680, 940)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(360, 880),
	"r": 22.0
	}, {
	"pos": Vector2(360, 1205),
	"r": 28.0
	}, {
	"pos": Vector2(610, 560),
	"r": 34.0
	}, {
	"pos": Vector2(110, 560),
	"r": 40.0
	}, {
	"pos": Vector2(360, 470),
	"r": 46.0
	}],
	"hero": {
	"pos": Vector2(520, 270),
	"r": 36.0
	},
	"hint": "Zwischen den Lasern!",
	"lasers": [{
	"a": Vector2(680, 1236),
	"b": Vector2(440, 640),
	"off": 0.0,
	"on": 0.0,
	"phase": 0.0
	}, {
	"a": Vector2(40, 1236),
	"b": Vector2(280, 640),
	"off": 0.0,
	"on": 0.0,
	"phase": 0.0
	}, {
	"a": Vector2(688, 1100),
	"b": Vector2(32, 1100),
	"off": 0.9,
	"on": 2.2,
	"phase": 1.33
	}],
	"spikes": [{
	"pos": Vector2(430, 1040),
	"r": 16.0
	}, {
	"pos": Vector2(118, 891),
	"r": 16.0
	}, {
	"pos": Vector2(122, 763),
	"r": 16.0
	}],
	"stones": []
	},
	# 427 Spiegel (aus 269)
	{
	"bees": [{
	"pos": Vector2(100, 1000),
	"speed": 73.0
	}],
	"bubbles": [{
	"pos": Vector2(475, 1160)
	}, {
	"pos": Vector2(275, 1100)
	}],
	"dough": [Rect2(20, 300, 680, 940)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(160, 1211),
	"r": 22.0
	}, {
	"pos": Vector2(620, 939),
	"r": 26.0
	}, {
	"pos": Vector2(100, 665),
	"r": 34.0
	}, {
	"pos": Vector2(570, 640),
	"r": 40.0
	}, {
	"pos": Vector2(80, 1191),
	"r": 46.0
	}],
	"hero": {
	"pos": Vector2(320, 270),
	"r": 36.0
	},
	"hint": "Zwei Blasen!",
	"lasers": [{
	"a": Vector2(688, 1060),
	"b": Vector2(32, 1060),
	"off": 0.9,
	"on": 2.2,
	"phase": 0.66
	}],
	"spikes": [{
	"pos": Vector2(640, 507),
	"r": 16.0
	}, {
	"pos": Vector2(82, 823),
	"r": 16.0
	}],
	"stones": [[Vector2(360, 520), Vector2(20, 520), Vector2(20, 550), Vector2(360, 550)], [Vector2(360, 550), Vector2(330, 550), Vector2(330, 730), Vector2(360, 730)], [Vector2(220, 700), Vector2(20, 700), Vector2(20, 730), Vector2(220, 730)], [Vector2(700, 800), Vector2(390, 800), Vector2(390, 830), Vector2(700, 830)], [Vector2(420, 830), Vector2(390, 830), Vector2(390, 1000), Vector2(420, 1000)], [Vector2(700, 970), Vector2(530, 970), Vector2(530, 1000), Vector2(700, 1000)]]
	},
	# 428 Spiegel (aus 272)
	{
	"bees": [{
	"pos": Vector2(620, 420),
	"speed": 74.0
	}],
	"dough": [Rect2(20, 300, 680, 940)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(250, 725),
	"r": 22.0
	}, {
	"pos": Vector2(470, 725),
	"r": 26.0
	}, {
	"pos": Vector2(110, 1205),
	"r": 34.0
	}, {
	"pos": Vector2(610, 1199),
	"r": 40.0
	}, {
	"pos": Vector2(360, 1195),
	"r": 46.0
	}],
	"hero": {
	"pos": Vector2(360, 270),
	"r": 36.0
	},
	"hint": "Wippe und Laser und Biene!",
	"lasers": [{
	"a": Vector2(32, 1040),
	"b": Vector2(688, 1040),
	"off": 0.9,
	"on": 2.2,
	"phase": 1.77
	}],
	"spikes": [{
	"pos": Vector2(625, 833),
	"r": 16.0
	}, {
	"pos": Vector2(622, 611),
	"r": 16.0
	}],
	"stones": [],
	"windmills": [{
	"angle": 0.0,
	"pos": Vector2(360, 760),
	"r": 190.0,
	"spokes": 2
	}]
	},
	# 429 Spiegel (aus 274)
	{
	"bees": [{
	"pos": Vector2(130, 1000),
	"speed": 75.0
	}],
	"boulders": [{
	"pos": Vector2(200, 440),
	"r": 44.0
	}],
	"dough": [Rect2(20, 300, 680, 940)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(200, 640),
	"r": 22.0
	}, {
	"pos": Vector2(530, 880),
	"r": 26.0
	}, {
	"pos": Vector2(560, 640),
	"r": 30.0
	}, {
	"pos": Vector2(110, 1205),
	"r": 36.0
	}, {
	"pos": Vector2(600, 1199),
	"r": 42.0
	}],
	"hero": {
	"pos": Vector2(560, 270),
	"r": 36.0
	},
	"hint": "Säule und Biene!",
	"lasers": [{
	"a": Vector2(32, 760),
	"b": Vector2(340, 760),
	"off": 0.0,
	"on": 0.0,
	"phase": 0.0
	}, {
	"a": Vector2(688, 1000),
	"b": Vector2(380, 1000),
	"off": 0.0,
	"on": 0.0,
	"phase": 0.0
	}],
	"spikes": [{
	"pos": Vector2(560, 438),
	"r": 16.0
	}, {
	"pos": Vector2(155, 828),
	"r": 16.0
	}],
	"stones": [[Vector2(380, 520), Vector2(340, 520), Vector2(340, 1160), Vector2(380, 1160)]]
	},
	# 430 Spiegel (aus 275)
	{
	"dough": [Rect2(20, 300, 680, 940)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(170, 640),
	"r": 22.0
	}, {
	"pos": Vector2(550, 640),
	"r": 26.0
	}, {
	"pos": Vector2(220, 1000),
	"r": 30.0
	}, {
	"pos": Vector2(110, 1205),
	"r": 36.0
	}, {
	"pos": Vector2(500, 1000),
	"r": 40.0
	}, {
	"pos": Vector2(610, 1193),
	"r": 46.0
	}],
	"hero": {
	"pos": Vector2(360, 270),
	"r": 36.0
	},
	"hint": "Y-Balken und Laser!",
	"lasers": [{
	"a": Vector2(32, 1090),
	"b": Vector2(688, 1090),
	"off": 0.9,
	"on": 2.2,
	"phase": 0.88
	}],
	"spikes": [{
	"pos": Vector2(360, 720),
	"r": 18.0
	}, {
	"pos": Vector2(644, 893),
	"r": 16.0
	}, {
	"pos": Vector2(207, 830),
	"r": 16.0
	}],
	"stones": [[Vector2(69, 418), Vector2(329, 608), Vector2(311, 632), Vector2(51, 442)], [Vector2(669, 442), Vector2(409, 632), Vector2(391, 608), Vector2(651, 418)], [Vector2(375, 760), Vector2(345, 760), Vector2(345, 1100), Vector2(375, 1100)]]
	},
	# 431 Spiegel (aus 276)
	{
	"bees": [{
	"pos": Vector2(620, 420),
	"speed": 76.0
	}],
	"dough": [Rect2(20, 300, 680, 940)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(290, 667),
	"r": 22.0
	}, {
	"pos": Vector2(430, 667),
	"r": 26.0
	}, {
	"pos": Vector2(120, 1205),
	"r": 32.0
	}, {
	"pos": Vector2(600, 1199),
	"r": 38.0
	}, {
	"pos": Vector2(360, 1195),
	"r": 44.0
	}],
	"hero": {
	"pos": Vector2(360, 270),
	"r": 36.0
	},
	"hint": "Das Windrad!",
	"lasers": [{
	"a": Vector2(32, 1010),
	"b": Vector2(688, 1010),
	"off": 0.9,
	"on": 2.2,
	"phase": 1.25
	}],
	"spikes": [{
	"pos": Vector2(137, 467),
	"r": 16.0
	}, {
	"pos": Vector2(432, 530),
	"r": 16.0
	}],
	"stones": [],
	"windmills": [{
	"angle": 0.0,
	"pos": Vector2(360, 700),
	"r": 130.0,
	"spokes": 4
	}]
	},
	# 432 Spiegel (aus 277)
	{
	"bees": [{
	"pos": Vector2(620, 380),
	"speed": 77.0
	}],
	"bombs": [{
	"pos": Vector2(405, 868)
	}],
	"boulders": [{
	"pos": Vector2(650, 508),
	"r": 50.0
	}],
	"bricks": [Rect2(380, 900, 320, 40), Rect2(380, 940, 40, 300)],
	"dough": [Rect2(20, 300, 680, 940)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(150, 650),
	"r": 22.0
	}, {
	"pos": Vector2(150, 950),
	"r": 26.0
	}, {
	"pos": Vector2(90, 1209),
	"r": 30.0
	}, {
	"pos": Vector2(300, 1205),
	"r": 34.0
	}, {
	"pos": Vector2(500, 1201),
	"r": 40.0
	}, {
	"pos": Vector2(630, 1193),
	"r": 46.0
	}],
	"hero": {
	"pos": Vector2(360, 270),
	"r": 36.0
	},
	"hint": "Felsen, Bombe, Kammer!",
	"lasers": [{
	"a": Vector2(32, 760),
	"b": Vector2(688, 760),
	"off": 0.9,
	"on": 2.2,
	"phase": 1.62
	}],
	"spikes": [{
	"pos": Vector2(250, 560),
	"r": 18.0
	}, {
	"pos": Vector2(493, 472),
	"r": 16.0
	}, {
	"pos": Vector2(340, 705),
	"r": 16.0
	}],
	"stones": [[Vector2(700, 560), Vector2(400, 560), Vector2(400, 590), Vector2(700, 590)]]
	},
	# 433 Spiegel (aus 278)
	{
	"dough": [Rect2(20, 300, 680, 940)],
	"dough_color": Color(1, 1, 1, 1),
	"floor_holes": [{
	"w": 80,
	"x": 230.0
	}],
	"greens": [{
	"pos": Vector2(150, 500),
	"r": 22.0
	}, {
	"pos": Vector2(560, 480),
	"r": 26.0
	}, {
	"pos": Vector2(110, 1209),
	"r": 30.0
	}, {
	"pos": Vector2(360, 1201),
	"r": 38.0
	}, {
	"pos": Vector2(610, 1193),
	"r": 46.0
	}],
	"hero": {
	"pos": Vector2(360, 270),
	"r": 36.0
	},
	"hint": "Der Laser wandert!",
	"lasers": [{
	"a": Vector2(32, 760),
	"b": Vector2(688, 760),
	"move": Vector2(0, 120),
	"off": 0.0,
	"on": 0.0,
	"period": 4.5,
	"phase": 0.0
	}],
	"spikes": [{
	"pos": Vector2(360, 560),
	"r": 16.0
	}, {
	"pos": Vector2(578, 939),
	"r": 16.0
	}, {
	"pos": Vector2(435, 935),
	"r": 16.0
	}],
	"stones": []
	},
	# 434 Spiegel (aus 279)
	{
	"bubbles": [{
	"pos": Vector2(445, 1000)
	}],
	"dough": [Rect2(20, 300, 680, 940)],
	"dough_color": Color(1, 1, 1, 1),
	"floor_holes": [{
	"w": 90,
	"x": 220.0
	}],
	"greens": [{
	"pos": Vector2(150, 620),
	"r": 22.0
	}, {
	"pos": Vector2(620, 669),
	"r": 28.0
	}, {
	"pos": Vector2(90, 1205),
	"r": 34.0
	}, {
	"pos": Vector2(590, 1193),
	"r": 40.0
	}, {
	"pos": Vector2(130, 950),
	"r": 46.0
	}],
	"hero": {
	"pos": Vector2(150, 270),
	"r": 36.0
	},
	"hint": "Blase und Laser und Loch!",
	"lasers": [{
	"a": Vector2(688, 850),
	"b": Vector2(392, 850),
	"off": 1.0,
	"on": 1.8,
	"phase": 0.0
	}],
	"spikes": [{
	"pos": Vector2(551, 451),
	"r": 16.0
	}, {
	"pos": Vector2(606, 931),
	"r": 16.0
	}],
	"stones": [[Vector2(700, 520), Vector2(360, 520), Vector2(360, 550), Vector2(700, 550)], [Vector2(390, 550), Vector2(360, 550), Vector2(360, 730), Vector2(390, 730)], [Vector2(700, 700), Vector2(500, 700), Vector2(500, 730), Vector2(700, 730)]]
	},
	# 435 Spiegel (aus 280)
	{
	"dough": [Rect2(20, 300, 680, 940)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(360, 880),
	"r": 22.0
	}, {
	"pos": Vector2(360, 1205),
	"r": 28.0
	}, {
	"pos": Vector2(110, 560),
	"r": 34.0
	}, {
	"pos": Vector2(610, 560),
	"r": 40.0
	}, {
	"pos": Vector2(360, 470),
	"r": 46.0
	}],
	"hero": {
	"pos": Vector2(200, 270),
	"r": 36.0
	},
	"hint": "Laser-V und Stacheln!",
	"lasers": [{
	"a": Vector2(40, 1236),
	"b": Vector2(280, 640),
	"off": 0.0,
	"on": 0.0,
	"phase": 0.0
	}, {
	"a": Vector2(680, 1236),
	"b": Vector2(440, 640),
	"off": 0.0,
	"on": 0.0,
	"phase": 0.0
	}],
	"spikes": [{
	"pos": Vector2(290, 1040),
	"r": 16.0
	}, {
	"pos": Vector2(624, 899),
	"r": 16.0
	}, {
	"pos": Vector2(547, 1067),
	"r": 16.0
	}],
	"stones": []
	},
	# 436 Spiegel (aus 281)
	{
	"bees": [{
	"pos": Vector2(620, 420),
	"speed": 78.0
	}],
	"carousels": [{
	"angle": 0.0,
	"pos": Vector2(360, 760),
	"r": 170.0,
	"speed": 44.0,
	"spokes": 4
	}],
	"dough": [Rect2(20, 300, 680, 940)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(431, 689),
	"r": 22.0
	}, {
	"pos": Vector2(289, 831),
	"r": 26.0
	}, {
	"pos": Vector2(120, 1205),
	"r": 32.0
	}, {
	"pos": Vector2(600, 1199),
	"r": 38.0
	}, {
	"pos": Vector2(360, 1195),
	"r": 44.0
	}],
	"hero": {
	"pos": Vector2(360, 270),
	"r": 36.0
	},
	"hint": "Das Rad dreht sich!",
	"lasers": [{
	"a": Vector2(32, 1010),
	"b": Vector2(688, 1010),
	"off": 0.9,
	"on": 2.2,
	"phase": 1.1
	}],
	"spikes": [{
	"pos": Vector2(510, 936),
	"r": 16.0
	}, {
	"pos": Vector2(96, 677),
	"r": 16.0
	}],
	"stones": []
	},
	# 437 Spiegel (aus 282)
	{
	"dough": [Rect2(20, 300, 680, 940)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(150, 500),
	"r": 22.0
	}, {
	"pos": Vector2(570, 500),
	"r": 26.0
	}, {
	"pos": Vector2(120, 1209),
	"r": 30.0
	}, {
	"pos": Vector2(360, 1205),
	"r": 34.0
	}, {
	"pos": Vector2(600, 1199),
	"r": 40.0
	}],
	"hero": {
	"pos": Vector2(360, 270),
	"r": 36.0
	},
	"hint": "Stachelschächte und Laser!",
	"lasers": [{
	"a": Vector2(32, 1100),
	"b": Vector2(688, 1100),
	"off": 0.9,
	"on": 2.2,
	"phase": 1.47
	}],
	"spikes": [{
	"pos": Vector2(120, 760),
	"r": 14.0
	}, {
	"pos": Vector2(360, 820),
	"r": 14.0
	}, {
	"pos": Vector2(600, 760),
	"r": 14.0
	}, {
	"pos": Vector2(120, 1000),
	"r": 14.0
	}, {
	"pos": Vector2(600, 1000),
	"r": 14.0
	}, {
	"pos": Vector2(384, 1044),
	"r": 16.0
	}, {
	"pos": Vector2(76, 888),
	"r": 16.0
	}],
	"stones": [[Vector2(250, 640), Vector2(230, 640), Vector2(230, 1240), Vector2(250, 1240)], [Vector2(490, 640), Vector2(470, 640), Vector2(470, 1240), Vector2(490, 1240)]]
	},
	# 438 Spiegel (aus 283)
	{
	"dough": [Rect2(20, 300, 680, 940)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(85, 725),
	"r": 22.0
	}, {
	"pos": Vector2(635, 725),
	"r": 26.0
	}, {
	"pos": Vector2(90, 1209),
	"r": 30.0
	}, {
	"pos": Vector2(90, 1000),
	"r": 34.0
	}, {
	"pos": Vector2(630, 1199),
	"r": 40.0
	}, {
	"pos": Vector2(630, 950),
	"r": 46.0
	}],
	"hero": {
	"pos": Vector2(90, 270),
	"r": 36.0
	},
	"hint": "Wanderlaser und Laser!",
	"lasers": [{
	"a": Vector2(360, 300),
	"b": Vector2(360, 1238),
	"move": Vector2(190, 0),
	"off": 0.0,
	"on": 0.0,
	"period": 5.4,
	"phase": 0.0
	}, {
	"a": Vector2(32, 880),
	"b": Vector2(688, 880),
	"off": 0.9,
	"on": 2.2,
	"phase": 1.84
	}],
	"spikes": [{
	"pos": Vector2(642, 450),
	"r": 16.0
	}, {
	"pos": Vector2(603, 591),
	"r": 16.0
	}],
	"stones": [[Vector2(140, 760), Vector2(20, 760), Vector2(20, 790), Vector2(140, 790)], [Vector2(700, 760), Vector2(580, 760), Vector2(580, 790), Vector2(700, 790)]]
	},
	# 439 Spiegel (aus 284)
	{
	"bees": [{
	"pos": Vector2(620, 1000),
	"speed": 80.0
	}],
	"bombs": [{
	"pos": Vector2(200, 528)
	}],
	"bricks": [Rect2(240, 880, 460, 40), Rect2(240, 920, 40, 320)],
	"dough": [Rect2(20, 300, 680, 940)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(560, 500),
	"r": 22.0
	}, {
	"pos": Vector2(110, 1000),
	"r": 28.0
	}, {
	"pos": Vector2(110, 1209),
	"r": 30.0
	}, {
	"pos": Vector2(420, 1201),
	"r": 38.0
	}, {
	"pos": Vector2(600, 1193),
	"r": 46.0
	}],
	"hero": {
	"pos": Vector2(130, 270),
	"r": 36.0
	},
	"hint": "Schubs die Bombe!",
	"spikes": [{
	"pos": Vector2(560, 700),
	"r": 20.0
	}, {
	"pos": Vector2(320, 620),
	"r": 16.0
	}, {
	"pos": Vector2(513, 812),
	"r": 16.0
	}],
	"stones": [[Vector2(260, 560), Vector2(20, 560), Vector2(20, 590), Vector2(260, 590)]]
	},
	# 440 Spiegel (aus 285)
	{
	"bees": [{
	"pos": Vector2(620, 420),
	"speed": 80.0
	}],
	"boulders": [{
	"pos": Vector2(190, 503),
	"r": 55.0
	}],
	"dough": [Rect2(20, 300, 680, 940)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(130, 720),
	"r": 22.0
	}, {
	"pos": Vector2(600, 700),
	"r": 26.0
	}, {
	"pos": Vector2(600, 1201),
	"r": 32.0
	}, {
	"pos": Vector2(120, 1193),
	"r": 38.0
	}, {
	"pos": Vector2(130, 1000),
	"r": 44.0
	}],
	"hero": {
	"pos": Vector2(130, 270),
	"r": 36.0
	},
	"hint": "Felsen vor den Laser!",
	"lasers": [{
	"a": Vector2(360, 1238),
	"b": Vector2(360, 300),
	"off": 0.0,
	"on": 0.0,
	"phase": 0.0
	}],
	"spikes": [{
	"pos": Vector2(600, 480),
	"r": 18.0
	}, {
	"pos": Vector2(282, 903),
	"r": 16.0
	}, {
	"pos": Vector2(431, 917),
	"r": 16.0
	}],
	"stones": [[Vector2(260, 560), Vector2(20, 560), Vector2(20, 590), Vector2(260, 590)]]
	},
	# 441 Spiegel (aus 286)
	{
	"bees": [{
	"pos": Vector2(100, 1000),
	"speed": 81.0
	}],
	"bombs": [{
	"pos": Vector2(200, 728)
	}, {
	"pos": Vector2(360, 728)
	}, {
	"pos": Vector2(500, 728)
	}],
	"boulders": [{
	"pos": Vector2(610, 468),
	"r": 50.0
	}],
	"bricks": [Rect2(20, 760, 680, 40)],
	"dough": [Rect2(20, 300, 680, 940)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(330, 450),
	"r": 22.0
	}, {
	"pos": Vector2(130, 450),
	"r": 28.0
	}, {
	"pos": Vector2(300, 1209),
	"r": 30.0
	}, {
	"pos": Vector2(480, 1201),
	"r": 38.0
	}, {
	"pos": Vector2(630, 1193),
	"r": 46.0
	}],
	"hero": {
	"pos": Vector2(360, 270),
	"r": 36.0
	},
	"hint": "Drei Bomben!",
	"lasers": [{
	"a": Vector2(32, 1010),
	"b": Vector2(688, 1010),
	"off": 0.9,
	"on": 2.2,
	"phase": 0.95
	}],
	"spikes": [{
	"pos": Vector2(420, 600),
	"r": 18.0
	}, {
	"pos": Vector2(537, 898),
	"r": 16.0
	}, {
	"pos": Vector2(377, 882),
	"r": 16.0
	}],
	"stones": [[Vector2(700, 520), Vector2(480, 520), Vector2(480, 550), Vector2(700, 550)]]
	},
	# 442 Spiegel (aus 287)
	{
	"bees": [{
	"pos": Vector2(620, 1000),
	"speed": 81.0
	}],
	"bombs": [{
	"pos": Vector2(340, 668)
	}, {
	"pos": Vector2(580, 808)
	}],
	"boulders": [{
	"pos": Vector2(120, 508),
	"r": 50.0
	}],
	"bricks": [Rect2(20, 1000, 680, 40)],
	"dough": [Rect2(20, 300, 680, 940)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(600, 500),
	"r": 22.0
	}, {
	"pos": Vector2(250, 1209),
	"r": 26.0
	}, {
	"pos": Vector2(150, 1209),
	"r": 30.0
	}, {
	"pos": Vector2(360, 1201),
	"r": 38.0
	}, {
	"pos": Vector2(600, 1193),
	"r": 46.0
	}],
	"hero": {
	"pos": Vector2(360, 270),
	"r": 36.0
	},
	"hint": "Die Bombentreppe!",
	"lasers": [{
	"a": Vector2(32, 940),
	"b": Vector2(688, 940),
	"off": 0.9,
	"on": 2.2,
	"phase": 1.32
	}],
	"spikes": [{
	"pos": Vector2(142, 645),
	"r": 16.0
	}, {
	"pos": Vector2(155, 843),
	"r": 16.0
	}],
	"stones": [[Vector2(220, 560), Vector2(20, 560), Vector2(20, 590), Vector2(220, 590)], [Vector2(440, 700), Vector2(240, 700), Vector2(240, 730), Vector2(440, 730)], [Vector2(700, 840), Vector2(460, 840), Vector2(460, 870), Vector2(700, 870)]]
	},
	# 443 Spiegel (aus 288)
	{
	"bees": [{
	"pos": Vector2(620, 420),
	"speed": 82.0
	}],
	"bombs": [{
	"pos": Vector2(200, 520)
	}, {
	"pos": Vector2(360, 520)
	}, {
	"pos": Vector2(520, 520)
	}],
	"bricks": [Rect2(20, 1000, 250, 40), Rect2(230, 1040, 40, 200), Rect2(450, 1000, 250, 40), Rect2(450, 1040, 40, 200)],
	"dough": [Rect2(20, 300, 680, 940)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(360, 800),
	"r": 22.0
	}, {
	"pos": Vector2(130, 700),
	"r": 28.0
	}, {
	"pos": Vector2(360, 1209),
	"r": 30.0
	}, {
	"pos": Vector2(100, 1201),
	"r": 40.0
	}, {
	"pos": Vector2(610, 1193),
	"r": 46.0
	}],
	"hero": {
	"pos": Vector2(90, 270),
	"r": 36.0
	},
	"hint": "Nicht die mittlere Bombe!",
	"lasers": [{
	"a": Vector2(32, 880),
	"b": Vector2(688, 880),
	"off": 0.9,
	"on": 2.2,
	"phase": 1.69
	}],
	"spikes": [{
	"pos": Vector2(559, 691),
	"r": 16.0
	}, {
	"pos": Vector2(638, 560),
	"r": 16.0
	}],
	"stones": []
	},
	# 444 Spiegel (aus 289)
	{
	"bubbles": [{
	"pos": Vector2(245, 1160)
	}, {
	"pos": Vector2(445, 1100)
	}],
	"dough": [Rect2(20, 300, 680, 940)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(560, 1211),
	"r": 22.0
	}, {
	"pos": Vector2(100, 939),
	"r": 26.0
	}, {
	"pos": Vector2(620, 665),
	"r": 34.0
	}, {
	"pos": Vector2(150, 640),
	"r": 40.0
	}, {
	"pos": Vector2(640, 1191),
	"r": 46.0
	}],
	"hero": {
	"pos": Vector2(400, 270),
	"r": 36.0
	},
	"hint": "Zwei Blasen und Laser!",
	"lasers": [{
	"a": Vector2(32, 1060),
	"b": Vector2(688, 1060),
	"off": 0.9,
	"on": 2.2,
	"phase": 0.06
	}],
	"spikes": [{
	"pos": Vector2(109, 1120),
	"r": 16.0
	}, {
	"pos": Vector2(72, 473),
	"r": 16.0
	}],
	"stones": [[Vector2(700, 520), Vector2(360, 520), Vector2(360, 550), Vector2(700, 550)], [Vector2(390, 550), Vector2(360, 550), Vector2(360, 730), Vector2(390, 730)], [Vector2(700, 700), Vector2(500, 700), Vector2(500, 730), Vector2(700, 730)], [Vector2(330, 800), Vector2(20, 800), Vector2(20, 830), Vector2(330, 830)], [Vector2(330, 830), Vector2(300, 830), Vector2(300, 1000), Vector2(330, 1000)], [Vector2(190, 970), Vector2(20, 970), Vector2(20, 1000), Vector2(190, 1000)]]
	},
	# 445 Spiegel (aus 290)
	{
	"bees": [{
	"pos": Vector2(620, 420),
	"speed": 82.0
	}],
	"boulders": [{
	"pos": Vector2(120, 508),
	"r": 50.0
	}, {
	"pos": Vector2(600, 508),
	"r": 50.0
	}],
	"dough": [Rect2(20, 300, 680, 940)],
	"dough_color": Color(1, 1, 1, 1),
	"floor_holes": [{
	"w": 80,
	"x": 150.0
	}, {
	"w": 80,
	"x": 300.0
	}, {
	"w": 80,
	"x": 450.0
	}, {
	"w": 80,
	"x": 600.0
	}],
	"greens": [{
	"pos": Vector2(360, 700),
	"r": 24.0
	}, {
	"pos": Vector2(670, 1211),
	"r": 28.0
	}, {
	"pos": Vector2(375, 1209),
	"r": 30.0
	}, {
	"pos": Vector2(130, 900),
	"r": 38.0
	}, {
	"pos": Vector2(560, 850),
	"r": 46.0
	}],
	"hero": {
	"pos": Vector2(360, 270),
	"r": 36.0
	},
	"hint": "Vorsicht, Löcher!",
	"lasers": [{
	"a": Vector2(32, 1010),
	"b": Vector2(688, 1010),
	"off": 0.9,
	"on": 2.2,
	"phase": 0.43
	}],
	"spikes": [{
	"pos": Vector2(71, 1075),
	"r": 16.0
	}],
	"stones": [[Vector2(220, 560), Vector2(20, 560), Vector2(20, 590), Vector2(220, 590)], [Vector2(700, 560), Vector2(500, 560), Vector2(500, 590), Vector2(700, 590)]]
	},
	# 446 Spiegel (aus 296)
	{
	"dough": [Rect2(20, 300, 680, 940)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(360, 900),
	"r": 22.0
	}, {
	"pos": Vector2(590, 470),
	"r": 26.0
	}, {
	"pos": Vector2(130, 470),
	"r": 30.0
	}, {
	"pos": Vector2(590, 1205),
	"r": 36.0
	}, {
	"pos": Vector2(120, 1199),
	"r": 42.0
	}, {
	"pos": Vector2(360, 1195),
	"r": 46.0
	}],
	"hero": {
	"pos": Vector2(360, 270),
	"r": 36.0
	},
	"hint": "Durch den Trichter!",
	"lasers": [{
	"a": Vector2(688, 1060),
	"b": Vector2(32, 1060),
	"off": 0.9,
	"on": 2.2,
	"phase": 0.65
	}],
	"spikes": [{
	"pos": Vector2(360, 640),
	"r": 16.0
	}, {
	"pos": Vector2(632, 851),
	"r": 16.0
	}, {
	"pos": Vector2(123, 897),
	"r": 16.0
	}],
	"stones": [[Vector2(700, 573), Vector2(440, 773), Vector2(420, 747), Vector2(680, 547)], [Vector2(40, 547), Vector2(300, 747), Vector2(280, 773), Vector2(20, 573)]]
	},
	# 447 Spiegel (aus 297)
	{
	"dough": [Rect2(20, 300, 680, 940)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(470, 725),
	"r": 22.0
	}, {
	"pos": Vector2(250, 725),
	"r": 26.0
	}, {
	"pos": Vector2(610, 1205),
	"r": 34.0
	}, {
	"pos": Vector2(110, 1199),
	"r": 40.0
	}, {
	"pos": Vector2(360, 1195),
	"r": 46.0
	}],
	"hero": {
	"pos": Vector2(360, 270),
	"r": 36.0
	},
	"hint": "Die Wippe kippt!",
	"lasers": [{
	"a": Vector2(688, 1040),
	"b": Vector2(32, 1040),
	"off": 0.9,
	"on": 2.2,
	"phase": 1.02
	}],
	"spikes": [{
	"pos": Vector2(610, 560),
	"r": 18.0
	}, {
	"pos": Vector2(118, 840),
	"r": 16.0
	}, {
	"pos": Vector2(562, 948),
	"r": 16.0
	}],
	"stones": [],
	"windmills": [{
	"angle": 0.0,
	"pos": Vector2(360, 760),
	"r": 190.0,
	"spokes": 2
	}]
	},
	# 448 Spiegel (aus 298)
	{
	"bees": [{
	"pos": Vector2(80, 700),
	"speed": 86.0
	}],
	"bombs": [{
	"pos": Vector2(200, 925)
	}],
	"bricks": [Rect2(140, 560, 440, 30), Rect2(140, 760, 440, 30), Rect2(140, 960, 440, 30)],
	"dough": [Rect2(20, 300, 680, 940)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(470, 525),
	"r": 22.0
	}, {
	"pos": Vector2(360, 725),
	"r": 26.0
	}, {
	"pos": Vector2(520, 925),
	"r": 30.0
	}, {
	"pos": Vector2(610, 1205),
	"r": 36.0
	}, {
	"pos": Vector2(110, 1195),
	"r": 44.0
	}],
	"hero": {
	"pos": Vector2(360, 270),
	"r": 36.0
	},
	"hint": "Drei Regale!",
	"spikes": [{
	"pos": Vector2(80, 500),
	"r": 16.0
	}, {
	"pos": Vector2(556, 671),
	"r": 16.0
	}, {
	"pos": Vector2(643, 500),
	"r": 16.0
	}],
	"stones": []
	},
	# 449 Spiegel (aus 299)
	{
	"boulders": [{
	"pos": Vector2(520, 440),
	"r": 44.0
	}],
	"dough": [Rect2(20, 300, 680, 940)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(520, 640),
	"r": 22.0
	}, {
	"pos": Vector2(190, 880),
	"r": 26.0
	}, {
	"pos": Vector2(160, 640),
	"r": 30.0
	}, {
	"pos": Vector2(610, 1205),
	"r": 36.0
	}, {
	"pos": Vector2(120, 1199),
	"r": 42.0
	}],
	"hero": {
	"pos": Vector2(160, 270),
	"r": 36.0
	},
	"hint": "Säule und Stacheln!",
	"lasers": [{
	"a": Vector2(688, 760),
	"b": Vector2(380, 760),
	"off": 0.0,
	"on": 0.0,
	"phase": 0.0
	}, {
	"a": Vector2(32, 1000),
	"b": Vector2(340, 1000),
	"off": 0.0,
	"on": 0.0,
	"phase": 0.0
	}],
	"spikes": [{
	"pos": Vector2(190, 1100),
	"r": 18.0
	}, {
	"pos": Vector2(150, 445),
	"r": 16.0
	}, {
	"pos": Vector2(516, 855),
	"r": 16.0
	}],
	"stones": [[Vector2(380, 520), Vector2(340, 520), Vector2(340, 1160), Vector2(380, 1160)]]
	},
	# 450 Spiegel (aus 300)
	{
	"bees": [{
	"pos": Vector2(100, 420),
	"speed": 87.0
	}],
	"dough": [Rect2(20, 300, 680, 940)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(550, 640),
	"r": 22.0
	}, {
	"pos": Vector2(170, 640),
	"r": 26.0
	}, {
	"pos": Vector2(500, 1000),
	"r": 30.0
	}, {
	"pos": Vector2(610, 1205),
	"r": 36.0
	}, {
	"pos": Vector2(220, 1000),
	"r": 40.0
	}, {
	"pos": Vector2(110, 1193),
	"r": 46.0
	}],
	"hero": {
	"pos": Vector2(360, 270),
	"r": 36.0
	},
	"hint": "Y-Balken und Biene!",
	"spikes": [{
	"pos": Vector2(360, 720),
	"r": 18.0
	}, {
	"pos": Vector2(95, 855),
	"r": 16.0
	}, {
	"pos": Vector2(629, 865),
	"r": 16.0
	}],
	"stones": [[Vector2(669, 442), Vector2(409, 632), Vector2(391, 608), Vector2(651, 418)], [Vector2(69, 418), Vector2(329, 608), Vector2(311, 632), Vector2(51, 442)], [Vector2(375, 760), Vector2(345, 760), Vector2(345, 1100), Vector2(375, 1100)]]
	},
	# 451 Spiegel (aus 302)
	{
	"bees": [{
	"pos": Vector2(100, 420),
	"speed": 79.0
	}, {
	"pos": Vector2(620, 420),
	"speed": 79.0
	}],
	"dough": [Rect2(20, 300, 680, 940)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(470, 725),
	"r": 22.0
	}, {
	"pos": Vector2(250, 725),
	"r": 26.0
	}, {
	"pos": Vector2(610, 1205),
	"r": 34.0
	}, {
	"pos": Vector2(110, 1199),
	"r": 40.0
	}, {
	"pos": Vector2(360, 1195),
	"r": 46.0
	}],
	"hero": {
	"pos": Vector2(360, 270),
	"r": 36.0
	},
	"hint": "Die Wippe kippt!",
	"spikes": [{
	"pos": Vector2(610, 560),
	"r": 18.0
	}, {
	"pos": Vector2(89, 775),
	"r": 16.0
	}],
	"stones": [],
	"windmills": [{
	"angle": 0.0,
	"pos": Vector2(360, 760),
	"r": 190.0,
	"spokes": 2
	}]
	},
	# 452 Spiegel (aus 304)
	{
	"bees": [{
	"pos": Vector2(590, 1000),
	"speed": 79.0
	}, {
	"pos": Vector2(620, 420),
	"speed": 79.0
	}],
	"boulders": [{
	"pos": Vector2(520, 440),
	"r": 44.0
	}],
	"dough": [Rect2(20, 300, 680, 940)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(520, 640),
	"r": 22.0
	}, {
	"pos": Vector2(190, 880),
	"r": 26.0
	}, {
	"pos": Vector2(160, 640),
	"r": 30.0
	}, {
	"pos": Vector2(610, 1205),
	"r": 36.0
	}, {
	"pos": Vector2(120, 1199),
	"r": 42.0
	}],
	"hero": {
	"pos": Vector2(160, 270),
	"r": 36.0
	},
	"hint": "Felsen in den Laser!",
	"lasers": [{
	"a": Vector2(688, 760),
	"b": Vector2(380, 760),
	"off": 0.0,
	"on": 0.0,
	"phase": 0.0
	}, {
	"a": Vector2(32, 1000),
	"b": Vector2(340, 1000),
	"off": 0.0,
	"on": 0.0,
	"phase": 0.0
	}],
	"spikes": [{
	"pos": Vector2(190, 1100),
	"r": 18.0
	}, {
	"pos": Vector2(151, 444),
	"r": 16.0
	}],
	"stones": [[Vector2(380, 520), Vector2(340, 520), Vector2(340, 1160), Vector2(380, 1160)]]
	},
	# 453 Spiegel (aus 306)
	{
	"bees": [{
	"pos": Vector2(100, 420),
	"speed": 80.0
	}, {
	"pos": Vector2(620, 420),
	"speed": 80.0
	}],
	"dough": [Rect2(20, 300, 680, 940)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(430, 667),
	"r": 22.0
	}, {
	"pos": Vector2(290, 667),
	"r": 26.0
	}, {
	"pos": Vector2(600, 1205),
	"r": 32.0
	}, {
	"pos": Vector2(120, 1199),
	"r": 38.0
	}, {
	"pos": Vector2(360, 1195),
	"r": 44.0
	}],
	"hero": {
	"pos": Vector2(360, 270),
	"r": 36.0
	},
	"hint": "Das Windrad!",
	"lasers": [{
	"a": Vector2(688, 1010),
	"b": Vector2(32, 1010),
	"off": 0.9,
	"on": 2.2,
	"phase": 1.85
	}],
	"spikes": [{
	"pos": Vector2(150, 460),
	"r": 16.0
	}, {
	"pos": Vector2(234, 936),
	"r": 16.0
	}],
	"stones": [],
	"windmills": [{
	"angle": 0.0,
	"pos": Vector2(360, 700),
	"r": 130.0,
	"spokes": 4
	}]
	},
	# 454 Spiegel (aus 308)
	{
	"dough": [Rect2(20, 300, 680, 940)],
	"dough_color": Color(1, 1, 1, 1),
	"floor_holes": [{
	"w": 80,
	"x": 490.0
	}],
	"greens": [{
	"pos": Vector2(570, 500),
	"r": 22.0
	}, {
	"pos": Vector2(160, 480),
	"r": 26.0
	}, {
	"pos": Vector2(610, 1209),
	"r": 30.0
	}, {
	"pos": Vector2(360, 1201),
	"r": 38.0
	}, {
	"pos": Vector2(110, 1193),
	"r": 46.0
	}],
	"hero": {
	"pos": Vector2(360, 270),
	"r": 36.0
	},
	"hint": "Der Laser wandert!",
	"lasers": [{
	"a": Vector2(688, 760),
	"b": Vector2(32, 760),
	"move": Vector2(0, 120),
	"off": 0.0,
	"on": 0.0,
	"period": 4.5,
	"phase": 0.0
	}, {
	"a": Vector2(688, 840),
	"b": Vector2(32, 840),
	"move": Vector2(0, 70),
	"off": 0.0,
	"on": 0.0,
	"period": 4.8,
	"phase": 0.0
	}],
	"spikes": [{
	"pos": Vector2(360, 560),
	"r": 16.0
	}, {
	"pos": Vector2(368, 1019),
	"r": 16.0
	}],
	"stones": []
	},
	# 455 Spiegel (aus 310)
	{
	"dough": [Rect2(20, 300, 680, 940)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(360, 880),
	"r": 22.0
	}, {
	"pos": Vector2(360, 1205),
	"r": 28.0
	}, {
	"pos": Vector2(610, 560),
	"r": 34.0
	}, {
	"pos": Vector2(110, 560),
	"r": 40.0
	}, {
	"pos": Vector2(360, 470),
	"r": 46.0
	}],
	"hero": {
	"pos": Vector2(520, 270),
	"r": 36.0
	},
	"hint": "Zwischen den Lasern!",
	"lasers": [{
	"a": Vector2(680, 1236),
	"b": Vector2(440, 640),
	"off": 0.0,
	"on": 0.0,
	"phase": 0.0
	}, {
	"a": Vector2(40, 1236),
	"b": Vector2(280, 640),
	"off": 0.0,
	"on": 0.0,
	"phase": 0.0
	}, {
	"a": Vector2(688, 1100),
	"b": Vector2(32, 1100),
	"off": 0.9,
	"on": 2.2,
	"phase": 1.33
	}],
	"spikes": [{
	"pos": Vector2(430, 1040),
	"r": 16.0
	}, {
	"pos": Vector2(194, 1031),
	"r": 16.0
	}],
	"stones": []
	},
	# 456 Spiegel (aus 312)
	{
	"dough": [Rect2(20, 300, 680, 940)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(570, 500),
	"r": 22.0
	}, {
	"pos": Vector2(150, 500),
	"r": 26.0
	}, {
	"pos": Vector2(600, 1209),
	"r": 30.0
	}, {
	"pos": Vector2(360, 1205),
	"r": 34.0
	}, {
	"pos": Vector2(120, 1199),
	"r": 40.0
	}],
	"hero": {
	"pos": Vector2(360, 270),
	"r": 36.0
	},
	"hint": "Vorsicht, Stacheln!",
	"lasers": [{
	"a": Vector2(688, 1100),
	"b": Vector2(32, 1100),
	"off": 0.9,
	"on": 2.2,
	"phase": 0.07
	}, {
	"a": Vector2(688, 840),
	"b": Vector2(32, 840),
	"move": Vector2(0, 70),
	"off": 0.0,
	"on": 0.0,
	"period": 4.8,
	"phase": 0.0
	}],
	"spikes": [{
	"pos": Vector2(600, 760),
	"r": 14.0
	}, {
	"pos": Vector2(360, 820),
	"r": 14.0
	}, {
	"pos": Vector2(120, 760),
	"r": 14.0
	}, {
	"pos": Vector2(600, 1000),
	"r": 14.0
	}, {
	"pos": Vector2(120, 1000),
	"r": 14.0
	}, {
	"pos": Vector2(355, 1043),
	"r": 16.0
	}],
	"stones": [[Vector2(490, 640), Vector2(470, 640), Vector2(470, 1240), Vector2(490, 1240)], [Vector2(250, 640), Vector2(230, 640), Vector2(230, 1240), Vector2(250, 1240)]]
	},
	# 457 Spiegel (aus 314)
	{
	"bees": [{
	"pos": Vector2(100, 1000),
	"speed": 81.0
	}],
	"bombs": [{
	"pos": Vector2(520, 528)
	}],
	"bricks": [Rect2(20, 880, 460, 40), Rect2(440, 920, 40, 320)],
	"dough": [Rect2(20, 300, 680, 940)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(160, 500),
	"r": 22.0
	}, {
	"pos": Vector2(610, 1000),
	"r": 28.0
	}, {
	"pos": Vector2(610, 1209),
	"r": 30.0
	}, {
	"pos": Vector2(300, 1201),
	"r": 38.0
	}, {
	"pos": Vector2(120, 1193),
	"r": 46.0
	}],
	"hero": {
	"pos": Vector2(590, 270),
	"r": 36.0
	},
	"hint": "Schubs die Bombe!",
	"lasers": [{
	"a": Vector2(688, 760),
	"b": Vector2(32, 760),
	"off": 0.9,
	"on": 2.2,
	"phase": 0.81
	}, {
	"a": Vector2(688, 840),
	"b": Vector2(32, 840),
	"move": Vector2(0, 70),
	"off": 0.0,
	"on": 0.0,
	"period": 4.7,
	"phase": 0.0
	}],
	"spikes": [{
	"pos": Vector2(160, 700),
	"r": 20.0
	}, {
	"pos": Vector2(573, 644),
	"r": 16.0
	}],
	"stones": [[Vector2(700, 560), Vector2(460, 560), Vector2(460, 590), Vector2(700, 590)]]
	},
	# 458 Spiegel (aus 316)
	{
	"bombs": [{
	"pos": Vector2(520, 728)
	}, {
	"pos": Vector2(360, 728)
	}, {
	"pos": Vector2(220, 728)
	}],
	"boulders": [{
	"pos": Vector2(110, 468),
	"r": 50.0
	}],
	"bricks": [Rect2(20, 760, 680, 40)],
	"dough": [Rect2(20, 300, 680, 940)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(390, 450),
	"r": 22.0
	}, {
	"pos": Vector2(590, 450),
	"r": 28.0
	}, {
	"pos": Vector2(420, 1209),
	"r": 30.0
	}, {
	"pos": Vector2(240, 1201),
	"r": 38.0
	}, {
	"pos": Vector2(90, 1193),
	"r": 46.0
	}],
	"hero": {
	"pos": Vector2(360, 270),
	"r": 36.0
	},
	"hint": "Drei Bomben!",
	"lasers": [{
	"a": Vector2(688, 1010),
	"b": Vector2(32, 1010),
	"off": 0.9,
	"on": 2.2,
	"phase": 1.55
	}, {
	"a": Vector2(688, 840),
	"b": Vector2(32, 840),
	"move": Vector2(0, 70),
	"off": 0.0,
	"on": 0.0,
	"period": 4.7,
	"phase": 0.0
	}],
	"spikes": [{
	"pos": Vector2(300, 600),
	"r": 18.0
	}, {
	"pos": Vector2(76, 627),
	"r": 16.0
	}],
	"stones": [[Vector2(240, 520), Vector2(20, 520), Vector2(20, 550), Vector2(240, 550)]]
	},
	# 459 Spiegel (aus 318)
	{
	"bees": [{
	"pos": Vector2(100, 420),
	"speed": 82.0
	}],
	"bombs": [{
	"pos": Vector2(520, 520)
	}, {
	"pos": Vector2(360, 520)
	}, {
	"pos": Vector2(200, 520)
	}],
	"bricks": [Rect2(450, 1000, 250, 40), Rect2(450, 1040, 40, 200), Rect2(20, 1000, 250, 40), Rect2(230, 1040, 40, 200)],
	"dough": [Rect2(20, 300, 680, 940)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(360, 800),
	"r": 22.0
	}, {
	"pos": Vector2(590, 700),
	"r": 28.0
	}, {
	"pos": Vector2(360, 1209),
	"r": 30.0
	}, {
	"pos": Vector2(620, 1201),
	"r": 40.0
	}, {
	"pos": Vector2(110, 1193),
	"r": 46.0
	}],
	"hero": {
	"pos": Vector2(630, 270),
	"r": 36.0
	},
	"hint": "Nicht die mittlere Bombe!",
	"lasers": [{
	"a": Vector2(688, 880),
	"b": Vector2(32, 880),
	"off": 0.9,
	"on": 2.2,
	"phase": 0.29
	}],
	"spikes": [{
	"pos": Vector2(133, 657),
	"r": 16.0
	}],
	"stones": []
	},
	# 460 Spiegel (aus 320)
	{
	"bees": [{
	"pos": Vector2(100, 420),
	"speed": 83.0
	}, {
	"pos": Vector2(620, 420),
	"speed": 83.0
	}],
	"boulders": [{
	"pos": Vector2(600, 508),
	"r": 50.0
	}, {
	"pos": Vector2(120, 508),
	"r": 50.0
	}],
	"dough": [Rect2(20, 300, 680, 940)],
	"dough_color": Color(1, 1, 1, 1),
	"floor_holes": [{
	"w": 80,
	"x": 570.0
	}, {
	"w": 80,
	"x": 420.0
	}, {
	"w": 80,
	"x": 270.0
	}, {
	"w": 80,
	"x": 120.0
	}],
	"greens": [{
	"pos": Vector2(360, 700),
	"r": 24.0
	}, {
	"pos": Vector2(50, 1211),
	"r": 28.0
	}, {
	"pos": Vector2(345, 1209),
	"r": 30.0
	}, {
	"pos": Vector2(590, 900),
	"r": 38.0
	}, {
	"pos": Vector2(160, 850),
	"r": 46.0
	}],
	"hero": {
	"pos": Vector2(360, 270),
	"r": 36.0
	},
	"hint": "Vorsicht, Löcher!",
	"lasers": [{
	"a": Vector2(688, 1010),
	"b": Vector2(32, 1010),
	"off": 0.9,
	"on": 2.2,
	"phase": 1.03
	}],
	"spikes": [{
	"pos": Vector2(650, 1141),
	"r": 16.0
	}],
	"stones": [[Vector2(700, 560), Vector2(500, 560), Vector2(500, 590), Vector2(700, 590)], [Vector2(220, 560), Vector2(20, 560), Vector2(20, 590), Vector2(220, 590)]]
	},
	# 461 Spiegel (aus 322)
	{
	"bees": [{
	"pos": Vector2(620, 420),
	"speed": 83.0
	}],
	"dough": [Rect2(20, 300, 680, 940)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(250, 725),
	"r": 22.0
	}, {
	"pos": Vector2(470, 725),
	"r": 26.0
	}, {
	"pos": Vector2(110, 1205),
	"r": 34.0
	}, {
	"pos": Vector2(610, 1199),
	"r": 40.0
	}, {
	"pos": Vector2(360, 1195),
	"r": 46.0
	}],
	"hero": {
	"pos": Vector2(360, 270),
	"r": 36.0
	},
	"hint": "Die Wippe kippt!",
	"lasers": [{
	"a": Vector2(32, 1040),
	"b": Vector2(688, 1040),
	"off": 0.9,
	"on": 2.2,
	"phase": 1.77
	}],
	"spikes": [{
	"pos": Vector2(110, 560),
	"r": 18.0
	}, {
	"pos": Vector2(620, 1060),
	"r": 16.0
	}, {
	"pos": Vector2(459, 487),
	"r": 16.0
	}],
	"stones": [],
	"windmills": [{
	"angle": 0.0,
	"pos": Vector2(360, 760),
	"r": 190.0,
	"spokes": 2
	}]
	},
	# 462 Spiegel (aus 324)
	{
	"bees": [{
	"pos": Vector2(130, 1000),
	"speed": 84.0
	}, {
	"pos": Vector2(100, 420),
	"speed": 84.0
	}],
	"boulders": [{
	"pos": Vector2(200, 440),
	"r": 44.0
	}],
	"dough": [Rect2(20, 300, 680, 940)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(200, 640),
	"r": 22.0
	}, {
	"pos": Vector2(530, 880),
	"r": 26.0
	}, {
	"pos": Vector2(560, 640),
	"r": 30.0
	}, {
	"pos": Vector2(110, 1205),
	"r": 36.0
	}, {
	"pos": Vector2(600, 1199),
	"r": 42.0
	}],
	"hero": {
	"pos": Vector2(560, 270),
	"r": 36.0
	},
	"hint": "Felsen in den Laser!",
	"lasers": [{
	"a": Vector2(32, 760),
	"b": Vector2(340, 760),
	"off": 0.0,
	"on": 0.0,
	"phase": 0.0
	}, {
	"a": Vector2(688, 1000),
	"b": Vector2(380, 1000),
	"off": 0.0,
	"on": 0.0,
	"phase": 0.0
	}],
	"spikes": [{
	"pos": Vector2(620, 1060),
	"r": 16.0
	}, {
	"pos": Vector2(208, 852),
	"r": 16.0
	}],
	"stones": [[Vector2(380, 520), Vector2(340, 520), Vector2(340, 1160), Vector2(380, 1160)]]
	},
	# 463 Spiegel (aus 326)
	{
	"bees": [{
	"pos": Vector2(620, 420),
	"speed": 84.0
	}],
	"dough": [Rect2(20, 300, 680, 940)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(290, 667),
	"r": 22.0
	}, {
	"pos": Vector2(430, 667),
	"r": 26.0
	}, {
	"pos": Vector2(120, 1205),
	"r": 32.0
	}, {
	"pos": Vector2(600, 1199),
	"r": 38.0
	}, {
	"pos": Vector2(360, 1195),
	"r": 44.0
	}],
	"hero": {
	"pos": Vector2(360, 270),
	"r": 36.0
	},
	"hint": "Das Windrad!",
	"lasers": [{
	"a": Vector2(32, 1010),
	"b": Vector2(688, 1010),
	"off": 0.9,
	"on": 2.2,
	"phase": 1.25
	}],
	"spikes": [{
	"pos": Vector2(570, 460),
	"r": 16.0
	}, {
	"pos": Vector2(113, 699),
	"r": 16.0
	}],
	"stones": [],
	"windmills": [{
	"angle": 0.0,
	"pos": Vector2(360, 700),
	"r": 130.0,
	"spokes": 4
	}]
	},
	# 464 Spiegel (aus 328)
	{
	"dough": [Rect2(20, 300, 680, 940)],
	"dough_color": Color(1, 1, 1, 1),
	"floor_holes": [{
	"w": 80,
	"x": 230.0
	}],
	"greens": [{
	"pos": Vector2(150, 500),
	"r": 22.0
	}, {
	"pos": Vector2(560, 480),
	"r": 26.0
	}, {
	"pos": Vector2(110, 1209),
	"r": 30.0
	}, {
	"pos": Vector2(360, 1201),
	"r": 38.0
	}, {
	"pos": Vector2(610, 1193),
	"r": 46.0
	}],
	"hero": {
	"pos": Vector2(360, 270),
	"r": 36.0
	},
	"hint": "Der Laser wandert!",
	"lasers": [{
	"a": Vector2(32, 760),
	"b": Vector2(688, 760),
	"move": Vector2(0, 120),
	"off": 0.0,
	"on": 0.0,
	"period": 4.5,
	"phase": 0.0
	}, {
	"a": Vector2(32, 840),
	"b": Vector2(688, 840),
	"move": Vector2(0, 70),
	"off": 0.0,
	"on": 0.0,
	"period": 4.5,
	"phase": 0.0
	}],
	"spikes": [{
	"pos": Vector2(620, 1060),
	"r": 16.0
	}, {
	"pos": Vector2(76, 1074),
	"r": 16.0
	}],
	"stones": []
	},
	# 465 Spiegel (aus 330)
	{
	"dough": [Rect2(20, 300, 680, 940)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(360, 880),
	"r": 22.0
	}, {
	"pos": Vector2(360, 1205),
	"r": 28.0
	}, {
	"pos": Vector2(110, 560),
	"r": 34.0
	}, {
	"pos": Vector2(610, 560),
	"r": 40.0
	}, {
	"pos": Vector2(360, 470),
	"r": 46.0
	}],
	"hero": {
	"pos": Vector2(200, 270),
	"r": 36.0
	},
	"hint": "Zwischen den Lasern!",
	"lasers": [{
	"a": Vector2(40, 1236),
	"b": Vector2(280, 640),
	"off": 0.0,
	"on": 0.0,
	"phase": 0.0
	}, {
	"a": Vector2(680, 1236),
	"b": Vector2(440, 640),
	"off": 0.0,
	"on": 0.0,
	"phase": 0.0
	}, {
	"a": Vector2(32, 1100),
	"b": Vector2(688, 1100),
	"off": 0.9,
	"on": 2.2,
	"phase": 0.73
	}],
	"spikes": [{
	"pos": Vector2(290, 1040),
	"r": 16.0
	}, {
	"pos": Vector2(613, 920),
	"r": 16.0
	}],
	"stones": []
	},
	# 466 Spiegel (aus 332)
	{
	"dough": [Rect2(20, 300, 680, 940)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(150, 500),
	"r": 22.0
	}, {
	"pos": Vector2(570, 500),
	"r": 26.0
	}, {
	"pos": Vector2(120, 1209),
	"r": 30.0
	}, {
	"pos": Vector2(360, 1205),
	"r": 34.0
	}, {
	"pos": Vector2(600, 1199),
	"r": 40.0
	}],
	"hero": {
	"pos": Vector2(360, 270),
	"r": 36.0
	},
	"hint": "Vorsicht, Stacheln!",
	"lasers": [{
	"a": Vector2(32, 1100),
	"b": Vector2(688, 1100),
	"off": 0.9,
	"on": 2.2,
	"phase": 1.47
	}, {
	"a": Vector2(32, 840),
	"b": Vector2(688, 840),
	"move": Vector2(0, 70),
	"off": 0.0,
	"on": 0.0,
	"period": 4.4,
	"phase": 0.0
	}],
	"spikes": [{
	"pos": Vector2(120, 760),
	"r": 14.0
	}, {
	"pos": Vector2(360, 820),
	"r": 14.0
	}, {
	"pos": Vector2(600, 760),
	"r": 14.0
	}, {
	"pos": Vector2(120, 1000),
	"r": 14.0
	}, {
	"pos": Vector2(600, 1000),
	"r": 14.0
	}, {
	"pos": Vector2(620, 1060),
	"r": 16.0
	}, {
	"pos": Vector2(304, 598),
	"r": 16.0
	}],
	"stones": [[Vector2(250, 640), Vector2(230, 640), Vector2(230, 1240), Vector2(250, 1240)], [Vector2(490, 640), Vector2(470, 640), Vector2(470, 1240), Vector2(490, 1240)]]
	},
	# 467 Spiegel (aus 334)
	{
	"bombs": [{
	"pos": Vector2(200, 528)
	}],
	"bricks": [Rect2(240, 880, 460, 40), Rect2(240, 920, 40, 320)],
	"dough": [Rect2(20, 300, 680, 940)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(560, 500),
	"r": 22.0
	}, {
	"pos": Vector2(110, 1000),
	"r": 28.0
	}, {
	"pos": Vector2(110, 1209),
	"r": 30.0
	}, {
	"pos": Vector2(420, 1201),
	"r": 38.0
	}, {
	"pos": Vector2(600, 1193),
	"r": 46.0
	}],
	"hero": {
	"pos": Vector2(130, 270),
	"r": 36.0
	},
	"hint": "Schubs die Bombe!",
	"lasers": [{
	"a": Vector2(32, 760),
	"b": Vector2(688, 760),
	"off": 0.9,
	"on": 2.2,
	"phase": 0.21
	}],
	"spikes": [{
	"pos": Vector2(560, 700),
	"r": 20.0
	}, {
	"pos": Vector2(620, 1060),
	"r": 16.0
	}, {
	"pos": Vector2(333, 501),
	"r": 16.0
	}],
	"stones": [[Vector2(260, 560), Vector2(20, 560), Vector2(20, 590), Vector2(260, 590)]]
	},
	# 468 Spiegel (aus 336)
	{
	"bees": [{
	"pos": Vector2(100, 1000),
	"speed": 86.0
	}],
	"bombs": [{
	"pos": Vector2(200, 728)
	}, {
	"pos": Vector2(360, 728)
	}, {
	"pos": Vector2(500, 728)
	}],
	"boulders": [{
	"pos": Vector2(610, 468),
	"r": 50.0
	}],
	"bricks": [Rect2(20, 760, 680, 40)],
	"dough": [Rect2(20, 300, 680, 940)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(330, 450),
	"r": 22.0
	}, {
	"pos": Vector2(130, 450),
	"r": 28.0
	}, {
	"pos": Vector2(300, 1209),
	"r": 30.0
	}, {
	"pos": Vector2(480, 1201),
	"r": 38.0
	}, {
	"pos": Vector2(630, 1193),
	"r": 46.0
	}],
	"hero": {
	"pos": Vector2(360, 270),
	"r": 36.0
	},
	"hint": "Drei Bomben!",
	"spikes": [{
	"pos": Vector2(250, 600),
	"r": 18.0
	}, {
	"pos": Vector2(620, 1060),
	"r": 16.0
	}, {
	"pos": Vector2(374, 896),
	"r": 16.0
	}],
	"stones": [[Vector2(700, 520), Vector2(480, 520), Vector2(480, 550), Vector2(700, 550)]]
	},
	# 469 Spiegel (aus 338)
	{
	"bees": [{
	"pos": Vector2(620, 420),
	"speed": 87.0
	}],
	"bombs": [{
	"pos": Vector2(200, 520)
	}, {
	"pos": Vector2(360, 520)
	}, {
	"pos": Vector2(520, 520)
	}],
	"bricks": [Rect2(20, 1000, 250, 40), Rect2(230, 1040, 40, 200), Rect2(450, 1000, 250, 40), Rect2(450, 1040, 40, 200)],
	"dough": [Rect2(20, 300, 680, 940)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(360, 800),
	"r": 22.0
	}, {
	"pos": Vector2(130, 700),
	"r": 28.0
	}, {
	"pos": Vector2(360, 1209),
	"r": 30.0
	}, {
	"pos": Vector2(100, 1201),
	"r": 40.0
	}, {
	"pos": Vector2(610, 1193),
	"r": 46.0
	}],
	"hero": {
	"pos": Vector2(90, 270),
	"r": 36.0
	},
	"hint": "Nicht die mittlere Bombe!",
	"spikes": [{
	"pos": Vector2(600, 700),
	"r": 20.0
	}, {
	"pos": Vector2(620, 1060),
	"r": 16.0
	}, {
	"pos": Vector2(402, 658),
	"r": 16.0
	}],
	"stones": []
	},
	# 470 Spiegel (aus 340)
	{
	"bees": [{
	"pos": Vector2(620, 420),
	"speed": 87.0
	}, {
	"pos": Vector2(100, 420),
	"speed": 87.0
	}],
	"boulders": [{
	"pos": Vector2(120, 508),
	"r": 50.0
	}, {
	"pos": Vector2(600, 508),
	"r": 50.0
	}],
	"dough": [Rect2(20, 300, 680, 940)],
	"dough_color": Color(1, 1, 1, 1),
	"floor_holes": [{
	"w": 80,
	"x": 150.0
	}, {
	"w": 80,
	"x": 300.0
	}, {
	"w": 80,
	"x": 450.0
	}, {
	"w": 80,
	"x": 600.0
	}],
	"greens": [{
	"pos": Vector2(360, 700),
	"r": 24.0
	}, {
	"pos": Vector2(670, 1211),
	"r": 28.0
	}, {
	"pos": Vector2(375, 1209),
	"r": 30.0
	}, {
	"pos": Vector2(130, 900),
	"r": 38.0
	}, {
	"pos": Vector2(560, 850),
	"r": 46.0
	}],
	"hero": {
	"pos": Vector2(360, 270),
	"r": 36.0
	},
	"hint": "Vorsicht, Löcher!",
	"lasers": [{
	"a": Vector2(32, 1010),
	"b": Vector2(688, 1010),
	"off": 0.9,
	"on": 2.2,
	"phase": 0.43
	}],
	"spikes": [{
	"pos": Vector2(620, 1060),
	"r": 16.0
	}],
	"stones": [[Vector2(220, 560), Vector2(20, 560), Vector2(20, 590), Vector2(220, 590)], [Vector2(700, 560), Vector2(500, 560), Vector2(500, 590), Vector2(700, 590)]]
	},
	# 471 Spiegel (aus 342)
	{
	"bees": [{
	"pos": Vector2(620, 420),
	"speed": 88.0
	}],
	"dough": [Rect2(20, 300, 680, 940)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(470, 725),
	"r": 22.0
	}, {
	"pos": Vector2(250, 725),
	"r": 26.0
	}, {
	"pos": Vector2(610, 1205),
	"r": 34.0
	}, {
	"pos": Vector2(110, 1199),
	"r": 40.0
	}, {
	"pos": Vector2(360, 1195),
	"r": 46.0
	}],
	"hero": {
	"pos": Vector2(360, 270),
	"r": 36.0
	},
	"hint": "Die Wippe kippt!",
	"lasers": [{
	"a": Vector2(688, 1040),
	"b": Vector2(32, 1040),
	"off": 0.9,
	"on": 2.2,
	"phase": 1.17
	}],
	"spikes": [{
	"pos": Vector2(100, 1060),
	"r": 16.0
	}, {
	"pos": Vector2(620, 760),
	"r": 16.0
	}, {
	"pos": Vector2(112, 733),
	"r": 16.0
	}],
	"stones": [],
	"windmills": [{
	"angle": 0.0,
	"pos": Vector2(360, 760),
	"r": 190.0,
	"spokes": 2
	}]
	},
	# 472 Spiegel (aus 344)
	{
	"bees": [{
	"pos": Vector2(590, 1000),
	"speed": 88.0
	}, {
	"pos": Vector2(620, 420),
	"speed": 88.0
	}],
	"boulders": [{
	"pos": Vector2(520, 440),
	"r": 44.0
	}],
	"dough": [Rect2(20, 300, 680, 940)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(520, 640),
	"r": 22.0
	}, {
	"pos": Vector2(190, 880),
	"r": 26.0
	}, {
	"pos": Vector2(160, 640),
	"r": 30.0
	}, {
	"pos": Vector2(610, 1205),
	"r": 36.0
	}, {
	"pos": Vector2(120, 1199),
	"r": 42.0
	}],
	"hero": {
	"pos": Vector2(160, 270),
	"r": 36.0
	},
	"hint": "Felsen in den Laser!",
	"lasers": [{
	"a": Vector2(688, 760),
	"b": Vector2(380, 760),
	"off": 0.0,
	"on": 0.0,
	"phase": 0.0
	}, {
	"a": Vector2(32, 1000),
	"b": Vector2(340, 1000),
	"off": 0.0,
	"on": 0.0,
	"phase": 0.0
	}],
	"spikes": [{
	"pos": Vector2(190, 1100),
	"r": 18.0
	}, {
	"pos": Vector2(100, 1060),
	"r": 16.0
	}, {
	"pos": Vector2(495, 897),
	"r": 16.0
	}],
	"stones": [[Vector2(380, 520), Vector2(340, 520), Vector2(340, 1160), Vector2(380, 1160)]]
	},
	# 473 Spiegel (aus 346)
	{
	"bees": [{
	"pos": Vector2(100, 420),
	"speed": 88.0
	}, {
	"pos": Vector2(620, 420),
	"speed": 88.0
	}],
	"dough": [Rect2(20, 300, 680, 940)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(430, 667),
	"r": 22.0
	}, {
	"pos": Vector2(290, 667),
	"r": 26.0
	}, {
	"pos": Vector2(600, 1205),
	"r": 32.0
	}, {
	"pos": Vector2(120, 1199),
	"r": 38.0
	}, {
	"pos": Vector2(360, 1195),
	"r": 44.0
	}],
	"hero": {
	"pos": Vector2(360, 270),
	"r": 36.0
	},
	"hint": "Das Windrad!",
	"lasers": [{
	"a": Vector2(688, 1010),
	"b": Vector2(32, 1010),
	"off": 0.9,
	"on": 2.2,
	"phase": 0.65
	}],
	"spikes": [{
	"pos": Vector2(150, 460),
	"r": 16.0
	}, {
	"pos": Vector2(174, 915),
	"r": 16.0
	}],
	"stones": [],
	"windmills": [{
	"angle": 0.0,
	"pos": Vector2(360, 700),
	"r": 130.0,
	"spokes": 4
	}]
	},
	# 474 Spiegel (aus 348)
	{
	"dough": [Rect2(20, 300, 680, 940)],
	"dough_color": Color(1, 1, 1, 1),
	"floor_holes": [{
	"w": 80,
	"x": 490.0
	}],
	"greens": [{
	"pos": Vector2(570, 500),
	"r": 22.0
	}, {
	"pos": Vector2(160, 480),
	"r": 26.0
	}, {
	"pos": Vector2(610, 1209),
	"r": 30.0
	}, {
	"pos": Vector2(360, 1201),
	"r": 38.0
	}, {
	"pos": Vector2(110, 1193),
	"r": 46.0
	}],
	"hero": {
	"pos": Vector2(360, 270),
	"r": 36.0
	},
	"hint": "Der Laser wandert!",
	"lasers": [{
	"a": Vector2(688, 760),
	"b": Vector2(32, 760),
	"move": Vector2(0, 120),
	"off": 0.0,
	"on": 0.0,
	"period": 4.5,
	"phase": 0.0
	}],
	"spikes": [{
	"pos": Vector2(360, 560),
	"r": 16.0
	}, {
	"pos": Vector2(100, 1060),
	"r": 16.0
	}, {
	"pos": Vector2(620, 760),
	"r": 16.0
	}, {
	"pos": Vector2(280, 957),
	"r": 16.0
	}],
	"stones": []
	},
	# 475 Spiegel (aus 350)
	{
	"dough": [Rect2(20, 300, 680, 940)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(360, 880),
	"r": 22.0
	}, {
	"pos": Vector2(360, 1205),
	"r": 28.0
	}, {
	"pos": Vector2(610, 560),
	"r": 34.0
	}, {
	"pos": Vector2(110, 560),
	"r": 40.0
	}, {
	"pos": Vector2(360, 470),
	"r": 46.0
	}],
	"hero": {
	"pos": Vector2(520, 270),
	"r": 36.0
	},
	"hint": "Zwischen den Lasern!",
	"lasers": [{
	"a": Vector2(680, 1236),
	"b": Vector2(440, 640),
	"off": 0.0,
	"on": 0.0,
	"phase": 0.0
	}, {
	"a": Vector2(40, 1236),
	"b": Vector2(280, 640),
	"off": 0.0,
	"on": 0.0,
	"phase": 0.0
	}, {
	"a": Vector2(688, 1100),
	"b": Vector2(32, 1100),
	"off": 0.9,
	"on": 2.2,
	"phase": 0.13
	}],
	"spikes": [{
	"pos": Vector2(430, 1040),
	"r": 16.0
	}, {
	"pos": Vector2(620, 760),
	"r": 16.0
	}, {
	"pos": Vector2(212, 1040),
	"r": 16.0
	}],
	"stones": []
	},
	# 476 Spiegel (aus 352)
	{
	"dough": [Rect2(20, 300, 680, 940)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(570, 500),
	"r": 22.0
	}, {
	"pos": Vector2(150, 500),
	"r": 26.0
	}, {
	"pos": Vector2(600, 1209),
	"r": 30.0
	}, {
	"pos": Vector2(360, 1205),
	"r": 34.0
	}, {
	"pos": Vector2(120, 1199),
	"r": 40.0
	}],
	"hero": {
	"pos": Vector2(360, 270),
	"r": 36.0
	},
	"hint": "Vorsicht, Stacheln!",
	"lasers": [{
	"a": Vector2(688, 1100),
	"b": Vector2(32, 1100),
	"off": 0.9,
	"on": 2.2,
	"phase": 0.87
	}, {
	"a": Vector2(688, 840),
	"b": Vector2(32, 840),
	"move": Vector2(0, 70),
	"off": 0.0,
	"on": 0.0,
	"period": 4.0,
	"phase": 0.0
	}],
	"spikes": [{
	"pos": Vector2(600, 760),
	"r": 14.0
	}, {
	"pos": Vector2(360, 820),
	"r": 14.0
	}, {
	"pos": Vector2(120, 760),
	"r": 14.0
	}, {
	"pos": Vector2(600, 1000),
	"r": 14.0
	}, {
	"pos": Vector2(120, 1000),
	"r": 14.0
	}, {
	"pos": Vector2(100, 1060),
	"r": 16.0
	}, {
	"pos": Vector2(366, 618),
	"r": 16.0
	}, {
	"pos": Vector2(327, 1045),
	"r": 16.0
	}],
	"stones": [[Vector2(490, 640), Vector2(470, 640), Vector2(470, 1240), Vector2(490, 1240)], [Vector2(250, 640), Vector2(230, 640), Vector2(230, 1240), Vector2(250, 1240)]]
	},
	# 477 Spiegel (aus 354)
	{
	"bombs": [{
	"pos": Vector2(520, 528)
	}],
	"bricks": [Rect2(20, 880, 460, 40), Rect2(440, 920, 40, 320)],
	"dough": [Rect2(20, 300, 680, 940)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(160, 500),
	"r": 22.0
	}, {
	"pos": Vector2(610, 1000),
	"r": 28.0
	}, {
	"pos": Vector2(610, 1209),
	"r": 30.0
	}, {
	"pos": Vector2(300, 1201),
	"r": 38.0
	}, {
	"pos": Vector2(120, 1193),
	"r": 46.0
	}],
	"hero": {
	"pos": Vector2(590, 270),
	"r": 36.0
	},
	"hint": "Schubs die Bombe!",
	"lasers": [{
	"a": Vector2(688, 760),
	"b": Vector2(32, 760),
	"off": 0.9,
	"on": 2.2,
	"phase": 1.61
	}, {
	"a": Vector2(688, 840),
	"b": Vector2(32, 840),
	"move": Vector2(0, 70),
	"off": 0.0,
	"on": 0.0,
	"period": 4.0,
	"phase": 0.0
	}],
	"spikes": [{
	"pos": Vector2(160, 700),
	"r": 20.0
	}, {
	"pos": Vector2(100, 1060),
	"r": 16.0
	}, {
	"pos": Vector2(624, 644),
	"r": 16.0
	}, {
	"pos": Vector2(604, 442),
	"r": 16.0
	}],
	"stones": [[Vector2(700, 560), Vector2(460, 560), Vector2(460, 590), Vector2(700, 590)]]
	},
	# 478 Spiegel (aus 356)
	{
	"bees": [{
	"pos": Vector2(620, 1000),
	"speed": 91.0
	}],
	"bombs": [{
	"pos": Vector2(520, 728)
	}, {
	"pos": Vector2(360, 728)
	}, {
	"pos": Vector2(220, 728)
	}],
	"boulders": [{
	"pos": Vector2(110, 468),
	"r": 50.0
	}],
	"bricks": [Rect2(20, 760, 680, 40)],
	"dough": [Rect2(20, 300, 680, 940)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(390, 450),
	"r": 22.0
	}, {
	"pos": Vector2(590, 450),
	"r": 28.0
	}, {
	"pos": Vector2(420, 1209),
	"r": 30.0
	}, {
	"pos": Vector2(240, 1201),
	"r": 38.0
	}, {
	"pos": Vector2(90, 1193),
	"r": 46.0
	}],
	"hero": {
	"pos": Vector2(360, 270),
	"r": 36.0
	},
	"hint": "Drei Bomben!",
	"lasers": [{
	"a": Vector2(688, 1010),
	"b": Vector2(32, 1010),
	"off": 0.9,
	"on": 2.2,
	"phase": 0.35
	}],
	"spikes": [{
	"pos": Vector2(470, 600),
	"r": 18.0
	}, {
	"pos": Vector2(300, 600),
	"r": 18.0
	}, {
	"pos": Vector2(130, 863),
	"r": 16.0
	}, {
	"pos": Vector2(233, 461),
	"r": 16.0
	}],
	"stones": [[Vector2(240, 520), Vector2(20, 520), Vector2(20, 550), Vector2(240, 550)]]
	},
	# 479 Spiegel (aus 358)
	{
	"bees": [{
	"pos": Vector2(100, 420),
	"speed": 91.0
	}],
	"bombs": [{
	"pos": Vector2(520, 520)
	}, {
	"pos": Vector2(360, 520)
	}, {
	"pos": Vector2(200, 520)
	}],
	"bricks": [Rect2(450, 1000, 250, 40), Rect2(450, 1040, 40, 200), Rect2(20, 1000, 250, 40), Rect2(230, 1040, 40, 200)],
	"dough": [Rect2(20, 300, 680, 940)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(360, 800),
	"r": 22.0
	}, {
	"pos": Vector2(590, 700),
	"r": 28.0
	}, {
	"pos": Vector2(360, 1209),
	"r": 30.0
	}, {
	"pos": Vector2(620, 1201),
	"r": 40.0
	}, {
	"pos": Vector2(110, 1193),
	"r": 46.0
	}],
	"hero": {
	"pos": Vector2(630, 270),
	"r": 36.0
	},
	"hint": "Nicht die mittlere Bombe!",
	"lasers": [{
	"a": Vector2(688, 880),
	"b": Vector2(32, 880),
	"off": 0.9,
	"on": 2.2,
	"phase": 1.09
	}],
	"spikes": [{
	"pos": Vector2(620, 760),
	"r": 16.0
	}, {
	"pos": Vector2(169, 644),
	"r": 16.0
	}, {
	"pos": Vector2(641, 534),
	"r": 16.0
	}],
	"stones": []
	},
	# 480 Spiegel (aus 360)
	{
	"bees": [{
	"pos": Vector2(100, 420),
	"speed": 92.0
	}, {
	"pos": Vector2(620, 420),
	"speed": 92.0
	}],
	"boulders": [{
	"pos": Vector2(600, 508),
	"r": 50.0
	}, {
	"pos": Vector2(120, 508),
	"r": 50.0
	}],
	"dough": [Rect2(20, 300, 680, 940)],
	"dough_color": Color(1, 1, 1, 1),
	"floor_holes": [{
	"w": 80,
	"x": 570.0
	}, {
	"w": 80,
	"x": 420.0
	}, {
	"w": 80,
	"x": 270.0
	}, {
	"w": 80,
	"x": 120.0
	}],
	"greens": [{
	"pos": Vector2(360, 700),
	"r": 24.0
	}, {
	"pos": Vector2(50, 1211),
	"r": 28.0
	}, {
	"pos": Vector2(345, 1209),
	"r": 30.0
	}, {
	"pos": Vector2(590, 900),
	"r": 38.0
	}, {
	"pos": Vector2(160, 850),
	"r": 46.0
	}],
	"hero": {
	"pos": Vector2(360, 270),
	"r": 36.0
	},
	"hint": "Vorsicht, Löcher!",
	"lasers": [{
	"a": Vector2(688, 1010),
	"b": Vector2(32, 1010),
	"off": 0.9,
	"on": 2.2,
	"phase": 1.83
	}],
	"spikes": [{
	"pos": Vector2(620, 760),
	"r": 16.0
	}, {
	"pos": Vector2(649, 663),
	"r": 16.0
	}],
	"stones": [[Vector2(700, 560), Vector2(500, 560), Vector2(500, 590), Vector2(700, 590)], [Vector2(220, 560), Vector2(20, 560), Vector2(20, 590), Vector2(220, 590)]]
	},
	# 481 Spiegel (aus 362)
	{
	"bees": [{
	"pos": Vector2(620, 420),
	"speed": 92.0
	}],
	"dough": [Rect2(20, 300, 680, 940)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(250, 725),
	"r": 22.0
	}, {
	"pos": Vector2(470, 725),
	"r": 26.0
	}, {
	"pos": Vector2(110, 1205),
	"r": 34.0
	}, {
	"pos": Vector2(610, 1199),
	"r": 40.0
	}, {
	"pos": Vector2(360, 1195),
	"r": 46.0
	}],
	"hero": {
	"pos": Vector2(360, 270),
	"r": 36.0
	},
	"hint": "Die Wippe kippt!",
	"spikes": [{
	"pos": Vector2(110, 560),
	"r": 18.0
	}, {
	"pos": Vector2(620, 1060),
	"r": 16.0
	}, {
	"pos": Vector2(100, 760),
	"r": 16.0
	}, {
	"pos": Vector2(642, 898),
	"r": 16.0
	}, {
	"pos": Vector2(189, 940),
	"r": 16.0
	}],
	"stones": [],
	"windmills": [{
	"angle": 0.0,
	"pos": Vector2(360, 760),
	"r": 190.0,
	"spokes": 2
	}]
	},
	# 482 Spiegel (aus 364)
	{
	"bees": [{
	"pos": Vector2(130, 1000),
	"speed": 93.0
	}, {
	"pos": Vector2(100, 420),
	"speed": 93.0
	}],
	"boulders": [{
	"pos": Vector2(200, 440),
	"r": 44.0
	}],
	"dough": [Rect2(20, 300, 680, 940)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(200, 640),
	"r": 22.0
	}, {
	"pos": Vector2(530, 880),
	"r": 26.0
	}, {
	"pos": Vector2(560, 640),
	"r": 30.0
	}, {
	"pos": Vector2(110, 1205),
	"r": 36.0
	}, {
	"pos": Vector2(600, 1199),
	"r": 42.0
	}],
	"hero": {
	"pos": Vector2(560, 270),
	"r": 36.0
	},
	"hint": "Felsen in den Laser!",
	"lasers": [{
	"a": Vector2(32, 760),
	"b": Vector2(340, 760),
	"off": 0.0,
	"on": 0.0,
	"phase": 0.0
	}, {
	"a": Vector2(688, 1000),
	"b": Vector2(380, 1000),
	"off": 0.0,
	"on": 0.0,
	"phase": 0.0
	}],
	"spikes": [{
	"pos": Vector2(530, 1100),
	"r": 18.0
	}, {
	"pos": Vector2(491, 483),
	"r": 16.0
	}, {
	"pos": Vector2(98, 546),
	"r": 16.0
	}],
	"stones": [[Vector2(380, 520), Vector2(340, 520), Vector2(340, 1160), Vector2(380, 1160)]]
	},
	# 483 Spiegel (aus 366)
	{
	"bees": [{
	"pos": Vector2(620, 420),
	"speed": 93.0
	}],
	"dough": [Rect2(20, 300, 680, 940)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(290, 667),
	"r": 22.0
	}, {
	"pos": Vector2(430, 667),
	"r": 26.0
	}, {
	"pos": Vector2(120, 1205),
	"r": 32.0
	}, {
	"pos": Vector2(600, 1199),
	"r": 38.0
	}, {
	"pos": Vector2(360, 1195),
	"r": 44.0
	}],
	"hero": {
	"pos": Vector2(360, 270),
	"r": 36.0
	},
	"hint": "Das Windrad!",
	"lasers": [{
	"a": Vector2(32, 1010),
	"b": Vector2(688, 1010),
	"off": 0.9,
	"on": 2.2,
	"phase": 0.05
	}],
	"spikes": [{
	"pos": Vector2(570, 460),
	"r": 16.0
	}, {
	"pos": Vector2(569, 878),
	"r": 16.0
	}, {
	"pos": Vector2(144, 841),
	"r": 16.0
	}],
	"stones": [],
	"windmills": [{
	"angle": 0.0,
	"pos": Vector2(360, 700),
	"r": 130.0,
	"spokes": 4
	}]
	},
	# 484 Spiegel (aus 368)
	{
	"dough": [Rect2(20, 300, 680, 940)],
	"dough_color": Color(1, 1, 1, 1),
	"floor_holes": [{
	"w": 80,
	"x": 230.0
	}],
	"greens": [{
	"pos": Vector2(150, 500),
	"r": 22.0
	}, {
	"pos": Vector2(560, 480),
	"r": 26.0
	}, {
	"pos": Vector2(110, 1209),
	"r": 30.0
	}, {
	"pos": Vector2(360, 1201),
	"r": 38.0
	}, {
	"pos": Vector2(610, 1193),
	"r": 46.0
	}],
	"hero": {
	"pos": Vector2(360, 270),
	"r": 36.0
	},
	"hint": "Der Laser wandert!",
	"lasers": [{
	"a": Vector2(32, 760),
	"b": Vector2(688, 760),
	"move": Vector2(0, 120),
	"off": 0.0,
	"on": 0.0,
	"period": 4.5,
	"phase": 0.0
	}, {
	"a": Vector2(32, 840),
	"b": Vector2(688, 840),
	"move": Vector2(0, 70),
	"off": 0.0,
	"on": 0.0,
	"period": 3.7,
	"phase": 0.0
	}],
	"spikes": [{
	"pos": Vector2(360, 560),
	"r": 16.0
	}, {
	"pos": Vector2(620, 1060),
	"r": 16.0
	}, {
	"pos": Vector2(499, 1057),
	"r": 16.0
	}, {
	"pos": Vector2(85, 973),
	"r": 16.0
	}],
	"stones": []
	},
	# 485 Spiegel (aus 370)
	{
	"dough": [Rect2(20, 300, 680, 940)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(360, 880),
	"r": 22.0
	}, {
	"pos": Vector2(360, 1205),
	"r": 28.0
	}, {
	"pos": Vector2(110, 560),
	"r": 34.0
	}, {
	"pos": Vector2(610, 560),
	"r": 40.0
	}, {
	"pos": Vector2(360, 470),
	"r": 46.0
	}],
	"hero": {
	"pos": Vector2(200, 270),
	"r": 36.0
	},
	"hint": "Zwischen den Lasern!",
	"lasers": [{
	"a": Vector2(40, 1236),
	"b": Vector2(280, 640),
	"off": 0.0,
	"on": 0.0,
	"phase": 0.0
	}, {
	"a": Vector2(680, 1236),
	"b": Vector2(440, 640),
	"off": 0.0,
	"on": 0.0,
	"phase": 0.0
	}, {
	"a": Vector2(32, 1100),
	"b": Vector2(688, 1100),
	"off": 0.9,
	"on": 2.2,
	"phase": 1.53
	}],
	"spikes": [{
	"pos": Vector2(290, 1040),
	"r": 16.0
	}, {
	"pos": Vector2(620, 1060),
	"r": 16.0
	}, {
	"pos": Vector2(641, 912),
	"r": 16.0
	}, {
	"pos": Vector2(506, 994),
	"r": 16.0
	}],
	"stones": []
	},
	# 486 Spiegel (aus 372)
	{
	"dough": [Rect2(20, 300, 680, 940)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(150, 500),
	"r": 22.0
	}, {
	"pos": Vector2(570, 500),
	"r": 26.0
	}, {
	"pos": Vector2(120, 1209),
	"r": 30.0
	}, {
	"pos": Vector2(360, 1205),
	"r": 34.0
	}, {
	"pos": Vector2(600, 1199),
	"r": 40.0
	}],
	"hero": {
	"pos": Vector2(360, 270),
	"r": 36.0
	},
	"hint": "Vorsicht, Stacheln!",
	"lasers": [{
	"a": Vector2(32, 1100),
	"b": Vector2(688, 1100),
	"off": 0.9,
	"on": 2.2,
	"phase": 0.27
	}, {
	"a": Vector2(32, 840),
	"b": Vector2(688, 840),
	"move": Vector2(0, 70),
	"off": 0.0,
	"on": 0.0,
	"period": 3.7,
	"phase": 0.0
	}],
	"spikes": [{
	"pos": Vector2(120, 760),
	"r": 14.0
	}, {
	"pos": Vector2(360, 820),
	"r": 14.0
	}, {
	"pos": Vector2(600, 760),
	"r": 14.0
	}, {
	"pos": Vector2(120, 1000),
	"r": 14.0
	}, {
	"pos": Vector2(600, 1000),
	"r": 14.0
	}, {
	"pos": Vector2(620, 1060),
	"r": 16.0
	}, {
	"pos": Vector2(384, 1026),
	"r": 16.0
	}, {
	"pos": Vector2(363, 665),
	"r": 16.0
	}],
	"stones": [[Vector2(250, 640), Vector2(230, 640), Vector2(230, 1240), Vector2(250, 1240)], [Vector2(490, 640), Vector2(470, 640), Vector2(470, 1240), Vector2(490, 1240)]]
	},
	# 487 Spiegel (aus 374)
	{
	"bombs": [{
	"pos": Vector2(200, 528)
	}],
	"bricks": [Rect2(240, 880, 460, 40), Rect2(240, 920, 40, 320)],
	"dough": [Rect2(20, 300, 680, 940)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(560, 500),
	"r": 22.0
	}, {
	"pos": Vector2(110, 1000),
	"r": 28.0
	}, {
	"pos": Vector2(110, 1209),
	"r": 30.0
	}, {
	"pos": Vector2(420, 1201),
	"r": 38.0
	}, {
	"pos": Vector2(600, 1193),
	"r": 46.0
	}],
	"hero": {
	"pos": Vector2(130, 270),
	"r": 36.0
	},
	"hint": "Schubs die Bombe!",
	"lasers": [{
	"a": Vector2(32, 760),
	"b": Vector2(688, 760),
	"off": 0.9,
	"on": 2.2,
	"phase": 1.01
	}, {
	"a": Vector2(32, 840),
	"b": Vector2(688, 840),
	"move": Vector2(0, 70),
	"off": 0.0,
	"on": 0.0,
	"period": 3.6,
	"phase": 0.0
	}],
	"spikes": [{
	"pos": Vector2(620, 1060),
	"r": 16.0
	}, {
	"pos": Vector2(100, 760),
	"r": 16.0
	}, {
	"pos": Vector2(257, 661),
	"r": 16.0
	}, {
	"pos": Vector2(541, 967),
	"r": 16.0
	}],
	"stones": [[Vector2(260, 560), Vector2(20, 560), Vector2(20, 590), Vector2(260, 590)]]
	},
	# 488 Spiegel (aus 376)
	{
	"bees": [{
	"pos": Vector2(100, 1000),
	"speed": 95.0
	}],
	"bombs": [{
	"pos": Vector2(200, 728)
	}, {
	"pos": Vector2(360, 728)
	}, {
	"pos": Vector2(500, 728)
	}],
	"boulders": [{
	"pos": Vector2(610, 468),
	"r": 50.0
	}],
	"bricks": [Rect2(20, 760, 680, 40)],
	"dough": [Rect2(20, 300, 680, 940)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(330, 450),
	"r": 22.0
	}, {
	"pos": Vector2(130, 450),
	"r": 28.0
	}, {
	"pos": Vector2(300, 1209),
	"r": 30.0
	}, {
	"pos": Vector2(480, 1201),
	"r": 38.0
	}, {
	"pos": Vector2(630, 1193),
	"r": 46.0
	}],
	"hero": {
	"pos": Vector2(360, 270),
	"r": 36.0
	},
	"hint": "Drei Bomben!",
	"lasers": [{
	"a": Vector2(32, 1010),
	"b": Vector2(688, 1010),
	"off": 0.9,
	"on": 2.2,
	"phase": 1.75
	}, {
	"a": Vector2(32, 840),
	"b": Vector2(688, 840),
	"move": Vector2(0, 70),
	"off": 0.0,
	"on": 0.0,
	"period": 3.6,
	"phase": 0.0
	}],
	"spikes": [{
	"pos": Vector2(620, 1060),
	"r": 16.0
	}, {
	"pos": Vector2(359, 1062),
	"r": 16.0
	}, {
	"pos": Vector2(644, 696),
	"r": 16.0
	}],
	"stones": [[Vector2(700, 520), Vector2(480, 520), Vector2(480, 550), Vector2(700, 550)]]
	},
	# 489 Spiegel (aus 378)
	{
	"bees": [{
	"pos": Vector2(620, 420),
	"speed": 96.0
	}],
	"bombs": [{
	"pos": Vector2(200, 520)
	}, {
	"pos": Vector2(360, 520)
	}, {
	"pos": Vector2(520, 520)
	}],
	"bricks": [Rect2(20, 1000, 250, 40), Rect2(230, 1040, 40, 200), Rect2(450, 1000, 250, 40), Rect2(450, 1040, 40, 200)],
	"dough": [Rect2(20, 300, 680, 940)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(360, 800),
	"r": 22.0
	}, {
	"pos": Vector2(130, 700),
	"r": 28.0
	}, {
	"pos": Vector2(360, 1209),
	"r": 30.0
	}, {
	"pos": Vector2(100, 1201),
	"r": 40.0
	}, {
	"pos": Vector2(610, 1193),
	"r": 46.0
	}],
	"hero": {
	"pos": Vector2(90, 270),
	"r": 36.0
	},
	"hint": "Nicht die mittlere Bombe!",
	"lasers": [{
	"a": Vector2(32, 880),
	"b": Vector2(688, 880),
	"off": 0.9,
	"on": 2.2,
	"phase": 0.49
	}],
	"spikes": [{
	"pos": Vector2(600, 700),
	"r": 20.0
	}, {
	"pos": Vector2(620, 1060),
	"r": 16.0
	}, {
	"pos": Vector2(524, 823),
	"r": 16.0
	}, {
	"pos": Vector2(439, 614),
	"r": 16.0
	}],
	"stones": []
	},
	# 490 Spiegel (aus 380)
	{
	"bees": [{
	"pos": Vector2(100, 420),
	"speed": 96.0
	}],
	"boulders": [{
	"pos": Vector2(120, 508),
	"r": 50.0
	}, {
	"pos": Vector2(600, 508),
	"r": 50.0
	}],
	"dough": [Rect2(20, 300, 680, 940)],
	"dough_color": Color(1, 1, 1, 1),
	"floor_holes": [{
	"w": 80,
	"x": 150.0
	}, {
	"w": 80,
	"x": 300.0
	}, {
	"w": 80,
	"x": 450.0
	}, {
	"w": 80,
	"x": 600.0
	}],
	"greens": [{
	"pos": Vector2(360, 700),
	"r": 24.0
	}, {
	"pos": Vector2(670, 1211),
	"r": 28.0
	}, {
	"pos": Vector2(375, 1209),
	"r": 30.0
	}, {
	"pos": Vector2(130, 900),
	"r": 38.0
	}, {
	"pos": Vector2(560, 850),
	"r": 46.0
	}],
	"hero": {
	"pos": Vector2(360, 270),
	"r": 36.0
	},
	"hint": "Vorsicht, Löcher!",
	"lasers": [{
	"a": Vector2(32, 1010),
	"b": Vector2(688, 1010),
	"off": 0.9,
	"on": 2.2,
	"phase": 1.23
	}],
	"spikes": [{
	"pos": Vector2(360, 560),
	"r": 18.0
	}, {
	"pos": Vector2(620, 1060),
	"r": 16.0
	}, {
	"pos": Vector2(71, 778),
	"r": 16.0
	}],
	"stones": [[Vector2(220, 560), Vector2(20, 560), Vector2(20, 590), Vector2(220, 590)], [Vector2(700, 560), Vector2(500, 560), Vector2(500, 590), Vector2(700, 590)]]
	},
	# 491 Spiegel (aus 382)
	{
	"bees": [{
	"pos": Vector2(620, 420),
	"speed": 97.0
	}],
	"dough": [Rect2(20, 300, 680, 940)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(470, 725),
	"r": 22.0
	}, {
	"pos": Vector2(250, 725),
	"r": 26.0
	}, {
	"pos": Vector2(610, 1205),
	"r": 34.0
	}, {
	"pos": Vector2(110, 1199),
	"r": 40.0
	}, {
	"pos": Vector2(360, 1195),
	"r": 46.0
	}],
	"hero": {
	"pos": Vector2(360, 270),
	"r": 36.0
	},
	"hint": "Die Wippe kippt!",
	"lasers": [{
	"a": Vector2(688, 1040),
	"b": Vector2(32, 1040),
	"off": 0.9,
	"on": 2.2,
	"phase": 1.97
	}],
	"spikes": [{
	"pos": Vector2(100, 1060),
	"r": 16.0
	}, {
	"pos": Vector2(620, 760),
	"r": 16.0
	}, {
	"pos": Vector2(159, 948),
	"r": 16.0
	}, {
	"pos": Vector2(546, 599),
	"r": 16.0
	}],
	"stones": [],
	"windmills": [{
	"angle": 0.0,
	"pos": Vector2(360, 760),
	"r": 190.0,
	"spokes": 2
	}]
	},
	# 492 Spiegel (aus 384)
	{
	"bees": [{
	"pos": Vector2(590, 1000),
	"speed": 97.0
	}, {
	"pos": Vector2(620, 420),
	"speed": 97.0
	}],
	"boulders": [{
	"pos": Vector2(520, 440),
	"r": 44.0
	}],
	"dough": [Rect2(20, 300, 680, 940)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(520, 640),
	"r": 22.0
	}, {
	"pos": Vector2(190, 880),
	"r": 26.0
	}, {
	"pos": Vector2(160, 640),
	"r": 30.0
	}, {
	"pos": Vector2(610, 1205),
	"r": 36.0
	}, {
	"pos": Vector2(120, 1199),
	"r": 42.0
	}],
	"hero": {
	"pos": Vector2(160, 270),
	"r": 36.0
	},
	"hint": "Felsen in den Laser!",
	"lasers": [{
	"a": Vector2(688, 760),
	"b": Vector2(380, 760),
	"off": 0.0,
	"on": 0.0,
	"phase": 0.0
	}, {
	"a": Vector2(32, 1000),
	"b": Vector2(340, 1000),
	"off": 0.0,
	"on": 0.0,
	"phase": 0.0
	}],
	"spikes": [{
	"pos": Vector2(100, 1060),
	"r": 16.0
	}, {
	"pos": Vector2(571, 835),
	"r": 16.0
	}, {
	"pos": Vector2(127, 490),
	"r": 16.0
	}],
	"stones": [[Vector2(380, 520), Vector2(340, 520), Vector2(340, 1160), Vector2(380, 1160)]]
	},
	# 493 Spiegel (aus 386)
	{
	"bees": [{
	"pos": Vector2(620, 420),
	"speed": 97.0
	}],
	"dough": [Rect2(20, 300, 680, 940)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(430, 667),
	"r": 22.0
	}, {
	"pos": Vector2(290, 667),
	"r": 26.0
	}, {
	"pos": Vector2(600, 1205),
	"r": 32.0
	}, {
	"pos": Vector2(120, 1199),
	"r": 38.0
	}, {
	"pos": Vector2(360, 1195),
	"r": 44.0
	}],
	"hero": {
	"pos": Vector2(360, 270),
	"r": 36.0
	},
	"hint": "Das Windrad!",
	"spikes": [{
	"pos": Vector2(150, 460),
	"r": 16.0
	}, {
	"pos": Vector2(100, 1060),
	"r": 16.0
	}, {
	"pos": Vector2(620, 760),
	"r": 16.0
	}, {
	"pos": Vector2(218, 958),
	"r": 16.0
	}, {
	"pos": Vector2(235, 1093),
	"r": 16.0
	}],
	"stones": [],
	"windmills": [{
	"angle": 0.0,
	"pos": Vector2(360, 700),
	"r": 130.0,
	"spokes": 4
	}]
	},
	# 494 Spiegel (aus 388)
	{
	"dough": [Rect2(20, 300, 680, 940)],
	"dough_color": Color(1, 1, 1, 1),
	"floor_holes": [{
	"w": 80,
	"x": 490.0
	}],
	"greens": [{
	"pos": Vector2(570, 500),
	"r": 22.0
	}, {
	"pos": Vector2(160, 480),
	"r": 26.0
	}, {
	"pos": Vector2(610, 1209),
	"r": 30.0
	}, {
	"pos": Vector2(360, 1201),
	"r": 38.0
	}, {
	"pos": Vector2(110, 1193),
	"r": 46.0
	}],
	"hero": {
	"pos": Vector2(360, 270),
	"r": 36.0
	},
	"hint": "Der Laser wandert!",
	"lasers": [{
	"a": Vector2(688, 760),
	"b": Vector2(32, 760),
	"move": Vector2(0, 120),
	"off": 0.0,
	"on": 0.0,
	"period": 4.5,
	"phase": 0.0
	}, {
	"a": Vector2(688, 840),
	"b": Vector2(32, 840),
	"move": Vector2(0, 70),
	"off": 0.0,
	"on": 0.0,
	"period": 3.4,
	"phase": 0.0
	}],
	"spikes": [{
	"pos": Vector2(360, 560),
	"r": 16.0
	}, {
	"pos": Vector2(633, 1007),
	"r": 16.0
	}, {
	"pos": Vector2(342, 1017),
	"r": 16.0
	}],
	"stones": []
	},
	# 495 Spiegel (aus 390)
	{
	"dough": [Rect2(20, 300, 680, 940)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(360, 880),
	"r": 22.0
	}, {
	"pos": Vector2(360, 1205),
	"r": 28.0
	}, {
	"pos": Vector2(610, 560),
	"r": 34.0
	}, {
	"pos": Vector2(110, 560),
	"r": 40.0
	}, {
	"pos": Vector2(360, 470),
	"r": 46.0
	}],
	"hero": {
	"pos": Vector2(520, 270),
	"r": 36.0
	},
	"hint": "Zwischen den Lasern!",
	"lasers": [{
	"a": Vector2(680, 1236),
	"b": Vector2(440, 640),
	"off": 0.0,
	"on": 0.0,
	"phase": 0.0
	}, {
	"a": Vector2(40, 1236),
	"b": Vector2(280, 640),
	"off": 0.0,
	"on": 0.0,
	"phase": 0.0
	}, {
	"a": Vector2(688, 1100),
	"b": Vector2(32, 1100),
	"off": 0.9,
	"on": 2.2,
	"phase": 0.93
	}],
	"spikes": [{
	"pos": Vector2(430, 1040),
	"r": 16.0
	}, {
	"pos": Vector2(620, 760),
	"r": 16.0
	}, {
	"pos": Vector2(127, 721),
	"r": 16.0
	}, {
	"pos": Vector2(629, 894),
	"r": 16.0
	}],
	"stones": []
	},
	# 496 Spiegel (aus 392)
	{
	"dough": [Rect2(20, 300, 680, 940)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(570, 500),
	"r": 22.0
	}, {
	"pos": Vector2(150, 500),
	"r": 26.0
	}, {
	"pos": Vector2(600, 1209),
	"r": 30.0
	}, {
	"pos": Vector2(360, 1205),
	"r": 34.0
	}, {
	"pos": Vector2(120, 1199),
	"r": 40.0
	}],
	"hero": {
	"pos": Vector2(360, 270),
	"r": 36.0
	},
	"hint": "Vorsicht, Stacheln!",
	"lasers": [{
	"a": Vector2(688, 1100),
	"b": Vector2(32, 1100),
	"off": 0.9,
	"on": 2.2,
	"phase": 1.67
	}, {
	"a": Vector2(688, 840),
	"b": Vector2(32, 840),
	"move": Vector2(0, 70),
	"off": 0.0,
	"on": 0.0,
	"period": 3.3,
	"phase": 0.0
	}],
	"spikes": [{
	"pos": Vector2(600, 760),
	"r": 14.0
	}, {
	"pos": Vector2(360, 820),
	"r": 14.0
	}, {
	"pos": Vector2(120, 760),
	"r": 14.0
	}, {
	"pos": Vector2(600, 1000),
	"r": 14.0
	}, {
	"pos": Vector2(120, 1000),
	"r": 14.0
	}, {
	"pos": Vector2(100, 1060),
	"r": 16.0
	}, {
	"pos": Vector2(345, 1020),
	"r": 16.0
	}, {
	"pos": Vector2(112, 639),
	"r": 16.0
	}],
	"stones": [[Vector2(490, 640), Vector2(470, 640), Vector2(470, 1240), Vector2(490, 1240)], [Vector2(250, 640), Vector2(230, 640), Vector2(230, 1240), Vector2(250, 1240)]]
	},
	# 497 Spiegel (aus 394)
	{
	"bees": [{
	"pos": Vector2(100, 1000),
	"speed": 99.0
	}],
	"bombs": [{
	"pos": Vector2(520, 528)
	}],
	"bricks": [Rect2(20, 880, 460, 40), Rect2(440, 920, 40, 320)],
	"dough": [Rect2(20, 300, 680, 940)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(160, 500),
	"r": 22.0
	}, {
	"pos": Vector2(610, 1000),
	"r": 28.0
	}, {
	"pos": Vector2(610, 1209),
	"r": 30.0
	}, {
	"pos": Vector2(300, 1201),
	"r": 38.0
	}, {
	"pos": Vector2(120, 1193),
	"r": 46.0
	}],
	"hero": {
	"pos": Vector2(590, 270),
	"r": 36.0
	},
	"hint": "Schubs die Bombe!",
	"lasers": [{
	"a": Vector2(688, 760),
	"b": Vector2(32, 760),
	"off": 0.9,
	"on": 2.2,
	"phase": 0.41
	}, {
	"a": Vector2(688, 840),
	"b": Vector2(32, 840),
	"move": Vector2(0, 70),
	"off": 0.0,
	"on": 0.0,
	"period": 3.3,
	"phase": 0.0
	}],
	"spikes": [{
	"pos": Vector2(100, 1060),
	"r": 16.0
	}, {
	"pos": Vector2(74, 603),
	"r": 16.0
	}, {
	"pos": Vector2(231, 979),
	"r": 16.0
	}],
	"stones": [[Vector2(700, 560), Vector2(460, 560), Vector2(460, 590), Vector2(700, 590)]]
	},
	# 498 Spiegel (aus 396)
	{
	"bees": [{
	"pos": Vector2(620, 1000),
	"speed": 100.0
	}],
	"bombs": [{
	"pos": Vector2(520, 728)
	}, {
	"pos": Vector2(360, 728)
	}, {
	"pos": Vector2(220, 728)
	}],
	"boulders": [{
	"pos": Vector2(110, 468),
	"r": 50.0
	}],
	"bricks": [Rect2(20, 760, 680, 40)],
	"dough": [Rect2(20, 300, 680, 940)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(390, 450),
	"r": 22.0
	}, {
	"pos": Vector2(590, 450),
	"r": 28.0
	}, {
	"pos": Vector2(420, 1209),
	"r": 30.0
	}, {
	"pos": Vector2(240, 1201),
	"r": 38.0
	}, {
	"pos": Vector2(90, 1193),
	"r": 46.0
	}],
	"hero": {
	"pos": Vector2(360, 270),
	"r": 36.0
	},
	"hint": "Drei Bomben!",
	"lasers": [{
	"a": Vector2(688, 840),
	"b": Vector2(32, 840),
	"move": Vector2(0, 70),
	"off": 0.0,
	"on": 0.0,
	"period": 3.2,
	"phase": 0.0
	}],
	"spikes": [{
	"pos": Vector2(470, 600),
	"r": 18.0
	}, {
	"pos": Vector2(300, 600),
	"r": 18.0
	}, {
	"pos": Vector2(78, 968),
	"r": 16.0
	}, {
	"pos": Vector2(283, 1027),
	"r": 16.0
	}],
	"stones": [[Vector2(240, 520), Vector2(20, 520), Vector2(20, 550), Vector2(240, 550)]]
	},
	# 499 Spiegel (aus 398)
	{
	"bees": [{
	"pos": Vector2(100, 420),
	"speed": 100.0
	}],
	"bombs": [{
	"pos": Vector2(520, 520)
	}, {
	"pos": Vector2(360, 520)
	}, {
	"pos": Vector2(200, 520)
	}],
	"bricks": [Rect2(450, 1000, 250, 40), Rect2(450, 1040, 40, 200), Rect2(20, 1000, 250, 40), Rect2(230, 1040, 40, 200)],
	"dough": [Rect2(20, 300, 680, 940)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(360, 800),
	"r": 22.0
	}, {
	"pos": Vector2(590, 700),
	"r": 28.0
	}, {
	"pos": Vector2(360, 1209),
	"r": 30.0
	}, {
	"pos": Vector2(620, 1201),
	"r": 40.0
	}, {
	"pos": Vector2(110, 1193),
	"r": 46.0
	}],
	"hero": {
	"pos": Vector2(630, 270),
	"r": 36.0
	},
	"hint": "Nicht die mittlere Bombe!",
	"lasers": [{
	"a": Vector2(688, 880),
	"b": Vector2(32, 880),
	"off": 0.9,
	"on": 2.2,
	"phase": 1.89
	}],
	"spikes": [{
	"pos": Vector2(120, 700),
	"r": 20.0
	}, {
	"pos": Vector2(648, 530),
	"r": 16.0
	}, {
	"pos": Vector2(346, 963),
	"r": 16.0
	}],
	"stones": []
	},
	# 500 Spiegel (aus 400)
	{
	"bees": [{
	"pos": Vector2(100, 420),
	"speed": 101.0
	}, {
	"pos": Vector2(620, 420),
	"speed": 101.0
	}],
	"boulders": [{
	"pos": Vector2(600, 508),
	"r": 50.0
	}, {
	"pos": Vector2(120, 508),
	"r": 50.0
	}],
	"dough": [Rect2(20, 300, 680, 940)],
	"dough_color": Color(1, 1, 1, 1),
	"floor_holes": [{
	"w": 80,
	"x": 570.0
	}, {
	"w": 80,
	"x": 420.0
	}, {
	"w": 80,
	"x": 270.0
	}, {
	"w": 80,
	"x": 120.0
	}],
	"greens": [{
	"pos": Vector2(360, 700),
	"r": 24.0
	}, {
	"pos": Vector2(50, 1211),
	"r": 28.0
	}, {
	"pos": Vector2(345, 1209),
	"r": 30.0
	}, {
	"pos": Vector2(590, 900),
	"r": 38.0
	}, {
	"pos": Vector2(160, 850),
	"r": 46.0
	}],
	"hero": {
	"pos": Vector2(360, 270),
	"r": 36.0
	},
	"hint": "Vorsicht, Löcher!",
	"lasers": [{
	"a": Vector2(688, 1010),
	"b": Vector2(32, 1010),
	"off": 0.9,
	"on": 2.2,
	"phase": 0.63
	}],
	"spikes": [{
	"pos": Vector2(360, 560),
	"r": 18.0
	}],
	"stones": [[Vector2(700, 560), Vector2(500, 560), Vector2(500, 590), Vector2(700, 590)], [Vector2(220, 560), Vector2(20, 560), Vector2(20, 590), Vector2(220, 590)]]
	},
]
