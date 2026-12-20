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
		"hero": {"pos": Vector2(360, 270), "r": 36.0},
		"greens": [
			{"pos": Vector2(140, 440), "r": 28.5},
			{"pos": Vector2(580, 630), "r": 34.5},
			{"pos": Vector2(140, 820), "r": 42.0},
			{"pos": Vector2(580, 1010), "r": 51.0},
			{"pos": Vector2(140, 1180), "r": 58.5},
		],
	},
	# 68 gap
	{
		"hint": "Erst durch die Enge!",
		"dough_color": Color(1, 1, 1),
		"dough": FULL,
		"stones": [
			[Vector2(20, 561), Vector2(160, 561), Vector2(160, 601), Vector2(20, 601)],
			[Vector2(240, 561), Vector2(700, 561), Vector2(700, 601), Vector2(240, 601)],
		],
		"hero": {"pos": Vector2(200, 270), "r": 36.0},
		"greens": [
			{"pos": Vector2(580, 420), "r": 30.0},
			{"pos": Vector2(580, 521), "r": 36.0},
			{"pos": Vector2(150, 761), "r": 43.5},
			{"pos": Vector2(570, 990), "r": 52.5},
			{"pos": Vector2(360, 1174), "r": 64.5},
		],
	},
	# 69 blink
	{
		"hint": "Warte auf die Lücke!",
		"dough_color": Color(1, 1, 1),
		"dough": FULL,
		"stones": [
		],
		"hero": {"pos": Vector2(360, 270), "r": 36.0},
		"greens": [
			{"pos": Vector2(150, 430), "r": 30.0},
			{"pos": Vector2(570, 595), "r": 36.0},
			{"pos": Vector2(150, 895), "r": 45.0},
			{"pos": Vector2(570, 1185), "r": 54.0},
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
		"hero": {"pos": Vector2(200, 270), "r": 36.0},
		"greens": [
			{"pos": Vector2(150, 480), "r": 28.5},
			{"pos": Vector2(360, 640), "r": 34.5},
			{"pos": Vector2(580, 760), "r": 42.0},
			{"pos": Vector2(150, 860), "r": 49.5},
			{"pos": Vector2(420, 980), "r": 60.0},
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
		"hero": {"pos": Vector2(570, 270), "r": 36.0},
		"greens": [
			{"pos": Vector2(570, 460), "r": 30.0},
			{"pos": Vector2(360, 647), "r": 36.0},
			{"pos": Vector2(150, 917), "r": 43.5},
			{"pos": Vector2(560, 1047), "r": 52.5},
		],
		"lasers": [
			{"a": Vector2(32, 767), "b": Vector2(688, 767), "on": 0.0, "off": 0.0, "phase": 0.0},
		],
		"boulders": [
			{"pos": Vector2(135, 567), "r": 52.5},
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
		"hero": {"pos": Vector2(360, 270), "r": 36.0},
		"greens": [
			{"pos": Vector2(90, 609), "r": 30.0},
			{"pos": Vector2(620, 863), "r": 36.0},
			{"pos": Vector2(610, 596), "r": 43.5},
			{"pos": Vector2(85, 845), "r": 54.0},
			{"pos": Vector2(110, 1173), "r": 66.0},
			{"pos": Vector2(620, 1160), "r": 79.5},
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
			[Vector2(477, 920), Vector2(700, 920), Vector2(700, 960), Vector2(477, 960)],
		],
		"hero": {"pos": Vector2(60, 484), "r": 36.0},
		"greens": [
			{"pos": Vector2(170, 489), "r": 30.0},
			{"pos": Vector2(430, 682), "r": 37.5},
			{"pos": Vector2(300, 674), "r": 45.0},
			{"pos": Vector2(645, 865), "r": 54.0},
			{"pos": Vector2(510, 850), "r": 67.5},
			{"pos": Vector2(200, 1155), "r": 84.0},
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
		"hero": {"pos": Vector2(360, 270), "r": 36.0},
		"greens": [
			{"pos": Vector2(90, 689), "r": 30.0},
			{"pos": Vector2(630, 682), "r": 37.5},
			{"pos": Vector2(360, 516), "r": 43.5},
			{"pos": Vector2(75, 1185), "r": 54.0},
			{"pos": Vector2(634, 1174), "r": 64.5},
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
		"hero": {"pos": Vector2(560, 270), "r": 36.0},
		"greens": [
			{"pos": Vector2(560, 470), "r": 30.0},
			{"pos": Vector2(400, 720), "r": 36.0},
			{"pos": Vector2(150, 820), "r": 45.0},
			{"pos": Vector2(560, 1060), "r": 54.0},
			{"pos": Vector2(440, 1172), "r": 67.5},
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
		"hero": {"pos": Vector2(360, 270), "r": 36.0},
		"greens": [
			{"pos": Vector2(360, 700), "r": 30.0},
			{"pos": Vector2(590, 560), "r": 37.5},
			{"pos": Vector2(590, 900), "r": 45.0},
			{"pos": Vector2(130, 600), "r": 54.0},
			{"pos": Vector2(130, 900), "r": 67.5},
			{"pos": Vector2(130, 1158), "r": 81.0},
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
		"hero": {"pos": Vector2(360, 470), "r": 36.0},
		"greens": [
			{"pos": Vector2(260, 560), "r": 31.5},
			{"pos": Vector2(470, 680), "r": 37.5},
			{"pos": Vector2(150, 820), "r": 46.5},
			{"pos": Vector2(580, 900), "r": 55.5},
			{"pos": Vector2(360, 1040), "r": 69.0},
		],
		"spikes": [
			{"pos": Vector2(150, 360), "r": 24.9},
			{"pos": Vector2(360, 360), "r": 24.9},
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
		"hero": {"pos": Vector2(150, 280), "r": 36.0},
		"greens": [
			{"pos": Vector2(150, 460), "r": 31.5},
			{"pos": Vector2(360, 560), "r": 39.0},
			{"pos": Vector2(150, 640), "r": 46.5},
			{"pos": Vector2(360, 900), "r": 57.0},
			{"pos": Vector2(150, 1100), "r": 70.5},
		],
		"lasers": [
			{"a": Vector2(688, 720), "b": Vector2(32, 720), "on": 0.0, "off": 0.0, "phase": 0.0},
		],
		"boulders": [
			{"pos": Vector2(560, 520), "r": 50.0},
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
		"hero": {"pos": Vector2(360, 270), "r": 36.0},
		"greens": [
			{"pos": Vector2(140, 440), "r": 30.0},
			{"pos": Vector2(580, 630), "r": 34.5},
			{"pos": Vector2(140, 820), "r": 43.5},
			{"pos": Vector2(580, 1010), "r": 54.0},
			{"pos": Vector2(140, 1176), "r": 63.0},
		],
	},
	# 80 gap
	{
		"hint": "Erst durch die Enge!",
		"dough_color": Color(1, 1, 1),
		"dough": FULL,
		"stones": [
			[Vector2(20, 576), Vector2(480, 576), Vector2(480, 616), Vector2(20, 616)],
			[Vector2(560, 576), Vector2(700, 576), Vector2(700, 616), Vector2(560, 616)],
		],
		"hero": {"pos": Vector2(520, 270), "r": 36.0},
		"greens": [
			{"pos": Vector2(140, 420), "r": 30.0},
			{"pos": Vector2(140, 536), "r": 36.0},
			{"pos": Vector2(150, 776), "r": 45.0},
			{"pos": Vector2(570, 998), "r": 55.5},
			{"pos": Vector2(360, 1172), "r": 67.5},
		],
	},
	# 81 blink
	{
		"hint": "Warte auf die Lücke!",
		"dough_color": Color(1, 1, 1),
		"dough": FULL,
		"stones": [
		],
		"hero": {"pos": Vector2(360, 270), "r": 36.0},
		"greens": [
			{"pos": Vector2(150, 430), "r": 30.0},
			{"pos": Vector2(570, 595), "r": 37.5},
			{"pos": Vector2(150, 895), "r": 45.0},
			{"pos": Vector2(570, 1182), "r": 57.0},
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
		"hero": {"pos": Vector2(200, 270), "r": 36.0},
		"greens": [
			{"pos": Vector2(150, 480), "r": 30.0},
			{"pos": Vector2(360, 640), "r": 36.0},
			{"pos": Vector2(580, 760), "r": 45.0},
			{"pos": Vector2(150, 860), "r": 54.0},
			{"pos": Vector2(420, 980), "r": 66.0},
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
		"hero": {"pos": Vector2(150, 270), "r": 36.0},
		"greens": [
			{"pos": Vector2(150, 460), "r": 30.0},
			{"pos": Vector2(360, 669), "r": 37.5},
			{"pos": Vector2(150, 939), "r": 46.5},
			{"pos": Vector2(560, 1069), "r": 57.0},
		],
		"lasers": [
			{"a": Vector2(688, 789), "b": Vector2(32, 789), "on": 0.0, "off": 0.0, "phase": 0.0},
		],
		"boulders": [
			{"pos": Vector2(585, 589), "r": 52.5},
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
		"hero": {"pos": Vector2(360, 270), "r": 36.0},
		"greens": [
			{"pos": Vector2(90, 609), "r": 30.0},
			{"pos": Vector2(620, 862), "r": 37.5},
			{"pos": Vector2(610, 592), "r": 46.5},
			{"pos": Vector2(85, 844), "r": 55.5},
			{"pos": Vector2(110, 1172), "r": 67.5},
			{"pos": Vector2(616, 1156), "r": 82.5},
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
			[Vector2(457, 920), Vector2(700, 920), Vector2(700, 960), Vector2(457, 960)],
		],
		"hero": {"pos": Vector2(60, 484), "r": 36.0},
		"greens": [
			{"pos": Vector2(170, 488), "r": 31.5},
			{"pos": Vector2(430, 680), "r": 39.0},
			{"pos": Vector2(300, 671), "r": 48.0},
			{"pos": Vector2(639, 859), "r": 60.0},
			{"pos": Vector2(494, 843), "r": 75.0},
			{"pos": Vector2(200, 1149), "r": 90.0},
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
		"hero": {"pos": Vector2(360, 270), "r": 36.0},
		"greens": [
			{"pos": Vector2(90, 688), "r": 31.5},
			{"pos": Vector2(630, 682), "r": 37.5},
			{"pos": Vector2(360, 512), "r": 46.5},
			{"pos": Vector2(78, 1182), "r": 57.0},
			{"pos": Vector2(630, 1170), "r": 69.0},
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
		"hero": {"pos": Vector2(560, 270), "r": 36.0},
		"greens": [
			{"pos": Vector2(560, 470), "r": 30.0},
			{"pos": Vector2(400, 720), "r": 37.5},
			{"pos": Vector2(150, 820), "r": 46.5},
			{"pos": Vector2(560, 1060), "r": 57.0},
			{"pos": Vector2(440, 1170), "r": 69.0},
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
		"hero": {"pos": Vector2(360, 270), "r": 36.0},
		"greens": [
			{"pos": Vector2(360, 700), "r": 30.0},
			{"pos": Vector2(590, 560), "r": 36.0},
			{"pos": Vector2(590, 900), "r": 45.0},
			{"pos": Vector2(130, 600), "r": 54.0},
			{"pos": Vector2(130, 900), "r": 67.5},
			{"pos": Vector2(130, 1156), "r": 82.5},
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
		"hero": {"pos": Vector2(360, 470), "r": 36.0},
		"greens": [
			{"pos": Vector2(260, 560), "r": 30.0},
			{"pos": Vector2(470, 680), "r": 36.0},
			{"pos": Vector2(150, 820), "r": 43.5},
			{"pos": Vector2(580, 900), "r": 55.5},
			{"pos": Vector2(360, 1040), "r": 69.0},
		],
		"spikes": [
			{"pos": Vector2(150, 360), "r": 26.0},
			{"pos": Vector2(360, 360), "r": 26.0},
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
		"hero": {"pos": Vector2(150, 280), "r": 36.0},
		"greens": [
			{"pos": Vector2(150, 460), "r": 30.0},
			{"pos": Vector2(360, 560), "r": 39.0},
			{"pos": Vector2(150, 640), "r": 46.5},
			{"pos": Vector2(360, 900), "r": 58.5},
			{"pos": Vector2(150, 1100), "r": 72.0},
		],
		"lasers": [
			{"a": Vector2(688, 720), "b": Vector2(32, 720), "on": 0.0, "off": 0.0, "phase": 0.0},
		],
		"boulders": [
			{"pos": Vector2(560, 520), "r": 50.0},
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
		"hero": {"pos": Vector2(360, 270), "r": 36.0},
		"greens": [
			{"pos": Vector2(140, 440), "r": 31.5},
			{"pos": Vector2(580, 592), "r": 37.5},
			{"pos": Vector2(140, 744), "r": 46.5},
			{"pos": Vector2(580, 896), "r": 55.5},
			{"pos": Vector2(140, 1048), "r": 67.5},
			{"pos": Vector2(580, 1155), "r": 84.0},
		],
	},
	# 92 gap
	{
		"hint": "Erst durch die Enge!",
		"dough_color": Color(1, 1, 1),
		"dough": FULL,
		"stones": [
			[Vector2(20, 590), Vector2(320, 590), Vector2(320, 630), Vector2(20, 630)],
			[Vector2(400, 590), Vector2(700, 590), Vector2(700, 630), Vector2(400, 630)],
		],
		"hero": {"pos": Vector2(360, 270), "r": 36.0},
		"greens": [
			{"pos": Vector2(150, 430), "r": 31.5},
			{"pos": Vector2(570, 547), "r": 39.0},
			{"pos": Vector2(150, 790), "r": 48.0},
			{"pos": Vector2(570, 1005), "r": 58.5},
			{"pos": Vector2(360, 1168), "r": 70.5},
		],
	},
	# 93 blink
	{
		"hint": "Warte auf die Lücke!",
		"dough_color": Color(1, 1, 1),
		"dough": FULL,
		"stones": [
		],
		"hero": {"pos": Vector2(360, 270), "r": 36.0},
		"greens": [
			{"pos": Vector2(150, 430), "r": 31.5},
			{"pos": Vector2(570, 595), "r": 39.0},
			{"pos": Vector2(150, 895), "r": 46.5},
			{"pos": Vector2(570, 1180), "r": 58.5},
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
		"hero": {"pos": Vector2(200, 270), "r": 36.0},
		"greens": [
			{"pos": Vector2(150, 480), "r": 30.0},
			{"pos": Vector2(360, 640), "r": 37.5},
			{"pos": Vector2(580, 760), "r": 46.5},
			{"pos": Vector2(150, 860), "r": 57.0},
			{"pos": Vector2(420, 980), "r": 70.5},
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
		"hero": {"pos": Vector2(150, 270), "r": 36.0},
		"greens": [
			{"pos": Vector2(150, 460), "r": 30.0},
			{"pos": Vector2(360, 691), "r": 39.0},
			{"pos": Vector2(150, 961), "r": 46.5},
			{"pos": Vector2(560, 1091), "r": 60.0},
		],
		"lasers": [
			{"a": Vector2(688, 811), "b": Vector2(32, 811), "on": 0.0, "off": 0.0, "phase": 0.0},
		],
		"boulders": [
			{"pos": Vector2(585, 611), "r": 52.5},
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
		"hero": {"pos": Vector2(360, 270), "r": 36.0},
		"greens": [
			{"pos": Vector2(90, 609), "r": 30.0},
			{"pos": Vector2(620, 862), "r": 37.5},
			{"pos": Vector2(610, 591), "r": 48.0},
			{"pos": Vector2(85, 840), "r": 58.5},
			{"pos": Vector2(110, 1166), "r": 73.5},
			{"pos": Vector2(608, 1148), "r": 91.5},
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
			[Vector2(457, 920), Vector2(700, 920), Vector2(700, 960), Vector2(457, 960)],
		],
		"hero": {"pos": Vector2(60, 484), "r": 36.0},
		"greens": [
			{"pos": Vector2(170, 489), "r": 30.0},
			{"pos": Vector2(430, 680), "r": 39.0},
			{"pos": Vector2(300, 671), "r": 48.0},
			{"pos": Vector2(639, 859), "r": 60.0},
			{"pos": Vector2(494, 843), "r": 75.0},
			{"pos": Vector2(200, 1148), "r": 91.5},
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
		"hero": {"pos": Vector2(360, 270), "r": 36.0},
		"greens": [
			{"pos": Vector2(90, 688), "r": 31.5},
			{"pos": Vector2(630, 680), "r": 39.0},
			{"pos": Vector2(360, 512), "r": 46.5},
			{"pos": Vector2(80, 1180), "r": 58.5},
			{"pos": Vector2(628, 1168), "r": 70.5},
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
		"hero": {"pos": Vector2(560, 270), "r": 36.0},
		"greens": [
			{"pos": Vector2(560, 470), "r": 31.5},
			{"pos": Vector2(400, 720), "r": 39.0},
			{"pos": Vector2(150, 820), "r": 46.5},
			{"pos": Vector2(560, 1060), "r": 58.5},
			{"pos": Vector2(440, 1167), "r": 72.0},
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
		"hero": {"pos": Vector2(360, 270), "r": 36.0},
		"greens": [
			{"pos": Vector2(360, 700), "r": 30.0},
			{"pos": Vector2(590, 560), "r": 39.0},
			{"pos": Vector2(590, 900), "r": 46.5},
			{"pos": Vector2(130, 600), "r": 58.5},
			{"pos": Vector2(130, 900), "r": 73.5},
			{"pos": Vector2(130, 1152), "r": 87.0},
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
		"hero": {"pos": Vector2(360, 470), "r": 36.0},
		"greens": [
			{"pos": Vector2(260, 560), "r": 31.5},
			{"pos": Vector2(470, 680), "r": 39.0},
			{"pos": Vector2(150, 820), "r": 48.0},
			{"pos": Vector2(580, 900), "r": 60.0},
			{"pos": Vector2(360, 1040), "r": 72.0},
			{"pos": Vector2(150, 1148), "r": 91.5},
		],
		"spikes": [
			{"pos": Vector2(150, 360), "r": 27.1},
			{"pos": Vector2(360, 360), "r": 27.1},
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
		"hero": {"pos": Vector2(150, 280), "r": 36.0},
		"greens": [
			{"pos": Vector2(150, 460), "r": 31.5},
			{"pos": Vector2(360, 560), "r": 40.5},
			{"pos": Vector2(150, 640), "r": 51.0},
			{"pos": Vector2(360, 900), "r": 60.0},
			{"pos": Vector2(150, 1100), "r": 76.5},
			{"pos": Vector2(360, 1146), "r": 93.0},
		],
		"lasers": [
			{"a": Vector2(688, 720), "b": Vector2(32, 720), "on": 0.0, "off": 0.0, "phase": 0.0},
		],
		"boulders": [
			{"pos": Vector2(560, 520), "r": 50.0},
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
		"hero": {"pos": Vector2(360, 270), "r": 36.0},
		"greens": [
			{"pos": Vector2(140, 440), "r": 31.5},
			{"pos": Vector2(580, 592), "r": 39.0},
			{"pos": Vector2(140, 744), "r": 49.5},
			{"pos": Vector2(580, 896), "r": 60.0},
			{"pos": Vector2(360, 600), "r": 72.0},
			{"pos": Vector2(580, 1150), "r": 88.5},
		],
	},
	# 104 gap
	{
		"hint": "Erst durch die Enge!",
		"dough_color": Color(1, 1, 1),
		"dough": FULL,
		"stones": [
			[Vector2(20, 605), Vector2(320, 605), Vector2(320, 645), Vector2(20, 645)],
			[Vector2(400, 605), Vector2(700, 605), Vector2(700, 645), Vector2(400, 645)],
		],
		"hero": {"pos": Vector2(360, 270), "r": 36.0},
		"greens": [
			{"pos": Vector2(150, 430), "r": 31.5},
			{"pos": Vector2(570, 562), "r": 39.0},
			{"pos": Vector2(150, 805), "r": 48.0},
			{"pos": Vector2(570, 943), "r": 60.0},
			{"pos": Vector2(360, 1082), "r": 73.5},
			{"pos": Vector2(150, 1148), "r": 91.5},
		],
	},
	# 105 blink
	{
		"hint": "Warte auf die Lücke!",
		"dough_color": Color(1, 1, 1),
		"dough": FULL,
		"stones": [
		],
		"hero": {"pos": Vector2(360, 270), "r": 36.0},
		"greens": [
			{"pos": Vector2(150, 430), "r": 31.5},
			{"pos": Vector2(570, 595), "r": 40.5},
			{"pos": Vector2(150, 795), "r": 51.0},
			{"pos": Vector2(570, 995), "r": 63.0},
			{"pos": Vector2(150, 1160), "r": 79.5},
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
		"hero": {"pos": Vector2(200, 270), "r": 36.0},
		"greens": [
			{"pos": Vector2(150, 480), "r": 31.5},
			{"pos": Vector2(360, 640), "r": 40.5},
			{"pos": Vector2(580, 760), "r": 49.5},
			{"pos": Vector2(150, 860), "r": 61.5},
			{"pos": Vector2(420, 980), "r": 75.0},
			{"pos": Vector2(590, 1120), "r": 94.5},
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
		"hero": {"pos": Vector2(570, 270), "r": 36.0},
		"greens": [
			{"pos": Vector2(570, 460), "r": 31.5},
			{"pos": Vector2(360, 713), "r": 40.5},
			{"pos": Vector2(150, 983), "r": 49.5},
			{"pos": Vector2(560, 1113), "r": 60.0},
			{"pos": Vector2(150, 1162), "r": 76.5},
		],
		"lasers": [
			{"a": Vector2(32, 833), "b": Vector2(688, 833), "on": 0.0, "off": 0.0, "phase": 0.0},
			{"a": Vector2(32, 560), "b": Vector2(688, 560), "on": 1.6, "off": 1.6, "phase": 1.7169967396215275},
		],
		"boulders": [
			{"pos": Vector2(135, 633), "r": 52.5},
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
		"hero": {"pos": Vector2(360, 270), "r": 36.0},
		"greens": [
			{"pos": Vector2(90, 608), "r": 31.5},
			{"pos": Vector2(620, 860), "r": 39.0},
			{"pos": Vector2(610, 590), "r": 49.5},
			{"pos": Vector2(85, 838), "r": 61.5},
			{"pos": Vector2(110, 1162), "r": 76.5},
			{"pos": Vector2(606, 1146), "r": 93.0},
		],
		"fans": [
			{"pos": Vector2(360, 1240), "angle": 0.0, "length": 620.0, "strength": 1900.0},
		],
		"spikes": [
			{"pos": Vector2(360, 360), "r": 24.0},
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
			[Vector2(450, 920), Vector2(700, 920), Vector2(700, 960), Vector2(450, 960)],
		],
		"hero": {"pos": Vector2(60, 484), "r": 36.0},
		"greens": [
			{"pos": Vector2(170, 488), "r": 31.5},
			{"pos": Vector2(300, 680), "r": 39.0},
			{"pos": Vector2(430, 670), "r": 49.5},
			{"pos": Vector2(480, 859), "r": 60.0},
			{"pos": Vector2(624, 839), "r": 75.0},
			{"pos": Vector2(200, 1142), "r": 97.5},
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
		"hero": {"pos": Vector2(360, 270), "r": 36.0},
		"greens": [
			{"pos": Vector2(90, 688), "r": 31.5},
			{"pos": Vector2(630, 680), "r": 39.0},
			{"pos": Vector2(360, 510), "r": 49.5},
			{"pos": Vector2(82, 1178), "r": 61.5},
			{"pos": Vector2(624, 1164), "r": 75.0},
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
		"hero": {"pos": Vector2(560, 270), "r": 36.0},
		"greens": [
			{"pos": Vector2(560, 470), "r": 31.5},
			{"pos": Vector2(400, 720), "r": 39.0},
			{"pos": Vector2(150, 820), "r": 48.0},
			{"pos": Vector2(519, 1002), "r": 61.5},
			{"pos": Vector2(425, 1164), "r": 75.0},
			{"pos": Vector2(606, 1146), "r": 93.0},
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
		"hero": {"pos": Vector2(360, 270), "r": 36.0},
		"greens": [
			{"pos": Vector2(360, 700), "r": 31.5},
			{"pos": Vector2(590, 560), "r": 39.0},
			{"pos": Vector2(590, 900), "r": 48.0},
			{"pos": Vector2(130, 600), "r": 61.5},
			{"pos": Vector2(130, 900), "r": 76.5},
			{"pos": Vector2(130, 1144), "r": 94.5},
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
		"hero": {"pos": Vector2(360, 470), "r": 36.0},
		"greens": [
			{"pos": Vector2(260, 560), "r": 31.5},
			{"pos": Vector2(470, 680), "r": 39.0},
			{"pos": Vector2(150, 820), "r": 48.0},
			{"pos": Vector2(580, 900), "r": 58.5},
			{"pos": Vector2(360, 1040), "r": 75.0},
			{"pos": Vector2(150, 1146), "r": 93.0},
		],
		"spikes": [
			{"pos": Vector2(150, 360), "r": 28.2},
			{"pos": Vector2(360, 360), "r": 28.2},
			{"pos": Vector2(570, 360), "r": 28.2},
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
		"hero": {"pos": Vector2(150, 280), "r": 36.0},
		"greens": [
			{"pos": Vector2(150, 460), "r": 33.0},
			{"pos": Vector2(360, 560), "r": 40.5},
			{"pos": Vector2(150, 640), "r": 51.0},
			{"pos": Vector2(360, 900), "r": 64.5},
			{"pos": Vector2(150, 1100), "r": 81.0},
			{"pos": Vector2(360, 1138), "r": 100.5},
		],
		"lasers": [
			{"a": Vector2(688, 720), "b": Vector2(32, 720), "on": 0.0, "off": 0.0, "phase": 0.0},
		],
		"boulders": [
			{"pos": Vector2(560, 520), "r": 50.0},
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
		"hero": {"pos": Vector2(360, 270), "r": 36.0},
		"greens": [
			{"pos": Vector2(140, 440), "r": 33.0},
			{"pos": Vector2(580, 567), "r": 40.5},
			{"pos": Vector2(140, 693), "r": 49.5},
			{"pos": Vector2(580, 820), "r": 63.0},
			{"pos": Vector2(138, 892), "r": 81.0},
			{"pos": Vector2(360, 600), "r": 100.5},
			{"pos": Vector2(149, 1113), "r": 126.0},
		],
	},
	# 116 gap
	{
		"hint": "Erst durch die Enge!",
		"dough_color": Color(1, 1, 1),
		"dough": FULL,
		"stones": [
			[Vector2(20, 620), Vector2(480, 620), Vector2(480, 660), Vector2(20, 660)],
			[Vector2(560, 620), Vector2(700, 620), Vector2(700, 660), Vector2(560, 660)],
		],
		"hero": {"pos": Vector2(520, 270), "r": 36.0},
		"greens": [
			{"pos": Vector2(140, 420), "r": 33.0},
			{"pos": Vector2(140, 574), "r": 42.0},
			{"pos": Vector2(150, 820), "r": 51.0},
			{"pos": Vector2(570, 953), "r": 66.0},
			{"pos": Vector2(360, 1087), "r": 79.5},
			{"pos": Vector2(150, 1138), "r": 100.5},
		],
	},
	# 117 blink
	{
		"hint": "Warte auf die Lücke!",
		"dough_color": Color(1, 1, 1),
		"dough": FULL,
		"stones": [
		],
		"hero": {"pos": Vector2(360, 270), "r": 36.0},
		"greens": [
			{"pos": Vector2(150, 430), "r": 33.0},
			{"pos": Vector2(570, 595), "r": 40.5},
			{"pos": Vector2(150, 795), "r": 51.0},
			{"pos": Vector2(570, 995), "r": 63.0},
			{"pos": Vector2(150, 1158), "r": 81.0},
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
		"hero": {"pos": Vector2(200, 270), "r": 36.0},
		"greens": [
			{"pos": Vector2(150, 480), "r": 33.0},
			{"pos": Vector2(360, 640), "r": 39.0},
			{"pos": Vector2(580, 760), "r": 51.0},
			{"pos": Vector2(150, 860), "r": 61.5},
			{"pos": Vector2(420, 980), "r": 79.5},
			{"pos": Vector2(590, 1120), "r": 97.5},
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
		"hero": {"pos": Vector2(150, 270), "r": 36.0},
		"greens": [
			{"pos": Vector2(150, 460), "r": 33.0},
			{"pos": Vector2(360, 736), "r": 42.0},
			{"pos": Vector2(150, 1006), "r": 51.0},
			{"pos": Vector2(560, 1136), "r": 64.5},
			{"pos": Vector2(150, 1160), "r": 79.5},
		],
		"lasers": [
			{"a": Vector2(688, 856), "b": Vector2(32, 856), "on": 0.0, "off": 0.0, "phase": 0.0},
			{"a": Vector2(32, 560), "b": Vector2(688, 560), "on": 1.6, "off": 1.6, "phase": 0.3770458666067694},
		],
		"boulders": [
			{"pos": Vector2(585, 656), "r": 52.5},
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
		"hero": {"pos": Vector2(360, 270), "r": 36.0},
		"greens": [
			{"pos": Vector2(90, 608), "r": 31.5},
			{"pos": Vector2(620, 858), "r": 40.5},
			{"pos": Vector2(610, 588), "r": 51.0},
			{"pos": Vector2(85, 838), "r": 61.5},
			{"pos": Vector2(110, 1161), "r": 78.0},
			{"pos": Vector2(602, 1142), "r": 97.5},
		],
		"fans": [
			{"pos": Vector2(360, 1240), "angle": 0.0, "length": 620.0, "strength": 1900.0},
		],
		"spikes": [
			{"pos": Vector2(360, 360), "r": 24.0},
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
			[Vector2(447, 920), Vector2(700, 920), Vector2(700, 960), Vector2(447, 960)],
		],
		"hero": {"pos": Vector2(60, 484), "r": 36.0},
		"greens": [
			{"pos": Vector2(170, 488), "r": 31.5},
			{"pos": Vector2(300, 680), "r": 39.0},
			{"pos": Vector2(430, 670), "r": 49.5},
			{"pos": Vector2(477, 858), "r": 61.5},
			{"pos": Vector2(622, 837), "r": 76.5},
			{"pos": Vector2(200, 1142), "r": 97.5},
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
		"hero": {"pos": Vector2(360, 270), "r": 36.0},
		"greens": [
			{"pos": Vector2(90, 686), "r": 33.0},
			{"pos": Vector2(630, 677), "r": 42.0},
			{"pos": Vector2(360, 506), "r": 52.5},
			{"pos": Vector2(86, 1174), "r": 64.5},
			{"pos": Vector2(618, 1158), "r": 81.0},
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
		"hero": {"pos": Vector2(560, 270), "r": 36.0},
		"greens": [
			{"pos": Vector2(560, 470), "r": 33.0},
			{"pos": Vector2(400, 720), "r": 40.5},
			{"pos": Vector2(150, 820), "r": 49.5},
			{"pos": Vector2(490, 1003), "r": 63.0},
			{"pos": Vector2(410, 1161), "r": 78.0},
			{"pos": Vector2(600, 1140), "r": 99.0},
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
		"hero": {"pos": Vector2(360, 270), "r": 36.0},
		"greens": [
			{"pos": Vector2(360, 700), "r": 31.5},
			{"pos": Vector2(590, 560), "r": 39.0},
			{"pos": Vector2(590, 900), "r": 51.0},
			{"pos": Vector2(130, 600), "r": 64.5},
			{"pos": Vector2(130, 900), "r": 79.5},
			{"pos": Vector2(130, 1140), "r": 99.0},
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
		"hero": {"pos": Vector2(360, 470), "r": 36.0},
		"greens": [
			{"pos": Vector2(260, 560), "r": 33.0},
			{"pos": Vector2(470, 680), "r": 40.5},
			{"pos": Vector2(150, 820), "r": 51.0},
			{"pos": Vector2(580, 900), "r": 63.0},
			{"pos": Vector2(360, 1040), "r": 79.5},
			{"pos": Vector2(150, 1137), "r": 102.0},
		],
		"spikes": [
			{"pos": Vector2(150, 360), "r": 29.4},
			{"pos": Vector2(360, 360), "r": 29.4},
			{"pos": Vector2(570, 360), "r": 29.4},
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
		"hero": {"pos": Vector2(150, 280), "r": 36.0},
		"greens": [
			{"pos": Vector2(150, 460), "r": 31.5},
			{"pos": Vector2(360, 560), "r": 42.0},
			{"pos": Vector2(150, 640), "r": 52.5},
			{"pos": Vector2(360, 900), "r": 66.0},
			{"pos": Vector2(150, 1100), "r": 85.5},
			{"pos": Vector2(360, 1136), "r": 103.5},
		],
		"lasers": [
			{"a": Vector2(688, 720), "b": Vector2(32, 720), "on": 0.0, "off": 0.0, "phase": 0.0},
		],
		"boulders": [
			{"pos": Vector2(560, 520), "r": 50.0},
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
		"hero": {"pos": Vector2(360, 270), "r": 36.0},
		"greens": [
			{"pos": Vector2(140, 440), "r": 33.0},
			{"pos": Vector2(580, 567), "r": 42.0},
			{"pos": Vector2(140, 693), "r": 54.0},
			{"pos": Vector2(580, 820), "r": 66.0},
			{"pos": Vector2(135, 877), "r": 82.5},
			{"pos": Vector2(360, 600), "r": 105.0},
			{"pos": Vector2(160, 1106), "r": 133.5},
		],
	},
	# 128 gap
	{
		"hint": "Erst durch die Enge!",
		"dough_color": Color(1, 1, 1),
		"dough": FULL,
		"stones": [
			[Vector2(20, 635), Vector2(160, 635), Vector2(160, 675), Vector2(20, 675)],
			[Vector2(240, 635), Vector2(700, 635), Vector2(700, 675), Vector2(240, 675)],
		],
		"hero": {"pos": Vector2(200, 270), "r": 36.0},
		"greens": [
			{"pos": Vector2(580, 420), "r": 33.0},
			{"pos": Vector2(580, 590), "r": 40.5},
			{"pos": Vector2(150, 835), "r": 49.5},
			{"pos": Vector2(570, 963), "r": 64.5},
			{"pos": Vector2(360, 1092), "r": 81.0},
			{"pos": Vector2(150, 1138), "r": 100.5},
		],
	},
	# 129 blink
	{
		"hint": "Warte auf die Lücke!",
		"dough_color": Color(1, 1, 1),
		"dough": FULL,
		"stones": [
		],
		"hero": {"pos": Vector2(360, 270), "r": 36.0},
		"greens": [
			{"pos": Vector2(150, 430), "r": 33.0},
			{"pos": Vector2(570, 595), "r": 40.5},
			{"pos": Vector2(150, 795), "r": 52.5},
			{"pos": Vector2(570, 998), "r": 66.0},
			{"pos": Vector2(150, 1155), "r": 84.0},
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
		"hero": {"pos": Vector2(200, 270), "r": 36.0},
		"greens": [
			{"pos": Vector2(150, 480), "r": 33.0},
			{"pos": Vector2(360, 640), "r": 42.0},
			{"pos": Vector2(580, 760), "r": 52.5},
			{"pos": Vector2(150, 860), "r": 66.0},
			{"pos": Vector2(420, 980), "r": 82.5},
			{"pos": Vector2(590, 1120), "r": 105.0},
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
		"hero": {"pos": Vector2(150, 270), "r": 36.0},
		"greens": [
			{"pos": Vector2(150, 460), "r": 33.0},
			{"pos": Vector2(360, 758), "r": 42.0},
			{"pos": Vector2(150, 997), "r": 54.0},
			{"pos": Vector2(560, 1158), "r": 67.5},
			{"pos": Vector2(150, 1152), "r": 87.0},
		],
		"lasers": [
			{"a": Vector2(688, 878), "b": Vector2(32, 878), "on": 0.0, "off": 0.0, "phase": 0.0},
			{"a": Vector2(32, 560), "b": Vector2(688, 560), "on": 1.6, "off": 1.6, "phase": 2.600248051696754},
		],
		"boulders": [
			{"pos": Vector2(585, 678), "r": 52.5},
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
		"hero": {"pos": Vector2(360, 270), "r": 36.0},
		"greens": [
			{"pos": Vector2(90, 606), "r": 33.0},
			{"pos": Vector2(620, 857), "r": 42.0},
			{"pos": Vector2(610, 586), "r": 52.5},
			{"pos": Vector2(86, 834), "r": 64.5},
			{"pos": Vector2(110, 1156), "r": 82.5},
			{"pos": Vector2(597, 1137), "r": 102.0},
		],
		"fans": [
			{"pos": Vector2(360, 1240), "angle": 0.0, "length": 620.0, "strength": 1900.0},
		],
		"spikes": [
			{"pos": Vector2(360, 360), "r": 24.0},
		],
	},
]
