extends RefCounted
## Automatisch erzeugt von tools/levelgen.py: Level 67-132 (schwieriger).

const FULL := [Rect2(20, 300, 680, 940)]

const ALL := [
	# 67 zigzag
	{
		"hint": "Die Reihenfolge zählt!",
		"dough_color": Color(1, 1, 1),
		"dough": FULL,
		"stones": [
		],
		"hero": {"pos": Vector2(360, 270), "r": 24.0},
		"greens": [
			{"pos": Vector2(140, 440), "r": 19.0},
			{"pos": Vector2(580, 630), "r": 23.0},
			{"pos": Vector2(140, 820), "r": 28.0},
			{"pos": Vector2(580, 1010), "r": 34.0},
			{"pos": Vector2(140, 1200), "r": 39.0},
		],
	},
	# 68 gap
	{
		"hint": "Erst durch die Enge!",
		"dough_color": Color(1, 1, 1),
		"dough": FULL,
		"stones": [
			[Vector2(20, 561), Vector2(173, 561), Vector2(173, 601), Vector2(20, 601)],
			[Vector2(227, 561), Vector2(700, 561), Vector2(700, 601), Vector2(227, 601)],
		],
		"hero": {"pos": Vector2(200, 270), "r": 24.0},
		"greens": [
			{"pos": Vector2(580, 420), "r": 20.0},
			{"pos": Vector2(580, 533), "r": 24.0},
			{"pos": Vector2(150, 761), "r": 29.0},
			{"pos": Vector2(570, 990), "r": 35.0},
			{"pos": Vector2(360, 1197), "r": 43.0},
		],
	},
	# 69 blink
	{
		"hint": "Warte auf die Lücke!",
		"dough_color": Color(1, 1, 1),
		"dough": FULL,
		"stones": [
		],
		"hero": {"pos": Vector2(360, 270), "r": 24.0},
		"greens": [
			{"pos": Vector2(150, 430), "r": 20.0},
			{"pos": Vector2(570, 595), "r": 24.0},
			{"pos": Vector2(150, 895), "r": 30.0},
			{"pos": Vector2(570, 1204), "r": 36.0},
		],
		"lasers": [
			{"a": Vector2(32, 520), "b": Vector2(688, 520), "on": 1.7815384615384615, "off": 1.6, "phase": 0.0},
			{"a": Vector2(32, 820), "b": Vector2(688, 820), "on": 1.7815384615384615, "off": 1.6, "phase": 0.9},
		],
	},
	# 70 bees
	{
		"hint": "Die Biene! Grab nicht zu früh zu ihr.",
		"dough_color": Color(1, 1, 1),
		"dough": FULL,
		"stones": [
		],
		"hero": {"pos": Vector2(200, 270), "r": 24.0},
		"greens": [
			{"pos": Vector2(150, 480), "r": 19.0},
			{"pos": Vector2(360, 640), "r": 23.0},
			{"pos": Vector2(580, 760), "r": 28.0},
			{"pos": Vector2(150, 860), "r": 33.0},
			{"pos": Vector2(420, 980), "r": 40.0},
		],
		"bees": [
			{"pos": Vector2(590, 430), "speed": 76.15384615384616},
		],
	},
	# 71 laser_boulder
	{
		"hint": "Lass den Felsen in den Laser fallen!",
		"dough_color": Color(1, 1, 1),
		"dough": FULL,
		"stones": [
			[Vector2(20, 809), Vector2(250, 809), Vector2(250, 839), Vector2(20, 839)],
		],
		"hero": {"pos": Vector2(570, 270), "r": 24.0},
		"greens": [
			{"pos": Vector2(570, 460), "r": 20.0},
			{"pos": Vector2(360, 647), "r": 24.0},
			{"pos": Vector2(150, 917), "r": 29.0},
			{"pos": Vector2(560, 1047), "r": 35.0},
		],
		"lasers": [
			{"a": Vector2(32, 767), "b": Vector2(688, 767), "on": 0.0, "off": 0.0, "phase": 0.0},
		],
		"boulders": [
			{"pos": Vector2(135, 567), "r": 42.0},
		],
	},
	# 72 fans
	{
		"hint": "Lass dich hochpusten!",
		"dough_color": Color(1, 1, 1),
		"dough": [Rect2(20, 300, 680, 200)],
		"stones": [
			[Vector2(20, 640), Vector2(190, 640), Vector2(190, 670), Vector2(20, 670)],
			[Vector2(530, 640), Vector2(700, 640), Vector2(700, 670), Vector2(530, 670)],
			[Vector2(20, 900), Vector2(150, 900), Vector2(150, 930), Vector2(20, 930)],
			[Vector2(570, 900), Vector2(700, 900), Vector2(700, 930), Vector2(570, 930)],
		],
		"hero": {"pos": Vector2(360, 270), "r": 24.0},
		"greens": [
			{"pos": Vector2(90, 619), "r": 20.0},
			{"pos": Vector2(620, 875), "r": 24.0},
			{"pos": Vector2(610, 610), "r": 29.0},
			{"pos": Vector2(85, 863), "r": 36.0},
			{"pos": Vector2(110, 1195), "r": 44.0},
			{"pos": Vector2(620, 1186), "r": 53.0},
		],
		"fans": [
			{"pos": Vector2(360, 1240), "angle": 0.0, "length": 620.0, "strength": 1900.0},
		],
	},
	# 73 stairs
	{
		"hint": "Die Treppe runter, aber in welcher Reihenfolge?",
		"dough_color": Color(1, 1, 1),
		"dough": FULL,
		"stones": [
			[Vector2(20, 520), Vector2(230, 520), Vector2(230, 560), Vector2(20, 560)],
			[Vector2(245, 720), Vector2(475, 720), Vector2(475, 760), Vector2(245, 760)],
			[Vector2(490, 920), Vector2(700, 920), Vector2(700, 960), Vector2(490, 960)],
		],
		"hero": {"pos": Vector2(60, 496), "r": 24.0},
		"greens": [
			{"pos": Vector2(170, 499), "r": 20.0},
			{"pos": Vector2(430, 694), "r": 25.0},
			{"pos": Vector2(300, 689), "r": 30.0},
			{"pos": Vector2(640, 883), "r": 36.0},
			{"pos": Vector2(540, 874), "r": 45.0},
			{"pos": Vector2(200, 1183), "r": 56.0},
		],
	},
	# 74 springs
	{
		"hint": "Hüpf von Trampolin zu Trampolin!",
		"dough_color": Color(1, 1, 1),
		"dough": [Rect2(20, 300, 680, 220)],
		"stones": [
			[Vector2(20, 720), Vector2(160, 720), Vector2(160, 750), Vector2(20, 750)],
			[Vector2(560, 720), Vector2(700, 720), Vector2(700, 750), Vector2(560, 750)],
			[Vector2(290, 560), Vector2(430, 560), Vector2(430, 590), Vector2(290, 590)],
		],
		"hero": {"pos": Vector2(360, 270), "r": 24.0},
		"greens": [
			{"pos": Vector2(90, 699), "r": 20.0},
			{"pos": Vector2(630, 694), "r": 25.0},
			{"pos": Vector2(360, 530), "r": 29.0},
			{"pos": Vector2(60, 1203), "r": 36.0},
			{"pos": Vector2(656, 1196), "r": 43.0},
		],
		"springs": [
			{"pos": Vector2(200, 1240), "angle": 10.0},
			{"pos": Vector2(520, 1240), "angle": -10.0},
		],
	},
	# 75 thorns
	{
		"hint": "Dornen überall! Vorsichtig graben.",
		"dough_color": Color(1, 1, 1),
		"dough": FULL,
		"stones": [
			[Vector2(20, 640), Vector2(300, 640), Vector2(300, 670), Vector2(20, 670)],
			[Vector2(420, 900), Vector2(700, 900), Vector2(700, 930), Vector2(420, 930)],
		],
		"hero": {"pos": Vector2(560, 270), "r": 24.0},
		"greens": [
			{"pos": Vector2(560, 470), "r": 20.0},
			{"pos": Vector2(400, 720), "r": 24.0},
			{"pos": Vector2(150, 820), "r": 30.0},
			{"pos": Vector2(560, 1060), "r": 36.0},
			{"pos": Vector2(440, 1195), "r": 45.0},
		],
		"thorns": [
			{"a": Vector2(24, 640), "b": Vector2(296, 640)},
			{"a": Vector2(424, 900), "b": Vector2(696, 900)},
			{"a": Vector2(20, 1240), "b": Vector2(300, 1240)},
		],
	},
	# 76 portals
	{
		"hint": "Welches Portal führt wohin?",
		"dough_color": Color(1, 1, 1),
		"dough": FULL,
		"stones": [
			[Vector2(240, 300), Vector2(260, 300), Vector2(260, 1240), Vector2(240, 1240)],
			[Vector2(460, 300), Vector2(480, 300), Vector2(480, 1240), Vector2(460, 1240)],
		],
		"hero": {"pos": Vector2(360, 270), "r": 24.0},
		"greens": [
			{"pos": Vector2(360, 700), "r": 20.0},
			{"pos": Vector2(590, 560), "r": 25.0},
			{"pos": Vector2(590, 900), "r": 30.0},
			{"pos": Vector2(130, 600), "r": 36.0},
			{"pos": Vector2(130, 900), "r": 45.0},
			{"pos": Vector2(130, 1186), "r": 54.0},
		],
		"portals": [
			{"a": Vector2(360, 1190), "b": Vector2(590, 400)},
			{"a": Vector2(590, 1190), "b": Vector2(130, 400)},
		],
	},
	# 77 spikerain
	{
		"hint": "Stacheln fallen, wenn du gräbst!",
		"dough_color": Color(1, 1, 1),
		"dough": FULL,
		"stones": [
		],
		"hero": {"pos": Vector2(360, 470), "r": 24.0},
		"greens": [
			{"pos": Vector2(260, 560), "r": 21.0},
			{"pos": Vector2(470, 680), "r": 25.0},
			{"pos": Vector2(150, 820), "r": 31.0},
			{"pos": Vector2(580, 900), "r": 37.0},
			{"pos": Vector2(360, 1040), "r": 46.0},
		],
		"spikes": [
			{"pos": Vector2(150, 360), "r": 16.615384615384617},
			{"pos": Vector2(360, 360), "r": 16.615384615384617},
		],
	},
	# 78 mix
	{
		"hint": "Alles auf einmal!",
		"dough_color": Color(1, 1, 1),
		"dough": FULL,
		"stones": [
			[Vector2(20, 760), Vector2(250, 760), Vector2(250, 790), Vector2(20, 790)],
			[Vector2(470, 762), Vector2(700, 762), Vector2(700, 792), Vector2(470, 792)],
		],
		"hero": {"pos": Vector2(150, 280), "r": 24.0},
		"greens": [
			{"pos": Vector2(150, 460), "r": 21.0},
			{"pos": Vector2(360, 560), "r": 26.0},
			{"pos": Vector2(150, 640), "r": 31.0},
			{"pos": Vector2(360, 900), "r": 38.0},
			{"pos": Vector2(150, 1100), "r": 47.0},
		],
		"lasers": [
			{"a": Vector2(688, 720), "b": Vector2(32, 720), "on": 0.0, "off": 0.0, "phase": 0.0},
		],
		"boulders": [
			{"pos": Vector2(560, 520), "r": 40.0},
		],
		"bees": [
			{"pos": Vector2(590, 1100), "speed": 80.0},
		],
		"thorns": [
			{"a": Vector2(24, 760), "b": Vector2(246, 760)},
		],
	},
	# 79 zigzag
	{
		"hint": "Die Reihenfolge zählt!",
		"dough_color": Color(1, 1, 1),
		"dough": FULL,
		"stones": [
		],
		"hero": {"pos": Vector2(360, 270), "r": 24.0},
		"greens": [
			{"pos": Vector2(140, 440), "r": 20.0},
			{"pos": Vector2(580, 630), "r": 23.0},
			{"pos": Vector2(140, 820), "r": 29.0},
			{"pos": Vector2(580, 1010), "r": 36.0},
			{"pos": Vector2(140, 1198), "r": 42.0},
		],
	},
	# 80 gap
	{
		"hint": "Erst durch die Enge!",
		"dough_color": Color(1, 1, 1),
		"dough": FULL,
		"stones": [
			[Vector2(20, 576), Vector2(493, 576), Vector2(493, 616), Vector2(20, 616)],
			[Vector2(547, 576), Vector2(700, 576), Vector2(700, 616), Vector2(547, 616)],
		],
		"hero": {"pos": Vector2(520, 270), "r": 24.0},
		"greens": [
			{"pos": Vector2(140, 420), "r": 20.0},
			{"pos": Vector2(140, 548), "r": 24.0},
			{"pos": Vector2(150, 776), "r": 30.0},
			{"pos": Vector2(570, 998), "r": 37.0},
			{"pos": Vector2(360, 1195), "r": 45.0},
		],
	},
	# 81 blink
	{
		"hint": "Warte auf die Lücke!",
		"dough_color": Color(1, 1, 1),
		"dough": FULL,
		"stones": [
		],
		"hero": {"pos": Vector2(360, 270), "r": 24.0},
		"greens": [
			{"pos": Vector2(150, 430), "r": 20.0},
			{"pos": Vector2(570, 595), "r": 25.0},
			{"pos": Vector2(150, 895), "r": 30.0},
			{"pos": Vector2(570, 1202), "r": 38.0},
		],
		"lasers": [
			{"a": Vector2(32, 520), "b": Vector2(688, 520), "on": 1.6707692307692308, "off": 1.6, "phase": 0.0},
			{"a": Vector2(32, 820), "b": Vector2(688, 820), "on": 1.6707692307692308, "off": 1.6, "phase": 0.9},
		],
	},
	# 82 bees
	{
		"hint": "Die Biene! Grab nicht zu früh zu ihr.",
		"dough_color": Color(1, 1, 1),
		"dough": FULL,
		"stones": [
		],
		"hero": {"pos": Vector2(200, 270), "r": 24.0},
		"greens": [
			{"pos": Vector2(150, 480), "r": 20.0},
			{"pos": Vector2(360, 640), "r": 24.0},
			{"pos": Vector2(580, 760), "r": 30.0},
			{"pos": Vector2(150, 860), "r": 36.0},
			{"pos": Vector2(420, 980), "r": 44.0},
		],
		"bees": [
			{"pos": Vector2(590, 430), "speed": 80.76923076923077},
		],
	},
	# 83 laser_boulder
	{
		"hint": "Lass den Felsen in den Laser fallen!",
		"dough_color": Color(1, 1, 1),
		"dough": FULL,
		"stones": [
			[Vector2(470, 831), Vector2(700, 831), Vector2(700, 861), Vector2(470, 861)],
		],
		"hero": {"pos": Vector2(150, 270), "r": 24.0},
		"greens": [
			{"pos": Vector2(150, 460), "r": 20.0},
			{"pos": Vector2(360, 669), "r": 25.0},
			{"pos": Vector2(150, 939), "r": 31.0},
			{"pos": Vector2(560, 1069), "r": 38.0},
		],
		"lasers": [
			{"a": Vector2(688, 789), "b": Vector2(32, 789), "on": 0.0, "off": 0.0, "phase": 0.0},
		],
		"boulders": [
			{"pos": Vector2(585, 589), "r": 42.0},
		],
	},
	# 84 fans
	{
		"hint": "Lass dich hochpusten!",
		"dough_color": Color(1, 1, 1),
		"dough": [Rect2(20, 300, 680, 200)],
		"stones": [
			[Vector2(20, 640), Vector2(190, 640), Vector2(190, 670), Vector2(20, 670)],
			[Vector2(530, 640), Vector2(700, 640), Vector2(700, 670), Vector2(530, 670)],
			[Vector2(20, 900), Vector2(150, 900), Vector2(150, 930), Vector2(20, 930)],
			[Vector2(570, 900), Vector2(700, 900), Vector2(700, 930), Vector2(570, 930)],
		],
		"hero": {"pos": Vector2(360, 270), "r": 24.0},
		"greens": [
			{"pos": Vector2(90, 619), "r": 20.0},
			{"pos": Vector2(620, 874), "r": 25.0},
			{"pos": Vector2(610, 608), "r": 31.0},
			{"pos": Vector2(85, 862), "r": 37.0},
			{"pos": Vector2(110, 1194), "r": 45.0},
			{"pos": Vector2(620, 1184), "r": 55.0},
		],
		"fans": [
			{"pos": Vector2(360, 1240), "angle": 0.0, "length": 620.0, "strength": 1900.0},
		],
	},
	# 85 stairs
	{
		"hint": "Die Treppe runter, aber in welcher Reihenfolge?",
		"dough_color": Color(1, 1, 1),
		"dough": FULL,
		"stones": [
			[Vector2(20, 520), Vector2(230, 520), Vector2(230, 560), Vector2(20, 560)],
			[Vector2(245, 720), Vector2(475, 720), Vector2(475, 760), Vector2(245, 760)],
			[Vector2(490, 920), Vector2(700, 920), Vector2(700, 960), Vector2(490, 960)],
		],
		"hero": {"pos": Vector2(60, 496), "r": 24.0},
		"greens": [
			{"pos": Vector2(170, 498), "r": 21.0},
			{"pos": Vector2(430, 693), "r": 26.0},
			{"pos": Vector2(300, 687), "r": 32.0},
			{"pos": Vector2(640, 879), "r": 40.0},
			{"pos": Vector2(540, 869), "r": 50.0},
			{"pos": Vector2(200, 1179), "r": 60.0},
		],
	},
	# 86 springs
	{
		"hint": "Hüpf von Trampolin zu Trampolin!",
		"dough_color": Color(1, 1, 1),
		"dough": [Rect2(20, 300, 680, 220)],
		"stones": [
			[Vector2(20, 720), Vector2(160, 720), Vector2(160, 750), Vector2(20, 750)],
			[Vector2(560, 720), Vector2(700, 720), Vector2(700, 750), Vector2(560, 750)],
			[Vector2(290, 560), Vector2(430, 560), Vector2(430, 590), Vector2(290, 590)],
		],
		"hero": {"pos": Vector2(360, 270), "r": 24.0},
		"greens": [
			{"pos": Vector2(90, 698), "r": 21.0},
			{"pos": Vector2(630, 694), "r": 25.0},
			{"pos": Vector2(360, 528), "r": 31.0},
			{"pos": Vector2(60, 1201), "r": 38.0},
			{"pos": Vector2(653, 1193), "r": 46.0},
		],
		"springs": [
			{"pos": Vector2(200, 1240), "angle": 10.0},
			{"pos": Vector2(520, 1240), "angle": -10.0},
		],
	},
	# 87 thorns
	{
		"hint": "Dornen überall! Vorsichtig graben.",
		"dough_color": Color(1, 1, 1),
		"dough": FULL,
		"stones": [
			[Vector2(20, 640), Vector2(300, 640), Vector2(300, 670), Vector2(20, 670)],
			[Vector2(420, 900), Vector2(700, 900), Vector2(700, 930), Vector2(420, 930)],
		],
		"hero": {"pos": Vector2(560, 270), "r": 24.0},
		"greens": [
			{"pos": Vector2(560, 470), "r": 20.0},
			{"pos": Vector2(400, 720), "r": 25.0},
			{"pos": Vector2(150, 820), "r": 31.0},
			{"pos": Vector2(560, 1060), "r": 38.0},
			{"pos": Vector2(440, 1194), "r": 46.0},
		],
		"thorns": [
			{"a": Vector2(24, 640), "b": Vector2(296, 640)},
			{"a": Vector2(424, 900), "b": Vector2(696, 900)},
			{"a": Vector2(20, 1240), "b": Vector2(300, 1240)},
		],
	},
	# 88 portals
	{
		"hint": "Welches Portal führt wohin?",
		"dough_color": Color(1, 1, 1),
		"dough": FULL,
		"stones": [
			[Vector2(240, 300), Vector2(260, 300), Vector2(260, 1240), Vector2(240, 1240)],
			[Vector2(460, 300), Vector2(480, 300), Vector2(480, 1240), Vector2(460, 1240)],
		],
		"hero": {"pos": Vector2(360, 270), "r": 24.0},
		"greens": [
			{"pos": Vector2(360, 700), "r": 20.0},
			{"pos": Vector2(590, 560), "r": 24.0},
			{"pos": Vector2(590, 900), "r": 30.0},
			{"pos": Vector2(130, 600), "r": 36.0},
			{"pos": Vector2(130, 900), "r": 45.0},
			{"pos": Vector2(130, 1185), "r": 55.0},
		],
		"portals": [
			{"a": Vector2(360, 1190), "b": Vector2(590, 400)},
			{"a": Vector2(590, 1190), "b": Vector2(130, 400)},
		],
	},
	# 89 spikerain
	{
		"hint": "Stacheln fallen, wenn du gräbst!",
		"dough_color": Color(1, 1, 1),
		"dough": FULL,
		"stones": [
		],
		"hero": {"pos": Vector2(360, 470), "r": 24.0},
		"greens": [
			{"pos": Vector2(260, 560), "r": 20.0},
			{"pos": Vector2(470, 680), "r": 24.0},
			{"pos": Vector2(150, 820), "r": 29.0},
			{"pos": Vector2(580, 900), "r": 37.0},
			{"pos": Vector2(360, 1040), "r": 46.0},
		],
		"spikes": [
			{"pos": Vector2(150, 360), "r": 17.353846153846153},
			{"pos": Vector2(360, 360), "r": 17.353846153846153},
		],
	},
	# 90 mix
	{
		"hint": "Alles auf einmal!",
		"dough_color": Color(1, 1, 1),
		"dough": FULL,
		"stones": [
			[Vector2(20, 760), Vector2(250, 760), Vector2(250, 790), Vector2(20, 790)],
			[Vector2(470, 762), Vector2(700, 762), Vector2(700, 792), Vector2(470, 792)],
		],
		"hero": {"pos": Vector2(150, 280), "r": 24.0},
		"greens": [
			{"pos": Vector2(150, 460), "r": 20.0},
			{"pos": Vector2(360, 560), "r": 26.0},
			{"pos": Vector2(150, 640), "r": 31.0},
			{"pos": Vector2(360, 900), "r": 39.0},
			{"pos": Vector2(150, 1100), "r": 48.0},
		],
		"lasers": [
			{"a": Vector2(688, 720), "b": Vector2(32, 720), "on": 0.0, "off": 0.0, "phase": 0.0},
		],
		"boulders": [
			{"pos": Vector2(560, 520), "r": 40.0},
		],
		"bees": [
			{"pos": Vector2(590, 1100), "speed": 80.0},
		],
		"thorns": [
			{"a": Vector2(24, 760), "b": Vector2(246, 760)},
		],
	},
	# 91 zigzag
	{
		"hint": "Die Reihenfolge zählt!",
		"dough_color": Color(1, 1, 1),
		"dough": FULL,
		"stones": [
		],
		"hero": {"pos": Vector2(360, 270), "r": 24.0},
		"greens": [
			{"pos": Vector2(140, 440), "r": 21.0},
			{"pos": Vector2(580, 592), "r": 25.0},
			{"pos": Vector2(140, 744), "r": 31.0},
			{"pos": Vector2(580, 896), "r": 37.0},
			{"pos": Vector2(140, 1048), "r": 45.0},
			{"pos": Vector2(580, 1184), "r": 56.0},
		],
	},
	# 92 gap
	{
		"hint": "Erst durch die Enge!",
		"dough_color": Color(1, 1, 1),
		"dough": FULL,
		"stones": [
			[Vector2(20, 590), Vector2(333, 590), Vector2(333, 630), Vector2(20, 630)],
			[Vector2(387, 590), Vector2(700, 590), Vector2(700, 630), Vector2(387, 630)],
		],
		"hero": {"pos": Vector2(360, 270), "r": 24.0},
		"greens": [
			{"pos": Vector2(150, 430), "r": 21.0},
			{"pos": Vector2(570, 560), "r": 26.0},
			{"pos": Vector2(150, 790), "r": 32.0},
			{"pos": Vector2(570, 1005), "r": 39.0},
			{"pos": Vector2(360, 1193), "r": 47.0},
		],
	},
	# 93 blink
	{
		"hint": "Warte auf die Lücke!",
		"dough_color": Color(1, 1, 1),
		"dough": FULL,
		"stones": [
		],
		"hero": {"pos": Vector2(360, 270), "r": 24.0},
		"greens": [
			{"pos": Vector2(150, 430), "r": 21.0},
			{"pos": Vector2(570, 595), "r": 26.0},
			{"pos": Vector2(150, 895), "r": 31.0},
			{"pos": Vector2(570, 1201), "r": 39.0},
		],
		"lasers": [
			{"a": Vector2(32, 520), "b": Vector2(688, 520), "on": 1.56, "off": 1.6, "phase": 0.0},
			{"a": Vector2(32, 820), "b": Vector2(688, 820), "on": 1.56, "off": 1.6, "phase": 0.9},
		],
	},
	# 94 bees
	{
		"hint": "Die Biene! Grab nicht zu früh zu ihr.",
		"dough_color": Color(1, 1, 1),
		"dough": FULL,
		"stones": [
		],
		"hero": {"pos": Vector2(200, 270), "r": 24.0},
		"greens": [
			{"pos": Vector2(150, 480), "r": 20.0},
			{"pos": Vector2(360, 640), "r": 25.0},
			{"pos": Vector2(580, 760), "r": 31.0},
			{"pos": Vector2(150, 860), "r": 38.0},
			{"pos": Vector2(420, 980), "r": 47.0},
		],
		"bees": [
			{"pos": Vector2(590, 430), "speed": 85.38461538461539},
		],
	},
	# 95 laser_boulder
	{
		"hint": "Lass den Felsen in den Laser fallen!",
		"dough_color": Color(1, 1, 1),
		"dough": FULL,
		"stones": [
			[Vector2(470, 853), Vector2(700, 853), Vector2(700, 883), Vector2(470, 883)],
		],
		"hero": {"pos": Vector2(150, 270), "r": 24.0},
		"greens": [
			{"pos": Vector2(150, 460), "r": 20.0},
			{"pos": Vector2(360, 691), "r": 26.0},
			{"pos": Vector2(150, 961), "r": 31.0},
			{"pos": Vector2(560, 1091), "r": 40.0},
		],
		"lasers": [
			{"a": Vector2(688, 811), "b": Vector2(32, 811), "on": 0.0, "off": 0.0, "phase": 0.0},
		],
		"boulders": [
			{"pos": Vector2(585, 611), "r": 42.0},
		],
	},
	# 96 fans
	{
		"hint": "Lass dich hochpusten!",
		"dough_color": Color(1, 1, 1),
		"dough": [Rect2(20, 300, 680, 200)],
		"stones": [
			[Vector2(20, 640), Vector2(190, 640), Vector2(190, 670), Vector2(20, 670)],
			[Vector2(530, 640), Vector2(700, 640), Vector2(700, 670), Vector2(530, 670)],
			[Vector2(20, 900), Vector2(150, 900), Vector2(150, 930), Vector2(20, 930)],
			[Vector2(570, 900), Vector2(700, 900), Vector2(700, 930), Vector2(570, 930)],
		],
		"hero": {"pos": Vector2(360, 270), "r": 24.0},
		"greens": [
			{"pos": Vector2(90, 619), "r": 20.0},
			{"pos": Vector2(620, 874), "r": 25.0},
			{"pos": Vector2(610, 607), "r": 32.0},
			{"pos": Vector2(85, 860), "r": 39.0},
			{"pos": Vector2(110, 1190), "r": 49.0},
			{"pos": Vector2(620, 1178), "r": 61.0},
		],
		"fans": [
			{"pos": Vector2(360, 1240), "angle": 0.0, "length": 620.0, "strength": 1900.0},
		],
	},
	# 97 stairs
	{
		"hint": "Die Treppe runter, aber in welcher Reihenfolge?",
		"dough_color": Color(1, 1, 1),
		"dough": FULL,
		"stones": [
			[Vector2(20, 520), Vector2(230, 520), Vector2(230, 560), Vector2(20, 560)],
			[Vector2(245, 720), Vector2(475, 720), Vector2(475, 760), Vector2(245, 760)],
			[Vector2(490, 920), Vector2(700, 920), Vector2(700, 960), Vector2(490, 960)],
		],
		"hero": {"pos": Vector2(60, 496), "r": 24.0},
		"greens": [
			{"pos": Vector2(170, 499), "r": 20.0},
			{"pos": Vector2(430, 693), "r": 26.0},
			{"pos": Vector2(300, 687), "r": 32.0},
			{"pos": Vector2(640, 879), "r": 40.0},
			{"pos": Vector2(540, 869), "r": 50.0},
			{"pos": Vector2(200, 1178), "r": 61.0},
		],
	},
	# 98 springs
	{
		"hint": "Hüpf von Trampolin zu Trampolin!",
		"dough_color": Color(1, 1, 1),
		"dough": [Rect2(20, 300, 680, 220)],
		"stones": [
			[Vector2(20, 720), Vector2(160, 720), Vector2(160, 750), Vector2(20, 750)],
			[Vector2(560, 720), Vector2(700, 720), Vector2(700, 750), Vector2(560, 750)],
			[Vector2(290, 560), Vector2(430, 560), Vector2(430, 590), Vector2(290, 590)],
		],
		"hero": {"pos": Vector2(360, 270), "r": 24.0},
		"greens": [
			{"pos": Vector2(90, 698), "r": 21.0},
			{"pos": Vector2(630, 693), "r": 26.0},
			{"pos": Vector2(360, 528), "r": 31.0},
			{"pos": Vector2(60, 1200), "r": 39.0},
			{"pos": Vector2(652, 1192), "r": 47.0},
		],
		"springs": [
			{"pos": Vector2(200, 1240), "angle": 10.0},
			{"pos": Vector2(520, 1240), "angle": -10.0},
		],
	},
	# 99 thorns
	{
		"hint": "Dornen überall! Vorsichtig graben.",
		"dough_color": Color(1, 1, 1),
		"dough": FULL,
		"stones": [
			[Vector2(20, 640), Vector2(300, 640), Vector2(300, 670), Vector2(20, 670)],
			[Vector2(420, 900), Vector2(700, 900), Vector2(700, 930), Vector2(420, 930)],
		],
		"hero": {"pos": Vector2(560, 270), "r": 24.0},
		"greens": [
			{"pos": Vector2(560, 470), "r": 21.0},
			{"pos": Vector2(400, 720), "r": 26.0},
			{"pos": Vector2(150, 820), "r": 31.0},
			{"pos": Vector2(560, 1060), "r": 39.0},
			{"pos": Vector2(440, 1192), "r": 48.0},
		],
		"thorns": [
			{"a": Vector2(24, 640), "b": Vector2(296, 640)},
			{"a": Vector2(424, 900), "b": Vector2(696, 900)},
			{"a": Vector2(20, 1240), "b": Vector2(300, 1240)},
		],
	},
	# 100 portals
	{
		"hint": "Welches Portal führt wohin?",
		"dough_color": Color(1, 1, 1),
		"dough": FULL,
		"stones": [
			[Vector2(240, 300), Vector2(260, 300), Vector2(260, 1240), Vector2(240, 1240)],
			[Vector2(460, 300), Vector2(480, 300), Vector2(480, 1240), Vector2(460, 1240)],
		],
		"hero": {"pos": Vector2(360, 270), "r": 24.0},
		"greens": [
			{"pos": Vector2(360, 700), "r": 20.0},
			{"pos": Vector2(590, 560), "r": 26.0},
			{"pos": Vector2(590, 900), "r": 31.0},
			{"pos": Vector2(130, 600), "r": 39.0},
			{"pos": Vector2(130, 900), "r": 49.0},
			{"pos": Vector2(130, 1182), "r": 58.0},
		],
		"portals": [
			{"a": Vector2(360, 1190), "b": Vector2(590, 400)},
			{"a": Vector2(590, 1190), "b": Vector2(130, 400)},
		],
		"lasers": [
			{"a": Vector2(484, 780), "b": Vector2(688, 780), "on": 1.5, "off": 1.5, "phase": 0.0},
		],
	},
	# 101 spikerain
	{
		"hint": "Stacheln fallen, wenn du gräbst!",
		"dough_color": Color(1, 1, 1),
		"dough": FULL,
		"stones": [
		],
		"hero": {"pos": Vector2(360, 470), "r": 24.0},
		"greens": [
			{"pos": Vector2(260, 560), "r": 21.0},
			{"pos": Vector2(470, 680), "r": 26.0},
			{"pos": Vector2(150, 820), "r": 32.0},
			{"pos": Vector2(580, 900), "r": 40.0},
			{"pos": Vector2(360, 1040), "r": 48.0},
			{"pos": Vector2(150, 1179), "r": 61.0},
		],
		"spikes": [
			{"pos": Vector2(150, 360), "r": 18.092307692307692},
			{"pos": Vector2(360, 360), "r": 18.092307692307692},
		],
	},
	# 102 mix
	{
		"hint": "Alles auf einmal!",
		"dough_color": Color(1, 1, 1),
		"dough": FULL,
		"stones": [
			[Vector2(20, 760), Vector2(250, 760), Vector2(250, 790), Vector2(20, 790)],
			[Vector2(470, 762), Vector2(700, 762), Vector2(700, 792), Vector2(470, 792)],
		],
		"hero": {"pos": Vector2(150, 280), "r": 24.0},
		"greens": [
			{"pos": Vector2(150, 460), "r": 21.0},
			{"pos": Vector2(360, 560), "r": 27.0},
			{"pos": Vector2(150, 640), "r": 34.0},
			{"pos": Vector2(360, 900), "r": 40.0},
			{"pos": Vector2(150, 1100), "r": 51.0},
			{"pos": Vector2(360, 1178), "r": 62.0},
		],
		"lasers": [
			{"a": Vector2(688, 720), "b": Vector2(32, 720), "on": 0.0, "off": 0.0, "phase": 0.0},
		],
		"boulders": [
			{"pos": Vector2(560, 520), "r": 40.0},
		],
		"bees": [
			{"pos": Vector2(590, 1100), "speed": 80.0},
		],
		"thorns": [
			{"a": Vector2(24, 760), "b": Vector2(246, 760)},
		],
	},
	# 103 zigzag
	{
		"hint": "Die Grosse oben kommt später!",
		"dough_color": Color(1, 1, 1),
		"dough": FULL,
		"stones": [
		],
		"hero": {"pos": Vector2(360, 270), "r": 24.0},
		"greens": [
			{"pos": Vector2(140, 440), "r": 21.0},
			{"pos": Vector2(580, 592), "r": 26.0},
			{"pos": Vector2(140, 744), "r": 33.0},
			{"pos": Vector2(580, 896), "r": 40.0},
			{"pos": Vector2(360, 600), "r": 48.0},
			{"pos": Vector2(580, 1181), "r": 59.0},
		],
	},
	# 104 gap
	{
		"hint": "Erst durch die Enge!",
		"dough_color": Color(1, 1, 1),
		"dough": FULL,
		"stones": [
			[Vector2(20, 605), Vector2(333, 605), Vector2(333, 645), Vector2(20, 645)],
			[Vector2(387, 605), Vector2(700, 605), Vector2(700, 645), Vector2(387, 645)],
		],
		"hero": {"pos": Vector2(360, 270), "r": 24.0},
		"greens": [
			{"pos": Vector2(150, 430), "r": 21.0},
			{"pos": Vector2(570, 575), "r": 26.0},
			{"pos": Vector2(150, 805), "r": 32.0},
			{"pos": Vector2(570, 943), "r": 40.0},
			{"pos": Vector2(360, 1082), "r": 49.0},
			{"pos": Vector2(150, 1179), "r": 61.0},
		],
	},
	# 105 blink
	{
		"hint": "Warte auf die Lücke!",
		"dough_color": Color(1, 1, 1),
		"dough": FULL,
		"stones": [
		],
		"hero": {"pos": Vector2(360, 270), "r": 24.0},
		"greens": [
			{"pos": Vector2(150, 430), "r": 21.0},
			{"pos": Vector2(570, 595), "r": 27.0},
			{"pos": Vector2(150, 795), "r": 34.0},
			{"pos": Vector2(570, 995), "r": 42.0},
			{"pos": Vector2(150, 1187), "r": 53.0},
		],
		"lasers": [
			{"a": Vector2(32, 520), "b": Vector2(688, 520), "on": 1.4492307692307693, "off": 1.6, "phase": 0.0},
			{"a": Vector2(32, 720), "b": Vector2(688, 720), "on": 1.4492307692307693, "off": 1.6, "phase": 0.9},
			{"a": Vector2(32, 920), "b": Vector2(688, 920), "on": 1.4492307692307693, "off": 1.6, "phase": 1.8},
		],
	},
	# 106 bees
	{
		"hint": "Zwei Bienen! Sie stechen auch die Roten.",
		"dough_color": Color(1, 1, 1),
		"dough": FULL,
		"stones": [
		],
		"hero": {"pos": Vector2(200, 270), "r": 24.0},
		"greens": [
			{"pos": Vector2(150, 480), "r": 21.0},
			{"pos": Vector2(360, 640), "r": 27.0},
			{"pos": Vector2(580, 760), "r": 33.0},
			{"pos": Vector2(150, 860), "r": 41.0},
			{"pos": Vector2(420, 980), "r": 50.0},
			{"pos": Vector2(590, 1120), "r": 63.0},
		],
		"bees": [
			{"pos": Vector2(590, 430), "speed": 90.0},
			{"pos": Vector2(130, 1000), "speed": 90.0},
		],
	},
	# 107 laser_boulder
	{
		"hint": "Zwei Laser! Einer blinkt.",
		"dough_color": Color(1, 1, 1),
		"dough": FULL,
		"stones": [
			[Vector2(20, 875), Vector2(250, 875), Vector2(250, 905), Vector2(20, 905)],
		],
		"hero": {"pos": Vector2(570, 270), "r": 24.0},
		"greens": [
			{"pos": Vector2(570, 460), "r": 21.0},
			{"pos": Vector2(360, 713), "r": 27.0},
			{"pos": Vector2(150, 983), "r": 33.0},
			{"pos": Vector2(560, 1113), "r": 40.0},
			{"pos": Vector2(150, 1189), "r": 51.0},
		],
		"lasers": [
			{"a": Vector2(32, 833), "b": Vector2(688, 833), "on": 0.0, "off": 0.0, "phase": 0.0},
			{"a": Vector2(32, 560), "b": Vector2(688, 560), "on": 1.6, "off": 1.6, "phase": 1.7169967396215275},
		],
		"boulders": [
			{"pos": Vector2(135, 633), "r": 42.0},
		],
	},
	# 108 fans
	{
		"hint": "Pass auf die Stachelkugel auf!",
		"dough_color": Color(1, 1, 1),
		"dough": [Rect2(20, 300, 680, 200)],
		"stones": [
			[Vector2(20, 640), Vector2(190, 640), Vector2(190, 670), Vector2(20, 670)],
			[Vector2(530, 640), Vector2(700, 640), Vector2(700, 670), Vector2(530, 670)],
			[Vector2(20, 900), Vector2(150, 900), Vector2(150, 930), Vector2(20, 930)],
			[Vector2(570, 900), Vector2(700, 900), Vector2(700, 930), Vector2(570, 930)],
		],
		"hero": {"pos": Vector2(360, 270), "r": 24.0},
		"greens": [
			{"pos": Vector2(90, 618), "r": 21.0},
			{"pos": Vector2(620, 873), "r": 26.0},
			{"pos": Vector2(610, 606), "r": 33.0},
			{"pos": Vector2(85, 858), "r": 41.0},
			{"pos": Vector2(110, 1188), "r": 51.0},
			{"pos": Vector2(620, 1177), "r": 62.0},
		],
		"fans": [
			{"pos": Vector2(360, 1240), "angle": 0.0, "length": 620.0, "strength": 1900.0},
		],
		"spikes": [
			{"pos": Vector2(360, 360), "r": 16.0},
		],
	},
	# 109 stairs
	{
		"hint": "Der Grosse steht im Weg! Kipp das Handy.",
		"dough_color": Color(1, 1, 1),
		"dough": FULL,
		"stones": [
			[Vector2(20, 520), Vector2(230, 520), Vector2(230, 560), Vector2(20, 560)],
			[Vector2(245, 720), Vector2(475, 720), Vector2(475, 760), Vector2(245, 760)],
			[Vector2(490, 920), Vector2(700, 920), Vector2(700, 960), Vector2(490, 960)],
		],
		"hero": {"pos": Vector2(60, 496), "r": 24.0},
		"greens": [
			{"pos": Vector2(170, 498), "r": 21.0},
			{"pos": Vector2(300, 693), "r": 26.0},
			{"pos": Vector2(430, 686), "r": 33.0},
			{"pos": Vector2(540, 879), "r": 40.0},
			{"pos": Vector2(640, 869), "r": 50.0},
			{"pos": Vector2(200, 1174), "r": 65.0},
		],
	},
	# 110 springs
	{
		"hint": "Nicht in die Dornen fallen!",
		"dough_color": Color(1, 1, 1),
		"dough": [Rect2(20, 300, 680, 220)],
		"stones": [
			[Vector2(20, 720), Vector2(160, 720), Vector2(160, 750), Vector2(20, 750)],
			[Vector2(560, 720), Vector2(700, 720), Vector2(700, 750), Vector2(560, 750)],
			[Vector2(290, 560), Vector2(430, 560), Vector2(430, 590), Vector2(290, 590)],
		],
		"hero": {"pos": Vector2(360, 270), "r": 24.0},
		"greens": [
			{"pos": Vector2(90, 698), "r": 21.0},
			{"pos": Vector2(630, 693), "r": 26.0},
			{"pos": Vector2(360, 526), "r": 33.0},
			{"pos": Vector2(62, 1198), "r": 41.0},
			{"pos": Vector2(649, 1189), "r": 50.0},
		],
		"springs": [
			{"pos": Vector2(200, 1240), "angle": 10.0},
			{"pos": Vector2(520, 1240), "angle": -10.0},
		],
		"thorns": [
			{"a": Vector2(300, 1240), "b": Vector2(420, 1240)},
		],
	},
	# 111 thorns
	{
		"hint": "Dornen überall! Vorsichtig graben.",
		"dough_color": Color(1, 1, 1),
		"dough": FULL,
		"stones": [
			[Vector2(20, 640), Vector2(300, 640), Vector2(300, 670), Vector2(20, 670)],
			[Vector2(420, 900), Vector2(700, 900), Vector2(700, 930), Vector2(420, 930)],
		],
		"hero": {"pos": Vector2(560, 270), "r": 24.0},
		"greens": [
			{"pos": Vector2(560, 470), "r": 21.0},
			{"pos": Vector2(400, 720), "r": 26.0},
			{"pos": Vector2(150, 820), "r": 32.0},
			{"pos": Vector2(560, 1060), "r": 41.0},
			{"pos": Vector2(440, 1190), "r": 50.0},
			{"pos": Vector2(620, 1178), "r": 62.0},
		],
		"thorns": [
			{"a": Vector2(24, 640), "b": Vector2(296, 640)},
			{"a": Vector2(424, 900), "b": Vector2(696, 900)},
			{"a": Vector2(20, 1240), "b": Vector2(300, 1240)},
		],
	},
	# 112 portals
	{
		"hint": "Welches Portal führt wohin?",
		"dough_color": Color(1, 1, 1),
		"dough": FULL,
		"stones": [
			[Vector2(240, 300), Vector2(260, 300), Vector2(260, 1240), Vector2(240, 1240)],
			[Vector2(460, 300), Vector2(480, 300), Vector2(480, 1240), Vector2(460, 1240)],
		],
		"hero": {"pos": Vector2(360, 270), "r": 24.0},
		"greens": [
			{"pos": Vector2(360, 700), "r": 21.0},
			{"pos": Vector2(590, 560), "r": 26.0},
			{"pos": Vector2(590, 900), "r": 32.0},
			{"pos": Vector2(130, 600), "r": 41.0},
			{"pos": Vector2(130, 900), "r": 51.0},
			{"pos": Vector2(130, 1177), "r": 63.0},
		],
		"portals": [
			{"a": Vector2(360, 1190), "b": Vector2(590, 400)},
			{"a": Vector2(590, 1190), "b": Vector2(130, 400)},
		],
		"lasers": [
			{"a": Vector2(484, 780), "b": Vector2(688, 780), "on": 1.5, "off": 1.5, "phase": 0.0},
		],
	},
	# 113 spikerain
	{
		"hint": "Stacheln fallen, wenn du gräbst!",
		"dough_color": Color(1, 1, 1),
		"dough": FULL,
		"stones": [
		],
		"hero": {"pos": Vector2(360, 470), "r": 24.0},
		"greens": [
			{"pos": Vector2(260, 560), "r": 21.0},
			{"pos": Vector2(470, 680), "r": 26.0},
			{"pos": Vector2(150, 820), "r": 32.0},
			{"pos": Vector2(580, 900), "r": 39.0},
			{"pos": Vector2(360, 1040), "r": 50.0},
			{"pos": Vector2(150, 1178), "r": 62.0},
		],
		"spikes": [
			{"pos": Vector2(150, 360), "r": 18.83076923076923},
			{"pos": Vector2(360, 360), "r": 18.83076923076923},
			{"pos": Vector2(570, 360), "r": 18.83076923076923},
		],
	},
	# 114 mix
	{
		"hint": "Alles auf einmal!",
		"dough_color": Color(1, 1, 1),
		"dough": FULL,
		"stones": [
			[Vector2(20, 760), Vector2(250, 760), Vector2(250, 790), Vector2(20, 790)],
			[Vector2(470, 762), Vector2(700, 762), Vector2(700, 792), Vector2(470, 792)],
		],
		"hero": {"pos": Vector2(150, 280), "r": 24.0},
		"greens": [
			{"pos": Vector2(150, 460), "r": 22.0},
			{"pos": Vector2(360, 560), "r": 27.0},
			{"pos": Vector2(150, 640), "r": 34.0},
			{"pos": Vector2(360, 900), "r": 43.0},
			{"pos": Vector2(150, 1100), "r": 54.0},
			{"pos": Vector2(360, 1173), "r": 67.0},
		],
		"lasers": [
			{"a": Vector2(688, 720), "b": Vector2(32, 720), "on": 0.0, "off": 0.0, "phase": 0.0},
		],
		"boulders": [
			{"pos": Vector2(560, 520), "r": 40.0},
		],
		"bees": [
			{"pos": Vector2(590, 1100), "speed": 80.0},
		],
		"thorns": [
			{"a": Vector2(24, 760), "b": Vector2(246, 760)},
		],
	},
	# 115 zigzag
	{
		"hint": "Die Grosse oben kommt später!",
		"dough_color": Color(1, 1, 1),
		"dough": FULL,
		"stones": [
		],
		"hero": {"pos": Vector2(360, 270), "r": 24.0},
		"greens": [
			{"pos": Vector2(140, 440), "r": 22.0},
			{"pos": Vector2(580, 567), "r": 27.0},
			{"pos": Vector2(140, 693), "r": 33.0},
			{"pos": Vector2(580, 820), "r": 42.0},
			{"pos": Vector2(140, 947), "r": 54.0},
			{"pos": Vector2(360, 600), "r": 67.0},
			{"pos": Vector2(140, 1156), "r": 84.0},
		],
	},
	# 116 gap
	{
		"hint": "Erst durch die Enge!",
		"dough_color": Color(1, 1, 1),
		"dough": FULL,
		"stones": [
			[Vector2(20, 620), Vector2(493, 620), Vector2(493, 660), Vector2(20, 660)],
			[Vector2(547, 620), Vector2(700, 620), Vector2(700, 660), Vector2(547, 660)],
		],
		"hero": {"pos": Vector2(520, 270), "r": 24.0},
		"greens": [
			{"pos": Vector2(140, 420), "r": 22.0},
			{"pos": Vector2(140, 588), "r": 28.0},
			{"pos": Vector2(150, 820), "r": 34.0},
			{"pos": Vector2(570, 953), "r": 44.0},
			{"pos": Vector2(360, 1087), "r": 53.0},
			{"pos": Vector2(150, 1173), "r": 67.0},
		],
	},
	# 117 blink
	{
		"hint": "Warte auf die Lücke!",
		"dough_color": Color(1, 1, 1),
		"dough": FULL,
		"stones": [
		],
		"hero": {"pos": Vector2(360, 270), "r": 24.0},
		"greens": [
			{"pos": Vector2(150, 430), "r": 22.0},
			{"pos": Vector2(570, 595), "r": 27.0},
			{"pos": Vector2(150, 795), "r": 34.0},
			{"pos": Vector2(570, 995), "r": 42.0},
			{"pos": Vector2(150, 1186), "r": 54.0},
		],
		"lasers": [
			{"a": Vector2(32, 520), "b": Vector2(688, 520), "on": 1.3384615384615386, "off": 1.6, "phase": 0.0},
			{"a": Vector2(32, 720), "b": Vector2(688, 720), "on": 1.3384615384615386, "off": 1.6, "phase": 0.9},
			{"a": Vector2(32, 920), "b": Vector2(688, 920), "on": 1.3384615384615386, "off": 1.6, "phase": 1.8},
		],
	},
	# 118 bees
	{
		"hint": "Zwei Bienen! Sie stechen auch die Roten.",
		"dough_color": Color(1, 1, 1),
		"dough": FULL,
		"stones": [
		],
		"hero": {"pos": Vector2(200, 270), "r": 24.0},
		"greens": [
			{"pos": Vector2(150, 480), "r": 22.0},
			{"pos": Vector2(360, 640), "r": 26.0},
			{"pos": Vector2(580, 760), "r": 34.0},
			{"pos": Vector2(150, 860), "r": 41.0},
			{"pos": Vector2(420, 980), "r": 53.0},
			{"pos": Vector2(590, 1120), "r": 65.0},
		],
		"bees": [
			{"pos": Vector2(590, 430), "speed": 94.61538461538461},
			{"pos": Vector2(130, 1000), "speed": 94.61538461538461},
		],
	},
	# 119 laser_boulder
	{
		"hint": "Zwei Laser! Einer blinkt.",
		"dough_color": Color(1, 1, 1),
		"dough": FULL,
		"stones": [
			[Vector2(470, 898), Vector2(700, 898), Vector2(700, 928), Vector2(470, 928)],
		],
		"hero": {"pos": Vector2(150, 270), "r": 24.0},
		"greens": [
			{"pos": Vector2(150, 460), "r": 22.0},
			{"pos": Vector2(360, 736), "r": 28.0},
			{"pos": Vector2(150, 1006), "r": 34.0},
			{"pos": Vector2(560, 1136), "r": 43.0},
			{"pos": Vector2(150, 1187), "r": 53.0},
		],
		"lasers": [
			{"a": Vector2(688, 856), "b": Vector2(32, 856), "on": 0.0, "off": 0.0, "phase": 0.0},
			{"a": Vector2(32, 560), "b": Vector2(688, 560), "on": 1.6, "off": 1.6, "phase": 0.3770458666067694},
		],
		"boulders": [
			{"pos": Vector2(585, 656), "r": 42.0},
		],
	},
	# 120 fans
	{
		"hint": "Pass auf die Stachelkugel auf!",
		"dough_color": Color(1, 1, 1),
		"dough": [Rect2(20, 300, 680, 200)],
		"stones": [
			[Vector2(20, 640), Vector2(190, 640), Vector2(190, 670), Vector2(20, 670)],
			[Vector2(530, 640), Vector2(700, 640), Vector2(700, 670), Vector2(530, 670)],
			[Vector2(20, 900), Vector2(150, 900), Vector2(150, 930), Vector2(20, 930)],
			[Vector2(570, 900), Vector2(700, 900), Vector2(700, 930), Vector2(570, 930)],
		],
		"hero": {"pos": Vector2(360, 270), "r": 24.0},
		"greens": [
			{"pos": Vector2(90, 618), "r": 21.0},
			{"pos": Vector2(620, 872), "r": 27.0},
			{"pos": Vector2(610, 605), "r": 34.0},
			{"pos": Vector2(85, 858), "r": 41.0},
			{"pos": Vector2(110, 1187), "r": 52.0},
			{"pos": Vector2(620, 1174), "r": 65.0},
		],
		"fans": [
			{"pos": Vector2(360, 1240), "angle": 0.0, "length": 620.0, "strength": 1900.0},
		],
		"spikes": [
			{"pos": Vector2(360, 360), "r": 16.0},
		],
	},
	# 121 stairs
	{
		"hint": "Der Grosse steht im Weg! Kipp das Handy.",
		"dough_color": Color(1, 1, 1),
		"dough": FULL,
		"stones": [
			[Vector2(20, 520), Vector2(230, 520), Vector2(230, 560), Vector2(20, 560)],
			[Vector2(245, 720), Vector2(475, 720), Vector2(475, 760), Vector2(245, 760)],
			[Vector2(490, 920), Vector2(700, 920), Vector2(700, 960), Vector2(490, 960)],
		],
		"hero": {"pos": Vector2(60, 496), "r": 24.0},
		"greens": [
			{"pos": Vector2(170, 498), "r": 21.0},
			{"pos": Vector2(300, 693), "r": 26.0},
			{"pos": Vector2(430, 686), "r": 33.0},
			{"pos": Vector2(540, 878), "r": 41.0},
			{"pos": Vector2(640, 868), "r": 51.0},
			{"pos": Vector2(200, 1174), "r": 65.0},
		],
	},
	# 122 springs
	{
		"hint": "Nicht in die Dornen fallen!",
		"dough_color": Color(1, 1, 1),
		"dough": [Rect2(20, 300, 680, 220)],
		"stones": [
			[Vector2(20, 720), Vector2(160, 720), Vector2(160, 750), Vector2(20, 750)],
			[Vector2(560, 720), Vector2(700, 720), Vector2(700, 750), Vector2(560, 750)],
			[Vector2(290, 560), Vector2(430, 560), Vector2(430, 590), Vector2(290, 590)],
		],
		"hero": {"pos": Vector2(360, 270), "r": 24.0},
		"greens": [
			{"pos": Vector2(90, 697), "r": 22.0},
			{"pos": Vector2(630, 691), "r": 28.0},
			{"pos": Vector2(360, 524), "r": 35.0},
			{"pos": Vector2(64, 1196), "r": 43.0},
			{"pos": Vector2(645, 1185), "r": 54.0},
		],
		"springs": [
			{"pos": Vector2(200, 1240), "angle": 10.0},
			{"pos": Vector2(520, 1240), "angle": -10.0},
		],
		"thorns": [
			{"a": Vector2(300, 1240), "b": Vector2(420, 1240)},
		],
	},
	# 123 thorns
	{
		"hint": "Dornen überall! Vorsichtig graben.",
		"dough_color": Color(1, 1, 1),
		"dough": FULL,
		"stones": [
			[Vector2(20, 640), Vector2(300, 640), Vector2(300, 670), Vector2(20, 670)],
			[Vector2(420, 900), Vector2(700, 900), Vector2(700, 930), Vector2(420, 930)],
		],
		"hero": {"pos": Vector2(560, 270), "r": 24.0},
		"greens": [
			{"pos": Vector2(560, 470), "r": 22.0},
			{"pos": Vector2(400, 720), "r": 27.0},
			{"pos": Vector2(150, 820), "r": 33.0},
			{"pos": Vector2(560, 1060), "r": 42.0},
			{"pos": Vector2(440, 1188), "r": 52.0},
			{"pos": Vector2(620, 1174), "r": 66.0},
		],
		"thorns": [
			{"a": Vector2(24, 640), "b": Vector2(296, 640)},
			{"a": Vector2(424, 900), "b": Vector2(696, 900)},
			{"a": Vector2(20, 1240), "b": Vector2(300, 1240)},
		],
	},
	# 124 portals
	{
		"hint": "Welches Portal führt wohin?",
		"dough_color": Color(1, 1, 1),
		"dough": FULL,
		"stones": [
			[Vector2(240, 300), Vector2(260, 300), Vector2(260, 1240), Vector2(240, 1240)],
			[Vector2(460, 300), Vector2(480, 300), Vector2(480, 1240), Vector2(460, 1240)],
		],
		"hero": {"pos": Vector2(360, 270), "r": 24.0},
		"greens": [
			{"pos": Vector2(360, 700), "r": 21.0},
			{"pos": Vector2(590, 560), "r": 26.0},
			{"pos": Vector2(590, 900), "r": 34.0},
			{"pos": Vector2(130, 600), "r": 43.0},
			{"pos": Vector2(130, 900), "r": 53.0},
			{"pos": Vector2(130, 1174), "r": 66.0},
		],
		"portals": [
			{"a": Vector2(360, 1190), "b": Vector2(590, 400)},
			{"a": Vector2(590, 1190), "b": Vector2(130, 400)},
		],
		"lasers": [
			{"a": Vector2(484, 780), "b": Vector2(688, 780), "on": 1.5, "off": 1.5, "phase": 0.0},
		],
	},
	# 125 spikerain
	{
		"hint": "Stacheln fallen, wenn du gräbst!",
		"dough_color": Color(1, 1, 1),
		"dough": FULL,
		"stones": [
		],
		"hero": {"pos": Vector2(360, 470), "r": 24.0},
		"greens": [
			{"pos": Vector2(260, 560), "r": 22.0},
			{"pos": Vector2(470, 680), "r": 27.0},
			{"pos": Vector2(150, 820), "r": 34.0},
			{"pos": Vector2(580, 900), "r": 42.0},
			{"pos": Vector2(360, 1040), "r": 53.0},
			{"pos": Vector2(150, 1172), "r": 68.0},
		],
		"spikes": [
			{"pos": Vector2(150, 360), "r": 19.56923076923077},
			{"pos": Vector2(360, 360), "r": 19.56923076923077},
			{"pos": Vector2(570, 360), "r": 19.56923076923077},
		],
	},
	# 126 mix
	{
		"hint": "Alles auf einmal!",
		"dough_color": Color(1, 1, 1),
		"dough": FULL,
		"stones": [
			[Vector2(20, 760), Vector2(250, 760), Vector2(250, 790), Vector2(20, 790)],
			[Vector2(470, 762), Vector2(700, 762), Vector2(700, 792), Vector2(470, 792)],
		],
		"hero": {"pos": Vector2(150, 280), "r": 24.0},
		"greens": [
			{"pos": Vector2(150, 460), "r": 21.0},
			{"pos": Vector2(360, 560), "r": 28.0},
			{"pos": Vector2(150, 640), "r": 35.0},
			{"pos": Vector2(360, 900), "r": 44.0},
			{"pos": Vector2(150, 1100), "r": 57.0},
			{"pos": Vector2(360, 1171), "r": 69.0},
		],
		"lasers": [
			{"a": Vector2(688, 720), "b": Vector2(32, 720), "on": 0.0, "off": 0.0, "phase": 0.0},
		],
		"boulders": [
			{"pos": Vector2(560, 520), "r": 40.0},
		],
		"bees": [
			{"pos": Vector2(590, 1100), "speed": 80.0},
		],
		"thorns": [
			{"a": Vector2(24, 760), "b": Vector2(246, 760)},
		],
	},
	# 127 zigzag
	{
		"hint": "Die Grosse oben kommt später!",
		"dough_color": Color(1, 1, 1),
		"dough": FULL,
		"stones": [
		],
		"hero": {"pos": Vector2(360, 270), "r": 24.0},
		"greens": [
			{"pos": Vector2(140, 440), "r": 22.0},
			{"pos": Vector2(580, 567), "r": 28.0},
			{"pos": Vector2(140, 693), "r": 36.0},
			{"pos": Vector2(580, 820), "r": 44.0},
			{"pos": Vector2(140, 947), "r": 55.0},
			{"pos": Vector2(360, 600), "r": 70.0},
			{"pos": Vector2(140, 1151), "r": 89.0},
		],
	},
	# 128 gap
	{
		"hint": "Erst durch die Enge!",
		"dough_color": Color(1, 1, 1),
		"dough": FULL,
		"stones": [
			[Vector2(20, 635), Vector2(173, 635), Vector2(173, 675), Vector2(20, 675)],
			[Vector2(227, 635), Vector2(700, 635), Vector2(700, 675), Vector2(227, 675)],
		],
		"hero": {"pos": Vector2(200, 270), "r": 24.0},
		"greens": [
			{"pos": Vector2(580, 420), "r": 22.0},
			{"pos": Vector2(580, 604), "r": 27.0},
			{"pos": Vector2(150, 835), "r": 33.0},
			{"pos": Vector2(570, 963), "r": 43.0},
			{"pos": Vector2(360, 1092), "r": 54.0},
			{"pos": Vector2(150, 1173), "r": 67.0},
		],
	},
	# 129 blink
	{
		"hint": "Warte auf die Lücke!",
		"dough_color": Color(1, 1, 1),
		"dough": FULL,
		"stones": [
		],
		"hero": {"pos": Vector2(360, 270), "r": 24.0},
		"greens": [
			{"pos": Vector2(150, 430), "r": 22.0},
			{"pos": Vector2(570, 595), "r": 27.0},
			{"pos": Vector2(150, 795), "r": 35.0},
			{"pos": Vector2(570, 995), "r": 44.0},
			{"pos": Vector2(150, 1184), "r": 56.0},
		],
		"lasers": [
			{"a": Vector2(32, 520), "b": Vector2(688, 520), "on": 1.2276923076923079, "off": 1.6, "phase": 0.0},
			{"a": Vector2(32, 720), "b": Vector2(688, 720), "on": 1.2276923076923079, "off": 1.6, "phase": 0.9},
			{"a": Vector2(32, 920), "b": Vector2(688, 920), "on": 1.2276923076923079, "off": 1.6, "phase": 1.8},
		],
	},
	# 130 bees
	{
		"hint": "Zwei Bienen! Sie stechen auch die Roten.",
		"dough_color": Color(1, 1, 1),
		"dough": FULL,
		"stones": [
		],
		"hero": {"pos": Vector2(200, 270), "r": 24.0},
		"greens": [
			{"pos": Vector2(150, 480), "r": 22.0},
			{"pos": Vector2(360, 640), "r": 28.0},
			{"pos": Vector2(580, 760), "r": 35.0},
			{"pos": Vector2(150, 860), "r": 44.0},
			{"pos": Vector2(420, 980), "r": 55.0},
			{"pos": Vector2(590, 1120), "r": 70.0},
		],
		"bees": [
			{"pos": Vector2(590, 430), "speed": 99.23076923076923},
			{"pos": Vector2(130, 1000), "speed": 99.23076923076923},
		],
	},
	# 131 laser_boulder
	{
		"hint": "Zwei Laser! Einer blinkt.",
		"dough_color": Color(1, 1, 1),
		"dough": FULL,
		"stones": [
			[Vector2(470, 920), Vector2(700, 920), Vector2(700, 950), Vector2(470, 950)],
		],
		"hero": {"pos": Vector2(150, 270), "r": 24.0},
		"greens": [
			{"pos": Vector2(150, 460), "r": 22.0},
			{"pos": Vector2(360, 758), "r": 28.0},
			{"pos": Vector2(150, 1028), "r": 36.0},
			{"pos": Vector2(560, 1158), "r": 45.0},
			{"pos": Vector2(150, 1182), "r": 58.0},
		],
		"lasers": [
			{"a": Vector2(688, 878), "b": Vector2(32, 878), "on": 0.0, "off": 0.0, "phase": 0.0},
			{"a": Vector2(32, 560), "b": Vector2(688, 560), "on": 1.6, "off": 1.6, "phase": 2.600248051696754},
		],
		"boulders": [
			{"pos": Vector2(585, 678), "r": 42.0},
		],
	},
	# 132 fans
	{
		"hint": "Pass auf die Stachelkugel auf!",
		"dough_color": Color(1, 1, 1),
		"dough": [Rect2(20, 300, 680, 200)],
		"stones": [
			[Vector2(20, 640), Vector2(190, 640), Vector2(190, 670), Vector2(20, 670)],
			[Vector2(530, 640), Vector2(700, 640), Vector2(700, 670), Vector2(530, 670)],
			[Vector2(20, 900), Vector2(150, 900), Vector2(150, 930), Vector2(20, 930)],
			[Vector2(570, 900), Vector2(700, 900), Vector2(700, 930), Vector2(570, 930)],
		],
		"hero": {"pos": Vector2(360, 270), "r": 24.0},
		"greens": [
			{"pos": Vector2(90, 617), "r": 22.0},
			{"pos": Vector2(620, 871), "r": 28.0},
			{"pos": Vector2(610, 604), "r": 35.0},
			{"pos": Vector2(85, 856), "r": 43.0},
			{"pos": Vector2(110, 1184), "r": 55.0},
			{"pos": Vector2(620, 1171), "r": 68.0},
		],
		"fans": [
			{"pos": Vector2(360, 1240), "angle": 0.0, "length": 620.0, "strength": 1900.0},
		],
		"spikes": [
			{"pos": Vector2(360, 360), "r": 16.0},
		],
	},
]
