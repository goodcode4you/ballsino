extends RefCounted
## Levels 401-500: neue Elemente (Eis, Magnet, Wolke, Schalter mit Tuer).
## Erzeugt mit tools/levelgen6.gd und vom Loesbarkeits-Roboter geprueft:
## Jedes Level hier hat er mindestens einmal geschafft. Nicht von Hand aendern.

const ALL := [
	# 401 (Kandidat 45: cloud, magnet, magnet, Roboter Versuch 1)
	{
	"dough": [Rect2(20, 300, 680, 78), Rect2(20, 620, 680, 620), Rect2(20, 378, 131, 242), Rect2(572, 378, 128, 242)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(290, 570),
	"r": 25.0
	}, {
	"pos": Vector2(438, 844),
	"r": 31.0
	}, {
	"pos": Vector2(410, 1004),
	"r": 36.0
	}, {
	"pos": Vector2(439, 1125),
	"r": 40.0
	}],
	"hero": {
	"pos": Vector2(212, 270),
	"r": 36.0
	},
	"hint": "Der Magnet zieht!",
	"magnets": [{
	"pos": Vector2(548, 804),
	"r": 208.0,
	"strength": 582.0
	}, {
	"pos": Vector2(549, 1085),
	"r": 229.0,
	"strength": 713.0
	}],
	"spikes": [{
	"pos": Vector2(196, 767),
	"r": 16.0
	}, {
	"pos": Vector2(158, 1068),
	"r": 16.0
	}],
	"stones": [],
	"clouds": [Rect2(151, 378, 421, 242)]
	},
	# 402 (Kandidat 67: ice, door, cloud, Roboter Versuch 2)
	{
	"dough": [Rect2(20, 300, 680, 706), Rect2(20, 1006, 183, 234), Rect2(548, 1006, 152, 234)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(95, 383),
	"r": 27.0
	}, {
	"pos": Vector2(362, 560),
	"r": 31.0
	}, {
	"pos": Vector2(127, 848),
	"r": 30.0
	}, {
	"pos": Vector2(311, 1190),
	"r": 39.0
	}],
	"hero": {
	"pos": Vector2(523, 270),
	"r": 36.0
	},
	"hint": "Schalter öffnet die Tür!",
	"ice": [[Vector2(25, 412), Vector2(287, 522), Vector2(297, 498), Vector2(35, 388)]],
	"spikes": [],
	"stones": [[Vector2(20, 896), Vector2(258, 896), Vector2(258, 920), Vector2(20, 920)], [Vector2(20, 765), Vector2(234, 765), Vector2(234, 789), Vector2(20, 789)], [Vector2(458, 821), Vector2(526, 821), Vector2(526, 837), Vector2(458, 837)]],
	"switches": [{
	"door": Rect2(234, 765, 24, 131),
	"pos": Vector2(492, 803)
	}],
	"clouds": [Rect2(203, 1006, 345, 234)]
	},
	# 403 (Kandidat 80: magnet, cloud, Roboter Versuch 2)
	{
	"bees": [{
	"pos": Vector2(520, 481),
	"speed": 79.0
	}],
	"dough": [Rect2(20, 300, 680, 749), Rect2(20, 1049, 369, 191), Rect2(649, 1049, 51, 191)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(96, 459),
	"r": 30.0
	}, {
	"pos": Vector2(138, 613),
	"r": 32.0
	}, {
	"pos": Vector2(446, 864),
	"r": 30.0
	}, {
	"pos": Vector2(562, 1190),
	"r": 42.0
	}],
	"hero": {
	"pos": Vector2(584, 270),
	"r": 36.0
	},
	"hint": "Vorsicht, Magnet!",
	"magnets": [{
	"pos": Vector2(556, 824),
	"r": 230.0,
	"strength": 743.0
	}],
	"spikes": [{
	"pos": Vector2(203, 794),
	"r": 16.0
	}],
	"stones": [],
	"clouds": [Rect2(389, 1049, 260, 191)]
	},
	# 404 (Kandidat 245: ice, door, Roboter Versuch 2)
	{
	"dough": [Rect2(20, 300, 680, 940)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(90, 398),
	"r": 27.0
	}, {
	"pos": Vector2(498, 446),
	"r": 31.0
	}, {
	"pos": Vector2(339, 617),
	"r": 33.0
	}, {
	"pos": Vector2(111, 848),
	"r": 34.0
	}, {
	"pos": Vector2(134, 1121),
	"r": 38.0
	}],
	"hero": {
	"pos": Vector2(282, 270),
	"r": 36.0
	},
	"hint": "Drück den Schalter!",
	"ice": [[Vector2(23, 411), Vector2(262, 578), Vector2(277, 556), Vector2(37, 389)]],
	"spikes": [{
	"pos": Vector2(448, 962),
	"r": 16.0
	}],
	"stones": [[Vector2(20, 896), Vector2(226, 896), Vector2(226, 920), Vector2(20, 920)], [Vector2(20, 758), Vector2(202, 758), Vector2(202, 782), Vector2(20, 782)], [Vector2(20, 1171), Vector2(248, 1171), Vector2(248, 1197), Vector2(20, 1197)], [Vector2(592, 1145), Vector2(660, 1145), Vector2(660, 1161), Vector2(592, 1161)]],
	"switches": [{
	"door": Rect2(202, 758, 24, 138),
	"pos": Vector2(626, 1127)
	}]
	},
	# 405 (Kandidat 273: door, Roboter Versuch 2)
	{
	"dough": [Rect2(20, 300, 680, 940)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(287, 436),
	"r": 24.0
	}, {
	"pos": Vector2(131, 848),
	"r": 28.0
	}, {
	"pos": Vector2(605, 898),
	"r": 31.0
	}, {
	"pos": Vector2(567, 1044),
	"r": 39.0
	}, {
	"pos": Vector2(349, 1043),
	"r": 36.0
	}],
	"hero": {
	"pos": Vector2(575, 270),
	"r": 36.0
	},
	"hint": "Schalter öffnet die Tür!",
	"spikes": [{
	"pos": Vector2(190, 1116),
	"r": 16.0
	}],
	"stones": [[Vector2(181, 486), Vector2(394, 486), Vector2(394, 512), Vector2(181, 512)], [Vector2(20, 896), Vector2(266, 896), Vector2(266, 920), Vector2(20, 920)], [Vector2(20, 752), Vector2(242, 752), Vector2(242, 776), Vector2(20, 776)], [Vector2(434, 1094), Vector2(700, 1094), Vector2(700, 1120), Vector2(434, 1120)], [Vector2(402, 814), Vector2(470, 814), Vector2(470, 830), Vector2(402, 830)]],
	"switches": [{
	"door": Rect2(242, 752, 24, 144),
	"pos": Vector2(436, 796)
	}]
	},
	# 406 (Kandidat 48: cloud, door, Roboter Versuch 1)
	{
	"bees": [{
	"pos": Vector2(210, 508),
	"speed": 81.0
	}],
	"dough": [Rect2(20, 300, 680, 410), Rect2(20, 920, 680, 320), Rect2(20, 710, 43, 210), Rect2(385, 710, 315, 210)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(625, 432),
	"r": 30.0
	}, {
	"pos": Vector2(385, 479),
	"r": 30.0
	}, {
	"pos": Vector2(300, 870),
	"r": 34.0
	}, {
	"pos": Vector2(130, 1192),
	"r": 41.0
	}],
	"hero": {
	"pos": Vector2(536, 270),
	"r": 36.0
	},
	"hint": "Erst der Schalter!",
	"spikes": [{
	"pos": Vector2(194, 902),
	"r": 16.0
	}],
	"stones": [[Vector2(20, 1078), Vector2(240, 1078), Vector2(240, 1102), Vector2(20, 1102)], [Vector2(456, 1062), Vector2(524, 1062), Vector2(524, 1078), Vector2(456, 1078)]],
	"switches": [{
	"door": Rect2(240, 1078, 24, 162),
	"pos": Vector2(490, 1044)
	}],
	"clouds": [Rect2(63, 710, 322, 210)]
	},
	# 407 (Kandidat 49: magnet, magnet, Roboter Versuch 1)
	{
	"dough": [Rect2(20, 300, 680, 940)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(635, 581),
	"r": 27.0
	}, {
	"pos": Vector2(514, 764),
	"r": 31.0
	}, {
	"pos": Vector2(273, 1156),
	"r": 30.0
	}, {
	"pos": Vector2(541, 1151),
	"r": 35.0
	}, {
	"pos": Vector2(539, 974),
	"r": 39.0
	}, {
	"pos": Vector2(411, 1143),
	"r": 42.0
	}],
	"hero": {
	"pos": Vector2(599, 270),
	"r": 36.0
	},
	"hint": "Der Magnet zieht!",
	"magnets": [{
	"pos": Vector2(624, 724),
	"r": 248.0,
	"strength": 594.0
	}, {
	"pos": Vector2(163, 1116),
	"r": 255.0,
	"strength": 636.0
	}],
	"spikes": [{
	"pos": Vector2(307, 536),
	"r": 16.0
	}, {
	"pos": Vector2(498, 565),
	"r": 16.0
	}, {
	"pos": Vector2(176, 728),
	"r": 16.0
	}],
	"stones": []
	},
	# 408 (Kandidat 99: ice, ice, cloud, Roboter Versuch 3)
	{
	"dough": [Rect2(20, 300, 680, 768), Rect2(20, 1068, 260, 172), Rect2(678, 1068, 22, 172)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(85, 386),
	"r": 28.0
	}, {
	"pos": Vector2(320, 569),
	"r": 28.0
	}, {
	"pos": Vector2(594, 789),
	"r": 34.0
	}, {
	"pos": Vector2(101, 803),
	"r": 39.0
	}, {
	"pos": Vector2(513, 1190),
	"r": 41.0
	}],
	"hero": {
	"pos": Vector2(474, 270),
	"r": 36.0
	},
	"hint": "Ab in die Wolke!",
	"ice": [[Vector2(24, 411), Vector2(244, 531), Vector2(257, 508), Vector2(36, 389)], [Vector2(346, 835), Vector2(700, 835), Vector2(700, 857), Vector2(346, 857)]],
	"spikes": [],
	"stones": [],
	"clouds": [Rect2(280, 1068, 398, 172)]
	},
	# 409 (Kandidat 120: magnet, Roboter Versuch 1)
	{
	"dough": [Rect2(20, 300, 680, 940)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(355, 413),
	"r": 27.0
	}, {
	"pos": Vector2(303, 479),
	"r": 29.0
	}, {
	"pos": Vector2(208, 540),
	"r": 33.0
	}, {
	"pos": Vector2(508, 840),
	"r": 42.0
	}, {
	"pos": Vector2(159, 1131),
	"r": 39.0
	}],
	"hero": {
	"pos": Vector2(152, 270),
	"r": 36.0
	},
	"hint": "Der Magnet zieht!",
	"magnets": [{
	"pos": Vector2(98, 500),
	"r": 229.0,
	"strength": 712.0
	}],
	"spikes": [{
	"pos": Vector2(574, 514),
	"r": 16.0
	}, {
	"pos": Vector2(413, 698),
	"r": 16.0
	}, {
	"pos": Vector2(577, 1039),
	"r": 16.0
	}, {
	"pos": Vector2(312, 1077),
	"r": 16.0
	}, {
	"pos": Vector2(220, 698),
	"r": 16.0
	}],
	"stones": []
	},
	# 410 (Kandidat 243: cloud, Roboter Versuch 1)
	{
	"dough": [Rect2(20, 300, 680, 434), Rect2(20, 920, 680, 320), Rect2(20, 734, 228, 186), Rect2(660, 734, 40, 186)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(584, 428),
	"r": 29.0
	}, {
	"pos": Vector2(242, 564),
	"r": 31.0
	}, {
	"pos": Vector2(109, 730),
	"r": 35.0
	}, {
	"pos": Vector2(376, 870),
	"r": 39.0
	}],
	"hero": {
	"pos": Vector2(580, 270),
	"r": 36.0
	},
	"hint": "In der Wolke schwebst du!",
	"lasers": [{
	"a": Vector2(32, 1147),
	"b": Vector2(688, 1147),
	"off": 1.5,
	"on": 1.8,
	"phase": 0.76
	}],
	"spikes": [{
	"pos": Vector2(586, 902),
	"r": 16.0
	}, {
	"pos": Vector2(374, 1044),
	"r": 16.0
	}, {
	"pos": Vector2(587, 777),
	"r": 16.0
	}],
	"stones": [[Vector2(468, 478), Vector2(700, 478), Vector2(700, 504), Vector2(468, 504)]],
	"clouds": [Rect2(248, 734, 412, 186)]
	},
	# 411 (Kandidat 14: cloud, door, Roboter Versuch 2)
	{
	"dough": [Rect2(20, 300, 680, 80), Rect2(20, 620, 680, 620), Rect2(20, 380, 191, 240), Rect2(502, 380, 198, 240)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(306, 570),
	"r": 30.0
	}, {
	"pos": Vector2(162, 617),
	"r": 28.0
	}, {
	"pos": Vector2(294, 771),
	"r": 38.0
	}, {
	"pos": Vector2(598, 1192),
	"r": 34.0
	}],
	"hero": {
	"pos": Vector2(413, 270),
	"r": 36.0
	},
	"hint": "Drück den Schalter!",
	"spikes": [],
	"stones": [[Vector2(204, 821), Vector2(384, 821), Vector2(384, 847), Vector2(204, 847)], [Vector2(495, 1075), Vector2(700, 1075), Vector2(700, 1099), Vector2(495, 1099)], [Vector2(63, 1062), Vector2(131, 1062), Vector2(131, 1078), Vector2(63, 1078)]],
	"switches": [{
	"door": Rect2(471, 1075, 24, 165),
	"pos": Vector2(97, 1044)
	}],
	"clouds": [Rect2(211, 380, 291, 240)]
	},
	# 412 (Kandidat 178: magnet, magnet, Roboter Versuch 1)
	{
	"dough": [Rect2(20, 300, 680, 940)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(352, 402),
	"r": 27.0
	}, {
	"pos": Vector2(120, 432),
	"r": 30.0
	}, {
	"pos": Vector2(463, 512),
	"r": 33.0
	}, {
	"pos": Vector2(220, 779),
	"r": 34.0
	}, {
	"pos": Vector2(161, 1029),
	"r": 45.0
	}, {
	"pos": Vector2(542, 1010),
	"r": 52.0
	}],
	"hero": {
	"pos": Vector2(242, 270),
	"r": 36.0
	},
	"hint": "Vorsicht, Magnet!",
	"lasers": [{
	"a": Vector2(32, 1152),
	"b": Vector2(688, 1152),
	"off": 1.4,
	"on": 1.4,
	"phase": 1.23
	}],
	"magnets": [{
	"pos": Vector2(573, 472),
	"r": 234.0,
	"strength": 650.0
	}, {
	"pos": Vector2(110, 739),
	"r": 203.0,
	"strength": 626.0
	}],
	"spikes": [{
	"pos": Vector2(207, 528),
	"r": 16.0
	}, {
	"pos": Vector2(579, 707),
	"r": 16.0
	}],
	"stones": []
	},
	# 413 (Kandidat 187: cloud, Roboter Versuch 2)
	{
	"dough": [Rect2(20, 300, 680, 97), Rect2(20, 620, 680, 620), Rect2(20, 397, 205, 223), Rect2(682, 397, 18, 223)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(534, 570),
	"r": 27.0
	}, {
	"pos": Vector2(602, 652),
	"r": 28.0
	}, {
	"pos": Vector2(344, 727),
	"r": 34.0
	}, {
	"pos": Vector2(165, 923),
	"r": 37.0
	}],
	"hero": {
	"pos": Vector2(574, 270),
	"r": 36.0
	},
	"hint": "In der Wolke schwebst du!",
	"lasers": [{
	"a": Vector2(32, 1161),
	"b": Vector2(688, 1161),
	"off": 1.4,
	"on": 1.2,
	"phase": 0.49
	}, {
	"a": Vector2(32, 1021),
	"b": Vector2(688, 1021),
	"off": 1.4,
	"on": 1.6,
	"phase": 0.06
	}],
	"spikes": [],
	"stones": [[Vector2(207, 777), Vector2(481, 777), Vector2(481, 803), Vector2(207, 803)]],
	"clouds": [Rect2(225, 397, 457, 223)]
	},
	# 414 (Kandidat 7: cloud, magnet, Roboter Versuch 3)
	{
	"dough": [Rect2(20, 300, 680, 71), Rect2(20, 620, 680, 620), Rect2(20, 371, 269, 249), Rect2(610, 371, 90, 249)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(402, 570),
	"r": 26.0
	}, {
	"pos": Vector2(150, 698),
	"r": 33.0
	}, {
	"pos": Vector2(500, 743),
	"r": 33.0
	}, {
	"pos": Vector2(245, 1111),
	"r": 39.0
	}],
	"hero": {
	"pos": Vector2(159, 270),
	"r": 36.0
	},
	"hint": "Der Magnet zieht!",
	"magnets": [{
	"pos": Vector2(135, 1071),
	"r": 258.0,
	"strength": 647.0
	}],
	"spikes": [],
	"stones": [[Vector2(20, 748), Vector2(281, 748), Vector2(281, 774), Vector2(20, 774)], [Vector2(365, 793), Vector2(634, 793), Vector2(634, 819), Vector2(365, 819)]],
	"clouds": [Rect2(289, 371, 321, 249)]
	},
	# 415 (Kandidat 210: cloud, Roboter Versuch 2)
	{
	"dough": [Rect2(20, 300, 680, 440), Rect2(20, 920, 680, 320), Rect2(20, 740, 253, 180), Rect2(695, 740, 5, 180)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(142, 501),
	"r": 28.0
	}, {
	"pos": Vector2(532, 870),
	"r": 33.0
	}, {
	"pos": Vector2(129, 785),
	"r": 36.0
	}, {
	"pos": Vector2(439, 977),
	"r": 36.0
	}, {
	"pos": Vector2(257, 1080),
	"r": 46.0
	}, {
	"pos": Vector2(527, 1106),
	"r": 44.0
	}],
	"hero": {
	"pos": Vector2(512, 270),
	"r": 36.0
	},
	"hint": "Ab in die Wolke!",
	"spikes": [{
	"pos": Vector2(327, 824),
	"r": 16.0
	}],
	"stones": [[Vector2(20, 551), Vector2(264, 551), Vector2(264, 577), Vector2(20, 577)]],
	"clouds": [Rect2(273, 740, 422, 180)]
	},
	# 416 (Kandidat 9: magnet, magnet, Roboter Versuch 3)
	{
	"dough": [Rect2(20, 300, 680, 940)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(123, 442),
	"r": 27.0
	}, {
	"pos": Vector2(473, 518),
	"r": 33.0
	}, {
	"pos": Vector2(268, 756),
	"r": 32.0
	}, {
	"pos": Vector2(437, 1028),
	"r": 37.0
	}, {
	"pos": Vector2(592, 1019),
	"r": 42.0
	}],
	"hero": {
	"pos": Vector2(163, 270),
	"r": 36.0
	},
	"hint": "Vorsicht, Magnet!",
	"magnets": [{
	"pos": Vector2(583, 478),
	"r": 201.0,
	"strength": 733.0
	}, {
	"pos": Vector2(158, 716),
	"r": 253.0,
	"strength": 568.0
	}],
	"spikes": [{
	"pos": Vector2(224, 504),
	"r": 16.0
	}],
	"stones": [[Vector2(492, 1069), Vector2(691, 1069), Vector2(691, 1095), Vector2(492, 1095)], [Vector2(312, 1078), Vector2(561, 1078), Vector2(561, 1104), Vector2(312, 1104)]]
	},
	# 417 (Kandidat 18: magnet, magnet, Roboter Versuch 4)
	{
	"dough": [Rect2(20, 300, 680, 940)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(269, 546),
	"r": 28.0
	}, {
	"pos": Vector2(248, 789),
	"r": 29.0
	}, {
	"pos": Vector2(279, 1052),
	"r": 35.0
	}, {
	"pos": Vector2(564, 1010),
	"r": 36.0
	}],
	"hero": {
	"pos": Vector2(578, 270),
	"r": 36.0
	},
	"hint": "Vorsicht, Magnet!",
	"magnets": [{
	"pos": Vector2(159, 506),
	"r": 244.0,
	"strength": 742.0
	}, {
	"pos": Vector2(138, 749),
	"r": 217.0,
	"strength": 713.0
	}],
	"stones": [[Vector2(428, 1060), Vector2(700, 1060), Vector2(700, 1086), Vector2(428, 1086)], [Vector2(158, 1102), Vector2(400, 1102), Vector2(400, 1128), Vector2(158, 1128)]]
	},
	# 418 (Kandidat 37: ice, Roboter Versuch 3)
	{
	"bees": [{
	"pos": Vector2(201, 423),
	"speed": 82.0
	}],
	"dough": [Rect2(20, 300, 680, 940)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(632, 477),
	"r": 30.0
	}, {
	"pos": Vector2(572, 725),
	"r": 32.0
	}, {
	"pos": Vector2(592, 563),
	"r": 31.0
	}, {
	"pos": Vector2(84, 667),
	"r": 37.0
	}, {
	"pos": Vector2(314, 854),
	"r": 45.0
	}, {
	"pos": Vector2(137, 1159),
	"r": 51.0
	}],
	"hero": {
	"pos": Vector2(318, 270),
	"r": 36.0
	},
	"hint": "Eis ist glatt!",
	"ice": [[Vector2(23, 691), Vector2(238, 815), Vector2(251, 793), Vector2(37, 669)]],
	"lasers": [{
	"a": Vector2(32, 1072),
	"b": Vector2(688, 1072),
	"off": 1.3,
	"on": 1.3,
	"phase": 0.15
	}],
	"stones": []
	},
	# 419 (Kandidat 51: , Roboter Versuch 2)
	{
	"dough": [Rect2(20, 300, 680, 940)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(86, 494),
	"r": 27.0
	}, {
	"pos": Vector2(562, 435),
	"r": 32.0
	}, {
	"pos": Vector2(626, 587),
	"r": 30.0
	}, {
	"pos": Vector2(316, 674),
	"r": 38.0
	}, {
	"pos": Vector2(148, 828),
	"r": 44.0
	}, {
	"pos": Vector2(620, 1050),
	"r": 42.0
	}],
	"hero": {
	"pos": Vector2(584, 270),
	"r": 36.0
	},
	"hint": "Los geht's!",
	"spikes": [{
	"pos": Vector2(298, 392),
	"r": 16.0
	}, {
	"pos": Vector2(514, 680),
	"r": 16.0
	}, {
	"pos": Vector2(471, 961),
	"r": 16.0
	}, {
	"pos": Vector2(331, 1050),
	"r": 16.0
	}],
	"stones": [[Vector2(20, 878), Vector2(275, 878), Vector2(275, 904), Vector2(20, 904)]]
	},
	# 420 (Kandidat 75: magnet, cloud, Roboter Versuch 2)
	{
	"dough": [Rect2(20, 300, 680, 757), Rect2(20, 1057, 176, 183), Rect2(586, 1057, 114, 183)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(126, 452),
	"r": 25.0
	}, {
	"pos": Vector2(408, 820),
	"r": 29.0
	}, {
	"pos": Vector2(484, 822),
	"r": 30.0
	}, {
	"pos": Vector2(507, 929),
	"r": 32.0
	}, {
	"pos": Vector2(273, 907),
	"r": 35.0
	}, {
	"pos": Vector2(407, 1190),
	"r": 38.0
	}],
	"hero": {
	"pos": Vector2(466, 270),
	"r": 36.0
	},
	"hint": "Der Magnet zieht!",
	"magnets": [{
	"pos": Vector2(594, 782),
	"r": 243.0,
	"strength": 713.0
	}],
	"spikes": [{
	"pos": Vector2(163, 751),
	"r": 16.0
	}],
	"stones": [[Vector2(20, 502), Vector2(233, 502), Vector2(233, 528), Vector2(20, 528)]],
	"clouds": [Rect2(196, 1057, 390, 183)]
	},
	# 421 (Kandidat 268: ice, door, Roboter Versuch 2)
	{
	"dough": [Rect2(20, 300, 680, 940)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(105, 389),
	"r": 28.0
	}, {
	"pos": Vector2(399, 582),
	"r": 34.0
	}, {
	"pos": Vector2(267, 676),
	"r": 34.0
	}, {
	"pos": Vector2(228, 945),
	"r": 37.0
	}, {
	"pos": Vector2(587, 848),
	"r": 45.0
	}],
	"hero": {
	"pos": Vector2(157, 270),
	"r": 36.0
	},
	"hint": "Schalter öffnet die Tür!",
	"ice": [[Vector2(25, 412), Vector2(324, 544), Vector2(335, 521), Vector2(35, 388)]],
	"lasers": [{
	"a": Vector2(32, 1118),
	"b": Vector2(688, 1118),
	"off": 1.4,
	"on": 1.6,
	"phase": 1.64
	}],
	"spikes": [{
	"pos": Vector2(105, 740),
	"r": 16.0
	}],
	"stones": [[Vector2(474, 896), Vector2(724, 896), Vector2(724, 920), Vector2(474, 920)], [Vector2(474, 750), Vector2(700, 750), Vector2(700, 774), Vector2(474, 774)], [Vector2(236, 836), Vector2(304, 836), Vector2(304, 852), Vector2(236, 852)]],
	"switches": [{
	"door": Rect2(450, 750, 24, 146),
	"pos": Vector2(270, 818)
	}]
	},
	# 422 (Kandidat 131: magnet, door, Roboter Versuch 2)
	{
	"bees": [{
	"pos": Vector2(209, 980),
	"speed": 85.0
	}],
	"dough": [Rect2(20, 300, 680, 940)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(456, 563),
	"r": 27.0
	}, {
	"pos": Vector2(211, 678),
	"r": 31.0
	}, {
	"pos": Vector2(590, 848),
	"r": 38.0
	}, {
	"pos": Vector2(372, 1137),
	"r": 36.0
	}],
	"hero": {
	"pos": Vector2(520, 270),
	"r": 36.0
	},
	"hint": "Drück den Schalter!",
	"magnets": [{
	"pos": Vector2(566, 523),
	"r": 219.0,
	"strength": 650.0
	}],
	"spikes": [{
	"pos": Vector2(311, 810),
	"r": 16.0
	}, {
	"pos": Vector2(131, 816),
	"r": 16.0
	}],
	"stones": [[Vector2(480, 896), Vector2(724, 896), Vector2(724, 920), Vector2(480, 920)], [Vector2(480, 748), Vector2(700, 748), Vector2(700, 772), Vector2(480, 772)], [Vector2(446, 1095), Vector2(514, 1095), Vector2(514, 1111), Vector2(446, 1111)]],
	"switches": [{
	"door": Rect2(456, 748, 24, 148),
	"pos": Vector2(480, 1077)
	}]
	},
	# 423 (Kandidat 155: cloud, magnet, Roboter Versuch 2)
	{
	"bees": [{
	"pos": Vector2(440, 1142),
	"speed": 78.0
	}],
	"dough": [Rect2(20, 300, 680, 90), Rect2(20, 620, 680, 620), Rect2(20, 390, 225, 230), Rect2(676, 390, 24, 230)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(476, 570),
	"r": 30.0
	}, {
	"pos": Vector2(267, 773),
	"r": 28.0
	}, {
	"pos": Vector2(584, 868),
	"r": 36.0
	}, {
	"pos": Vector2(199, 1097),
	"r": 34.0
	}, {
	"pos": Vector2(147, 1183),
	"r": 38.0
	}],
	"hero": {
	"pos": Vector2(233, 270),
	"r": 36.0
	},
	"hint": "Der Magnet zieht!",
	"magnets": [{
	"pos": Vector2(157, 733),
	"r": 239.0,
	"strength": 596.0
	}],
	"spikes": [{
	"pos": Vector2(314, 999),
	"r": 16.0
	}],
	"stones": [],
	"clouds": [Rect2(245, 390, 431, 230)]
	},
	# 424 (Kandidat 207: cloud, ice, Roboter Versuch 1)
	{
	"dough": [Rect2(20, 300, 680, 405), Rect2(20, 920, 680, 320), Rect2(20, 705, 14, 215), Rect2(454, 705, 246, 215)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(317, 870),
	"r": 23.0
	}, {
	"pos": Vector2(618, 850),
	"r": 27.0
	}, {
	"pos": Vector2(604, 1070),
	"r": 31.0
	}, {
	"pos": Vector2(240, 1038),
	"r": 36.0
	}],
	"hero": {
	"pos": Vector2(483, 270),
	"r": 36.0
	},
	"hint": "In der Wolke schwebst du!",
	"ice": [[Vector2(380, 1116), Vector2(700, 1116), Vector2(700, 1138), Vector2(380, 1138)]],
	"lasers": [{
	"a": Vector2(32, 516),
	"b": Vector2(688, 516),
	"off": 1.4,
	"on": 1.3,
	"phase": 0.16
	}, {
	"a": Vector2(32, 734),
	"b": Vector2(688, 734),
	"off": 1.4,
	"on": 1.4,
	"phase": 1.87
	}],
	"spikes": [{
	"pos": Vector2(135, 902),
	"r": 16.0
	}, {
	"pos": Vector2(335, 1186),
	"r": 16.0
	}, {
	"pos": Vector2(187, 382),
	"r": 16.0
	}],
	"stones": [],
	"clouds": [Rect2(34, 705, 420, 215)]
	},
	# 425 (Kandidat 248: cloud, Roboter Versuch 1)
	{
	"dough": [Rect2(20, 300, 680, 407), Rect2(20, 920, 680, 320), Rect2(20, 707, 192, 213), Rect2(608, 707, 92, 213)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(257, 436),
	"r": 27.0
	}, {
	"pos": Vector2(162, 599),
	"r": 28.0
	}, {
	"pos": Vector2(241, 653),
	"r": 30.0
	}, {
	"pos": Vector2(401, 870),
	"r": 33.0
	}],
	"hero": {
	"pos": Vector2(562, 270),
	"r": 36.0
	},
	"hint": "In der Wolke schwebst du!",
	"lasers": [{
	"a": Vector2(32, 1134),
	"b": Vector2(688, 1134),
	"off": 1.7,
	"on": 1.9,
	"phase": 0.49
	}, {
	"a": Vector2(32, 1092),
	"b": Vector2(688, 1092),
	"off": 1.6,
	"on": 1.6,
	"phase": 1.08
	}],
	"spikes": [{
	"pos": Vector2(432, 532),
	"r": 16.0
	}, {
	"pos": Vector2(588, 449),
	"r": 16.0
	}, {
	"pos": Vector2(517, 902),
	"r": 16.0
	}],
	"stones": [],
	"clouds": [Rect2(212, 707, 396, 213)]
	},
	# 426 (Kandidat 253: cloud, Roboter Versuch 2)
	{
	"dough": [Rect2(20, 300, 680, 105), Rect2(20, 620, 680, 620), Rect2(20, 405, 136, 215), Rect2(477, 405, 223, 215)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(320, 570),
	"r": 25.0
	}, {
	"pos": Vector2(517, 596),
	"r": 27.0
	}, {
	"pos": Vector2(318, 731),
	"r": 30.0
	}, {
	"pos": Vector2(119, 939),
	"r": 39.0
	}],
	"hero": {
	"pos": Vector2(360, 270),
	"r": 36.0
	},
	"hint": "In der Wolke schwebst du!",
	"lasers": [{
	"a": Vector2(32, 1042),
	"b": Vector2(688, 1042),
	"off": 1.8,
	"on": 1.7,
	"phase": 1.97
	}, {
	"a": Vector2(32, 1024),
	"b": Vector2(688, 1024),
	"off": 1.7,
	"on": 1.8,
	"phase": 1.35
	}],
	"spikes": [{
	"pos": Vector2(98, 781),
	"r": 16.0
	}],
	"stones": [],
	"clouds": [Rect2(156, 405, 321, 215)]
	},
	# 427 (Kandidat 292: cloud, Roboter Versuch 2)
	{
	"bees": [{
	"pos": Vector2(188, 852),
	"speed": 78.0
	}],
	"dough": [Rect2(20, 300, 680, 85), Rect2(20, 620, 680, 620), Rect2(20, 385, 316, 235), Rect2(651, 385, 49, 235)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(191, 486),
	"r": 25.0
	}, {
	"pos": Vector2(478, 570),
	"r": 27.0
	}, {
	"pos": Vector2(410, 830),
	"r": 29.0
	}, {
	"pos": Vector2(153, 1143),
	"r": 37.0
	}],
	"hero": {
	"pos": Vector2(245, 270),
	"r": 36.0
	},
	"hint": "In der Wolke schwebst du!",
	"spikes": [{
	"pos": Vector2(592, 602),
	"r": 16.0
	}, {
	"pos": Vector2(460, 1087),
	"r": 16.0
	}, {
	"pos": Vector2(533, 876),
	"r": 16.0
	}],
	"stones": [],
	"clouds": [Rect2(336, 385, 315, 235)]
	},
	# 428 (Kandidat 218: cloud, magnet, Roboter Versuch 2)
	{
	"dough": [Rect2(20, 300, 680, 362), Rect2(20, 920, 680, 320), Rect2(20, 662, 118, 258), Rect2(452, 662, 248, 258)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(401, 495),
	"r": 29.0
	}, {
	"pos": Vector2(545, 730),
	"r": 27.0
	}, {
	"pos": Vector2(311, 870),
	"r": 30.0
	}, {
	"pos": Vector2(241, 1189),
	"r": 40.0
	}],
	"hero": {
	"pos": Vector2(477, 270),
	"r": 36.0
	},
	"hint": "Der Magnet zieht!",
	"magnets": [{
	"pos": Vector2(131, 1149),
	"r": 228.0,
	"strength": 679.0
	}],
	"spikes": [{
	"pos": Vector2(101, 525),
	"r": 16.0
	}, {
	"pos": Vector2(409, 772),
	"r": 16.0
	}, {
	"pos": Vector2(191, 860),
	"r": 16.0
	}],
	"stones": [[Vector2(275, 545), Vector2(528, 545), Vector2(528, 571), Vector2(275, 571)]],
	"clouds": [Rect2(138, 662, 314, 258)]
	},
	# 429 (Kandidat 244: cloud, ice, ice, Roboter Versuch 2)
	{
	"dough": [Rect2(20, 300, 680, 149), Rect2(20, 620, 680, 620), Rect2(20, 449, 267, 171), Rect2(699, 449, 1, 171)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(505, 570),
	"r": 26.0
	}, {
	"pos": Vector2(437, 893),
	"r": 27.0
	}, {
	"pos": Vector2(89, 966),
	"r": 30.0
	}, {
	"pos": Vector2(122, 791),
	"r": 40.0
	}, {
	"pos": Vector2(337, 1152),
	"r": 43.0
	}, {
	"pos": Vector2(598, 1178),
	"r": 48.0
	}],
	"hero": {
	"pos": Vector2(488, 270),
	"r": 36.0
	},
	"hint": "In der Wolke schwebst du!",
	"ice": [[Vector2(20, 837), Vector2(361, 837), Vector2(361, 859), Vector2(20, 859)], [Vector2(24, 992), Vector2(261, 1113), Vector2(273, 1090), Vector2(36, 968)]],
	"spikes": [{
	"pos": Vector2(605, 602),
	"r": 16.0
	}, {
	"pos": Vector2(545, 795),
	"r": 16.0
	}],
	"stones": [],
	"clouds": [Rect2(287, 449, 412, 171)]
	},
	# 430 (Kandidat 152: magnet, Roboter Versuch 2)
	{
	"dough": [Rect2(20, 300, 680, 940)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(573, 582),
	"r": 26.0
	}, {
	"pos": Vector2(82, 602),
	"r": 31.0
	}, {
	"pos": Vector2(250, 773),
	"r": 33.0
	}, {
	"pos": Vector2(334, 857),
	"r": 41.0
	}, {
	"pos": Vector2(438, 934),
	"r": 42.0
	}, {
	"pos": Vector2(638, 1162),
	"r": 49.0
	}],
	"hero": {
	"pos": Vector2(442, 270),
	"r": 36.0
	},
	"hint": "Der Magnet zieht!",
	"magnets": [{
	"pos": Vector2(140, 733),
	"r": 245.0,
	"strength": 735.0
	}],
	"spikes": [{
	"pos": Vector2(237, 490),
	"r": 16.0
	}, {
	"pos": Vector2(547, 742),
	"r": 16.0
	}, {
	"pos": Vector2(516, 1101),
	"r": 16.0
	}, {
	"pos": Vector2(611, 453),
	"r": 16.0
	}],
	"stones": []
	},
	# 431 (Kandidat 285: ice, ice, Roboter Versuch 4)
	{
	"dough": [Rect2(20, 300, 680, 940)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(85, 390),
	"r": 25.0
	}, {
	"pos": Vector2(321, 587),
	"r": 29.0
	}, {
	"pos": Vector2(537, 693),
	"r": 31.0
	}, {
	"pos": Vector2(110, 767),
	"r": 36.0
	}, {
	"pos": Vector2(106, 962),
	"r": 37.0
	}, {
	"pos": Vector2(405, 1134),
	"r": 39.0
	}],
	"hero": {
	"pos": Vector2(537, 270),
	"r": 36.0
	},
	"hint": "Rutsch übers Eis!",
	"ice": [[Vector2(23, 411), Vector2(244, 548), Vector2(258, 526), Vector2(37, 389)], [Vector2(26, 992), Vector2(331, 1096), Vector2(340, 1072), Vector2(34, 968)]],
	"spikes": [{
	"pos": Vector2(292, 693),
	"r": 16.0
	}],
	"stones": [[Vector2(20, 817), Vector2(200, 817), Vector2(200, 843), Vector2(20, 843)], [Vector2(434, 743), Vector2(640, 743), Vector2(640, 769), Vector2(434, 769)]]
	},
	# 432 (Kandidat 64: cloud, door, Roboter Versuch 2)
	{
	"dough": [Rect2(20, 300, 680, 81), Rect2(20, 620, 680, 620), Rect2(20, 381, 350, 239), Rect2(634, 381, 66, 239)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(459, 570),
	"r": 26.0
	}, {
	"pos": Vector2(347, 708),
	"r": 33.0
	}, {
	"pos": Vector2(538, 825),
	"r": 32.0
	}, {
	"pos": Vector2(153, 794),
	"r": 41.0
	}, {
	"pos": Vector2(300, 1146),
	"r": 43.0
	}, {
	"pos": Vector2(116, 1192),
	"r": 44.0
	}],
	"hero": {
	"pos": Vector2(170, 270),
	"r": 36.0
	},
	"hint": "Erst der Schalter!",
	"stones": [[Vector2(426, 875), Vector2(650, 875), Vector2(650, 901), Vector2(426, 901)], [Vector2(52, 844), Vector2(254, 844), Vector2(254, 870), Vector2(52, 870)], [Vector2(20, 1061), Vector2(211, 1061), Vector2(211, 1085), Vector2(20, 1085)], [Vector2(95, 634), Vector2(163, 634), Vector2(163, 650), Vector2(95, 650)]],
	"switches": [{
	"door": Rect2(211, 1061, 24, 179),
	"pos": Vector2(129, 616)
	}],
	"clouds": [Rect2(370, 381, 264, 239)]
	},
	# 433 (Kandidat 79: cloud, door, Roboter Versuch 2)
	{
	"dough": [Rect2(20, 300, 680, 101), Rect2(20, 620, 680, 620), Rect2(20, 401, 342, 219), Rect2(683, 401, 17, 219)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(87, 545),
	"r": 24.0
	}, {
	"pos": Vector2(541, 570),
	"r": 26.0
	}, {
	"pos": Vector2(594, 768),
	"r": 28.0
	}, {
	"pos": Vector2(168, 859),
	"r": 36.0
	}, {
	"pos": Vector2(115, 1125),
	"r": 44.0
	}, {
	"pos": Vector2(585, 1192),
	"r": 45.0
	}],
	"hero": {
	"pos": Vector2(456, 270),
	"r": 36.0
	},
	"hint": "Schalter öffnet die Tür!",
	"spikes": [],
	"stones": [[Vector2(471, 1074), Vector2(700, 1074), Vector2(700, 1098), Vector2(471, 1098)], [Vector2(269, 798), Vector2(337, 798), Vector2(337, 814), Vector2(269, 814)]],
	"switches": [{
	"door": Rect2(447, 1074, 24, 166),
	"pos": Vector2(303, 780)
	}],
	"clouds": [Rect2(362, 401, 321, 219)]
	},
	# 434 (Kandidat 191: door, door, Roboter Versuch 2)
	{
	"dough": [Rect2(20, 300, 680, 940)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(140, 523),
	"r": 27.0
	}, {
	"pos": Vector2(116, 848),
	"r": 28.0
	}, {
	"pos": Vector2(114, 1192),
	"r": 32.0
	}, {
	"pos": Vector2(474, 1052),
	"r": 37.0
	}],
	"hero": {
	"pos": Vector2(498, 270),
	"r": 36.0
	},
	"hint": "Schalter öffnet die Tür!",
	"spikes": [{
	"pos": Vector2(432, 574),
	"r": 16.0
	}, {
	"pos": Vector2(575, 533),
	"r": 16.0
	}],
	"stones": [[Vector2(45, 573), Vector2(235, 573), Vector2(235, 599), Vector2(45, 599)], [Vector2(20, 896), Vector2(237, 896), Vector2(237, 920), Vector2(20, 920)], [Vector2(20, 756), Vector2(213, 756), Vector2(213, 780), Vector2(20, 780)], [Vector2(20, 1085), Vector2(208, 1085), Vector2(208, 1109), Vector2(20, 1109)], [Vector2(597, 973), Vector2(665, 973), Vector2(665, 989), Vector2(597, 989)], [Vector2(407, 732), Vector2(475, 732), Vector2(475, 748), Vector2(407, 748)]],
	"switches": [{
	"door": Rect2(213, 756, 24, 140),
	"pos": Vector2(631, 955)
	}, {
	"door": Rect2(208, 1085, 24, 155),
	"pos": Vector2(441, 714)
	}]
	},
	# 435 (Kandidat 280: magnet, Roboter Versuch 3)
	{
	"dough": [Rect2(20, 300, 680, 940)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(564, 388),
	"r": 23.0
	}, {
	"pos": Vector2(403, 843),
	"r": 28.0
	}, {
	"pos": Vector2(479, 769),
	"r": 29.0
	}, {
	"pos": Vector2(347, 1048),
	"r": 37.0
	}],
	"hero": {
	"pos": Vector2(293, 270),
	"r": 36.0
	},
	"hint": "Der Magnet zieht!",
	"lasers": [{
	"a": Vector2(32, 464),
	"b": Vector2(688, 464),
	"off": 1.6,
	"on": 1.9,
	"phase": 1.02
	}],
	"magnets": [{
	"pos": Vector2(589, 729),
	"r": 237.0,
	"strength": 603.0
	}],
	"spikes": [{
	"pos": Vector2(195, 758),
	"r": 16.0
	}, {
	"pos": Vector2(227, 1121),
	"r": 16.0
	}, {
	"pos": Vector2(546, 977),
	"r": 16.0
	}],
	"stones": []
	},
	# 436 (Kandidat 293: ice, cloud, door, Roboter Versuch 3)
	{
	"dough": [Rect2(20, 300, 680, 379), Rect2(20, 920, 680, 320), Rect2(20, 679, 157, 241), Rect2(634, 679, 66, 241)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(619, 394),
	"r": 28.0
	}, {
	"pos": Vector2(336, 604),
	"r": 33.0
	}, {
	"pos": Vector2(344, 870),
	"r": 33.0
	}, {
	"pos": Vector2(108, 1192),
	"r": 42.0
	}],
	"hero": {
	"pos": Vector2(302, 270),
	"r": 36.0
	},
	"hint": "Drück den Schalter!",
	"ice": [[Vector2(684, 389), Vector2(400, 542), Vector2(412, 565), Vector2(696, 411)]],
	"spikes": [],
	"stones": [[Vector2(20, 1059), Vector2(196, 1059), Vector2(196, 1083), Vector2(20, 1083)], [Vector2(420, 1091), Vector2(488, 1091), Vector2(488, 1107), Vector2(420, 1107)]],
	"switches": [{
	"door": Rect2(196, 1059, 24, 181),
	"pos": Vector2(454, 1073)
	}],
	"clouds": [Rect2(177, 679, 457, 241)]
	},
	# 437 (Kandidat 157: cloud, ice, Roboter Versuch 3)
	{
	"dough": [Rect2(20, 300, 680, 127), Rect2(20, 620, 680, 620), Rect2(20, 427, 177, 193), Rect2(460, 427, 240, 193)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(283, 570),
	"r": 27.0
	}, {
	"pos": Vector2(114, 811),
	"r": 30.0
	}, {
	"pos": Vector2(88, 893),
	"r": 32.0
	}, {
	"pos": Vector2(603, 789),
	"r": 36.0
	}, {
	"pos": Vector2(143, 1021),
	"r": 39.0
	}, {
	"pos": Vector2(463, 996),
	"r": 45.0
	}],
	"hero": {
	"pos": Vector2(366, 270),
	"r": 36.0
	},
	"hint": "Ab in die Wolke!",
	"ice": [[Vector2(377, 835), Vector2(700, 835), Vector2(700, 857), Vector2(377, 857)]],
	"spikes": [{
	"pos": Vector2(332, 905),
	"r": 16.0
	}],
	"stones": [[Vector2(20, 1071), Vector2(267, 1071), Vector2(267, 1097), Vector2(20, 1097)], [Vector2(324, 1046), Vector2(602, 1046), Vector2(602, 1072), Vector2(324, 1072)]],
	"clouds": [Rect2(197, 427, 263, 193)]
	},
	# 438 (Kandidat 172: cloud, Roboter Versuch 2)
	{
	"dough": [Rect2(20, 300, 680, 386), Rect2(20, 920, 680, 320), Rect2(20, 686, 42, 234), Rect2(393, 686, 307, 234)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(308, 453),
	"r": 24.0
	}, {
	"pos": Vector2(634, 528),
	"r": 28.0
	}, {
	"pos": Vector2(127, 603),
	"r": 32.0
	}, {
	"pos": Vector2(172, 870),
	"r": 35.0
	}, {
	"pos": Vector2(253, 1031),
	"r": 42.0
	}, {
	"pos": Vector2(583, 1176),
	"r": 40.0
	}],
	"hero": {
	"pos": Vector2(351, 270),
	"r": 36.0
	},
	"hint": "In der Wolke schwebst du!",
	"spikes": [{
	"pos": Vector2(103, 446),
	"r": 16.0
	}, {
	"pos": Vector2(91, 1110),
	"r": 16.0
	}, {
	"pos": Vector2(452, 411),
	"r": 16.0
	}],
	"stones": [],
	"clouds": [Rect2(62, 686, 331, 234)]
	},
	# 439 (Kandidat 76: ice, magnet, Roboter Versuch 5)
	{
	"dough": [Rect2(20, 300, 680, 940)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(123, 524),
	"r": 24.0
	}, {
	"pos": Vector2(630, 732),
	"r": 28.0
	}, {
	"pos": Vector2(205, 1118),
	"r": 34.0
	}, {
	"pos": Vector2(363, 1168),
	"r": 41.0
	}],
	"hero": {
	"pos": Vector2(258, 270),
	"r": 36.0
	},
	"hint": "Der Magnet zieht!",
	"ice": [[Vector2(20, 570), Vector2(363, 570), Vector2(363, 592), Vector2(20, 592)]],
	"magnets": [{
	"pos": Vector2(95, 1078),
	"r": 245.0,
	"strength": 724.0
	}],
	"spikes": [{
	"pos": Vector2(408, 640),
	"r": 16.0
	}],
	"stones": []
	},
	# 440 (Kandidat 119: magnet, magnet, Roboter Versuch 3)
	{
	"dough": [Rect2(20, 300, 680, 940)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(249, 483),
	"r": 24.0
	}, {
	"pos": Vector2(259, 614),
	"r": 32.0
	}, {
	"pos": Vector2(347, 782),
	"r": 33.0
	}, {
	"pos": Vector2(247, 866),
	"r": 34.0
	}, {
	"pos": Vector2(523, 1136),
	"r": 43.0
	}],
	"hero": {
	"pos": Vector2(521, 270),
	"r": 36.0
	},
	"hint": "Der Magnet zieht!",
	"magnets": [{
	"pos": Vector2(139, 443),
	"r": 210.0,
	"strength": 744.0
	}, {
	"pos": Vector2(137, 826),
	"r": 220.0,
	"strength": 716.0
	}],
	"spikes": [{
	"pos": Vector2(522, 456),
	"r": 16.0
	}, {
	"pos": Vector2(521, 984),
	"r": 16.0
	}, {
	"pos": Vector2(184, 1058),
	"r": 16.0
	}],
	"stones": []
	},
	# 441 (Kandidat 135: ice, ice, Roboter Versuch 4)
	{
	"dough": [Rect2(20, 300, 680, 940)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(457, 524),
	"r": 25.0
	}, {
	"pos": Vector2(331, 635),
	"r": 30.0
	}, {
	"pos": Vector2(586, 769),
	"r": 36.0
	}, {
	"pos": Vector2(628, 965),
	"r": 39.0
	}, {
	"pos": Vector2(372, 1148),
	"r": 42.0
	}],
	"hero": {
	"pos": Vector2(323, 270),
	"r": 36.0
	},
	"hint": "Eis ist glatt!",
	"ice": [[Vector2(321, 815), Vector2(700, 815), Vector2(700, 837), Vector2(321, 837)], [Vector2(684, 968), Vector2(436, 1086), Vector2(447, 1110), Vector2(696, 992)]],
	"spikes": [{
	"pos": Vector2(627, 386),
	"r": 16.0
	}, {
	"pos": Vector2(205, 404),
	"r": 16.0
	}, {
	"pos": Vector2(184, 977),
	"r": 16.0
	}],
	"stones": []
	},
	# 442 (Kandidat 142: ice, Roboter Versuch 5)
	{
	"dough": [Rect2(20, 300, 680, 940)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(570, 441),
	"r": 29.0
	}, {
	"pos": Vector2(108, 489),
	"r": 27.0
	}, {
	"pos": Vector2(569, 776),
	"r": 30.0
	}, {
	"pos": Vector2(136, 719),
	"r": 35.0
	}],
	"hero": {
	"pos": Vector2(130, 270),
	"r": 36.0
	},
	"hint": "Rutsch übers Eis!",
	"ice": [[Vector2(266, 487), Vector2(700, 487), Vector2(700, 509), Vector2(266, 509)]],
	"spikes": [{
	"pos": Vector2(221, 557),
	"r": 16.0
	}, {
	"pos": Vector2(239, 1157),
	"r": 16.0
	}],
	"stones": [[Vector2(438, 826), Vector2(700, 826), Vector2(700, 852), Vector2(438, 852)], [Vector2(35, 769), Vector2(237, 769), Vector2(237, 795), Vector2(35, 795)]]
	},
	# 443 (Kandidat 208: magnet, ice, Roboter Versuch 2)
	{
	"dough": [Rect2(20, 300, 680, 940)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(451, 492),
	"r": 28.0
	}, {
	"pos": Vector2(275, 566),
	"r": 29.0
	}, {
	"pos": Vector2(227, 754),
	"r": 31.0
	}, {
	"pos": Vector2(567, 844),
	"r": 39.0
	}, {
	"pos": Vector2(608, 1030),
	"r": 37.0
	}],
	"hero": {
	"pos": Vector2(579, 270),
	"r": 36.0
	},
	"hint": "Der Magnet zieht!",
	"ice": [[Vector2(393, 1076), Vector2(700, 1076), Vector2(700, 1098), Vector2(393, 1098)]],
	"magnets": [{
	"pos": Vector2(165, 526),
	"r": 214.0,
	"strength": 690.0
	}],
	"spikes": [{
	"pos": Vector2(556, 537),
	"r": 16.0
	}, {
	"pos": Vector2(621, 675),
	"r": 16.0
	}, {
	"pos": Vector2(348, 1146),
	"r": 16.0
	}, {
	"pos": Vector2(288, 966),
	"r": 16.0
	}, {
	"pos": Vector2(204, 1144),
	"r": 16.0
	}, {
	"pos": Vector2(351, 681),
	"r": 16.0
	}],
	"stones": []
	},
	# 444 (Kandidat 169: cloud, door, Roboter Versuch 1)
	{
	"dough": [Rect2(20, 300, 680, 110), Rect2(20, 620, 680, 620), Rect2(20, 410, 262, 210), Rect2(614, 410, 86, 210)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(110, 432),
	"r": 27.0
	}, {
	"pos": Vector2(202, 522),
	"r": 28.0
	}, {
	"pos": Vector2(445, 570),
	"r": 33.0
	}, {
	"pos": Vector2(250, 963),
	"r": 37.0
	}, {
	"pos": Vector2(596, 1192),
	"r": 39.0
	}],
	"hero": {
	"pos": Vector2(242, 270),
	"r": 36.0
	},
	"hint": "Drück den Schalter!",
	"spikes": [{
	"pos": Vector2(441, 678),
	"r": 16.0
	}, {
	"pos": Vector2(353, 841),
	"r": 16.0
	}, {
	"pos": Vector2(380, 449),
	"r": 16.0
	}, {
	"pos": Vector2(609, 445),
	"r": 16.0
	}],
	"stones": [[Vector2(492, 1051), Vector2(700, 1051), Vector2(700, 1075), Vector2(492, 1075)], [Vector2(146, 1116), Vector2(214, 1116), Vector2(214, 1132), Vector2(146, 1132)]],
	"switches": [{
	"door": Rect2(468, 1051, 24, 189),
	"pos": Vector2(180, 1098)
	}],
	"clouds": [Rect2(282, 410, 332, 210)]
	},
	# 445 (Kandidat 189: cloud, ice, Roboter Versuch 4)
	{
	"bees": [{
	"pos": Vector2(200, 497),
	"speed": 88.0
	}],
	"dough": [Rect2(20, 300, 680, 384), Rect2(20, 920, 680, 320), Rect2(20, 684, 52, 236), Rect2(529, 684, 171, 236)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(317, 870),
	"r": 24.0
	}, {
	"pos": Vector2(179, 1093),
	"r": 26.0
	}, {
	"pos": Vector2(617, 976),
	"r": 36.0
	}, {
	"pos": Vector2(329, 1191),
	"r": 37.0
	}],
	"hero": {
	"pos": Vector2(477, 270),
	"r": 36.0
	},
	"hint": "Ab in die Wolke!",
	"ice": [[Vector2(684, 969), Vector2(393, 1130), Vector2(406, 1153), Vector2(696, 991)]],
	"spikes": [{
	"pos": Vector2(165, 845),
	"r": 16.0
	}],
	"stones": [],
	"clouds": [Rect2(72, 684, 457, 236)]
	},
	# 446 (Kandidat 238: door, cloud, magnet, Roboter Versuch 2)
	{
	"dough": [Rect2(20, 300, 680, 416), Rect2(20, 920, 680, 320), Rect2(20, 716, 154, 204), Rect2(616, 716, 84, 204)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(120, 548),
	"r": 29.0
	}, {
	"pos": Vector2(325, 870),
	"r": 28.0
	}, {
	"pos": Vector2(169, 1004),
	"r": 34.0
	}, {
	"pos": Vector2(234, 1187),
	"r": 39.0
	}],
	"hero": {
	"pos": Vector2(495, 270),
	"r": 36.0
	},
	"hint": "Drück den Schalter!",
	"magnets": [{
	"pos": Vector2(124, 1147),
	"r": 232.0,
	"strength": 697.0
	}],
	"spikes": [{
	"pos": Vector2(479, 967),
	"r": 16.0
	}, {
	"pos": Vector2(497, 1110),
	"r": 16.0
	}],
	"stones": [[Vector2(20, 596), Vector2(244, 596), Vector2(244, 620), Vector2(20, 620)], [Vector2(20, 444), Vector2(220, 444), Vector2(220, 468), Vector2(20, 468)], [Vector2(377, 496), Vector2(445, 496), Vector2(445, 512), Vector2(377, 512)]],
	"switches": [{
	"door": Rect2(220, 444, 24, 152),
	"pos": Vector2(411, 478)
	}],
	"clouds": [Rect2(174, 716, 442, 204)]
	},
	# 447 (Kandidat 109: door, ice, ice, Roboter Versuch 4)
	{
	"dough": [Rect2(20, 300, 680, 940)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(595, 548),
	"r": 25.0
	}, {
	"pos": Vector2(138, 717),
	"r": 34.0
	}, {
	"pos": Vector2(487, 813),
	"r": 39.0
	}, {
	"pos": Vector2(594, 1009),
	"r": 34.0
	}],
	"hero": {
	"pos": Vector2(533, 270),
	"r": 36.0
	},
	"hint": "Schalter öffnet die Tür!",
	"ice": [[Vector2(20, 763), Vector2(414, 763), Vector2(414, 785), Vector2(20, 785)], [Vector2(347, 1055), Vector2(700, 1055), Vector2(700, 1077), Vector2(347, 1077)]],
	"spikes": [{
	"pos": Vector2(302, 1125),
	"r": 16.0
	}, {
	"pos": Vector2(332, 506),
	"r": 16.0
	}],
	"stones": [[Vector2(490, 596), Vector2(724, 596), Vector2(724, 620), Vector2(490, 620)], [Vector2(490, 436), Vector2(700, 436), Vector2(700, 460), Vector2(490, 460)], [Vector2(126, 522), Vector2(194, 522), Vector2(194, 538), Vector2(126, 538)]],
	"switches": [{
	"door": Rect2(466, 436, 24, 160),
	"pos": Vector2(160, 504)
	}]
	},
	# 448 (Kandidat 111: cloud, Roboter Versuch 3)
	{
	"dough": [Rect2(20, 300, 680, 125), Rect2(20, 620, 680, 620), Rect2(20, 425, 283, 195), Rect2(608, 425, 92, 195)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(441, 391),
	"r": 23.0
	}, {
	"pos": Vector2(477, 570),
	"r": 27.0
	}, {
	"pos": Vector2(344, 679),
	"r": 33.0
	}, {
	"pos": Vector2(400, 873),
	"r": 32.0
	}, {
	"pos": Vector2(590, 982),
	"r": 36.0
	}],
	"hero": {
	"pos": Vector2(257, 270),
	"r": 36.0
	},
	"hint": "Ab in die Wolke!",
	"spikes": [{
	"pos": Vector2(211, 828),
	"r": 16.0
	}, {
	"pos": Vector2(521, 776),
	"r": 16.0
	}, {
	"pos": Vector2(280, 1040),
	"r": 16.0
	}],
	"stones": [[Vector2(480, 1032), Vector2(700, 1032), Vector2(700, 1058), Vector2(480, 1058)]],
	"clouds": [Rect2(303, 425, 305, 195)]
	},
	# 449 (Kandidat 184: , Roboter Versuch 6)
	{
	"dough": [Rect2(20, 300, 680, 940)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(560, 424),
	"r": 28.0
	}, {
	"pos": Vector2(586, 811),
	"r": 29.0
	}, {
	"pos": Vector2(573, 1085),
	"r": 30.0
	}, {
	"pos": Vector2(151, 1112),
	"r": 39.0
	}],
	"hero": {
	"pos": Vector2(227, 270),
	"r": 36.0
	},
	"hint": "Los geht's!",
	"spikes": [{
	"pos": Vector2(228, 531),
	"r": 16.0
	}],
	"stones": [[Vector2(433, 474), Vector2(686, 474), Vector2(686, 500), Vector2(433, 500)], [Vector2(472, 861), Vector2(700, 861), Vector2(700, 887), Vector2(472, 887)]]
	},
	# 450 (Kandidat 261: cloud, magnet, Roboter Versuch 3)
	{
	"dough": [Rect2(20, 300, 680, 91), Rect2(20, 620, 680, 620), Rect2(20, 391, 2, 229), Rect2(326, 391, 374, 229)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(173, 570),
	"r": 27.0
	}, {
	"pos": Vector2(621, 545),
	"r": 27.0
	}, {
	"pos": Vector2(142, 703),
	"r": 34.0
	}, {
	"pos": Vector2(471, 752),
	"r": 35.0
	}, {
	"pos": Vector2(384, 1115),
	"r": 46.0
	}],
	"hero": {
	"pos": Vector2(539, 270),
	"r": 36.0
	},
	"hint": "Der Magnet zieht!",
	"lasers": [{
	"a": Vector2(32, 1021),
	"b": Vector2(688, 1021),
	"off": 1.4,
	"on": 1.4,
	"phase": 1.48
	}],
	"magnets": [{
	"pos": Vector2(581, 712),
	"r": 229.0,
	"strength": 656.0
	}],
	"spikes": [{
	"pos": Vector2(262, 837),
	"r": 16.0
	}],
	"stones": [],
	"clouds": [Rect2(22, 391, 304, 229)]
	},
	# 451 (Kandidat 90: cloud, door, Roboter Versuch 3)
	{
	"dough": [Rect2(20, 300, 680, 96), Rect2(20, 620, 680, 620), Rect2(20, 396, 127, 224), Rect2(445, 396, 255, 224)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(356, 570),
	"r": 30.0
	}, {
	"pos": Vector2(426, 675),
	"r": 29.0
	}, {
	"pos": Vector2(519, 668),
	"r": 32.0
	}, {
	"pos": Vector2(119, 929),
	"r": 37.0
	}, {
	"pos": Vector2(593, 1192),
	"r": 41.0
	}],
	"hero": {
	"pos": Vector2(317, 270),
	"r": 36.0
	},
	"hint": "Schalter öffnet die Tür!",
	"spikes": [{
	"pos": Vector2(225, 727),
	"r": 16.0
	}],
	"stones": [[Vector2(487, 1088), Vector2(700, 1088), Vector2(700, 1112), Vector2(487, 1112)], [Vector2(486, 826), Vector2(554, 826), Vector2(554, 842), Vector2(486, 842)]],
	"switches": [{
	"door": Rect2(463, 1088, 24, 152),
	"pos": Vector2(520, 808)
	}],
	"clouds": [Rect2(147, 396, 298, 224)]
	},
	# 452 (Kandidat 214: door, Roboter Versuch 3)
	{
	"dough": [Rect2(20, 300, 680, 940)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(371, 440),
	"r": 27.0
	}, {
	"pos": Vector2(136, 492),
	"r": 26.0
	}, {
	"pos": Vector2(578, 391),
	"r": 35.0
	}, {
	"pos": Vector2(609, 848),
	"r": 36.0
	}],
	"hero": {
	"pos": Vector2(242, 270),
	"r": 36.0
	},
	"hint": "Erst der Schalter!",
	"lasers": [{
	"a": Vector2(32, 1027),
	"b": Vector2(688, 1027),
	"off": 1.4,
	"on": 1.6,
	"phase": 1.85
	}, {
	"a": Vector2(32, 1072),
	"b": Vector2(688, 1072),
	"off": 1.6,
	"on": 1.9,
	"phase": 0.97
	}],
	"spikes": [{
	"pos": Vector2(264, 780),
	"r": 16.0
	}, {
	"pos": Vector2(101, 789),
	"r": 16.0
	}],
	"stones": [[Vector2(233, 490), Vector2(509, 490), Vector2(509, 516), Vector2(233, 516)], [Vector2(518, 896), Vector2(724, 896), Vector2(724, 920), Vector2(518, 920)], [Vector2(518, 759), Vector2(700, 759), Vector2(700, 783), Vector2(518, 783)], [Vector2(111, 647), Vector2(179, 647), Vector2(179, 663), Vector2(111, 663)]],
	"switches": [{
	"door": Rect2(494, 759, 24, 137),
	"pos": Vector2(145, 629)
	}]
	},
	# 453 (Kandidat 98: cloud, magnet, Roboter Versuch 4)
	{
	"dough": [Rect2(20, 300, 680, 435), Rect2(20, 920, 680, 320), Rect2(20, 735, 106, 185), Rect2(570, 735, 130, 185)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(290, 870),
	"r": 27.0
	}, {
	"pos": Vector2(373, 996),
	"r": 32.0
	}, {
	"pos": Vector2(403, 1145),
	"r": 34.0
	}, {
	"pos": Vector2(275, 1108),
	"r": 38.0
	}],
	"hero": {
	"pos": Vector2(169, 270),
	"r": 36.0
	},
	"hint": "Vorsicht, Magnet!",
	"magnets": [{
	"pos": Vector2(165, 1068),
	"r": 211.0,
	"strength": 728.0
	}],
	"spikes": [{
	"pos": Vector2(423, 502),
	"r": 16.0
	}, {
	"pos": Vector2(531, 1089),
	"r": 16.0
	}],
	"stones": [],
	"clouds": [Rect2(126, 735, 444, 185)]
	},
	# 454 (Kandidat 299: cloud, Roboter Versuch 4)
	{
	"dough": [Rect2(20, 300, 680, 429), Rect2(20, 920, 680, 320), Rect2(20, 729, 88, 191), Rect2(484, 729, 216, 191)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(605, 488),
	"r": 29.0
	}, {
	"pos": Vector2(280, 870),
	"r": 31.0
	}, {
	"pos": Vector2(193, 995),
	"r": 37.0
	}, {
	"pos": Vector2(609, 1111),
	"r": 42.0
	}],
	"hero": {
	"pos": Vector2(599, 270),
	"r": 36.0
	},
	"hint": "In der Wolke schwebst du!",
	"spikes": [{
	"pos": Vector2(351, 398),
	"r": 16.0
	}, {
	"pos": Vector2(320, 1167),
	"r": 16.0
	}, {
	"pos": Vector2(307, 540),
	"r": 16.0
	}],
	"stones": [[Vector2(521, 538), Vector2(689, 538), Vector2(689, 564), Vector2(521, 564)], [Vector2(517, 1161), Vector2(700, 1161), Vector2(700, 1187), Vector2(517, 1187)]],
	"clouds": [Rect2(108, 729, 376, 191)]
	},
	# 455 (Kandidat 124: ice, ice, Roboter Versuch 6)
	{
	"dough": [Rect2(20, 300, 680, 940)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(578, 771),
	"r": 30.0
	}, {
	"pos": Vector2(180, 1056),
	"r": 32.0
	}, {
	"pos": Vector2(589, 1112),
	"r": 31.0
	}, {
	"pos": Vector2(87, 1184),
	"r": 38.0
	}],
	"hero": {
	"pos": Vector2(212, 270),
	"r": 36.0
	},
	"hint": "Rutsch übers Eis!",
	"ice": [[Vector2(294, 817), Vector2(700, 817), Vector2(700, 839), Vector2(294, 839)], [Vector2(330, 1158), Vector2(700, 1158), Vector2(700, 1180), Vector2(330, 1180)]],
	"spikes": [{
	"pos": Vector2(242, 437),
	"r": 16.0
	}, {
	"pos": Vector2(456, 482),
	"r": 16.0
	}],
	"stones": []
	},
	# 456 (Kandidat 182: magnet, ice, Roboter Versuch 5)
	{
	"dough": [Rect2(20, 300, 680, 940)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(220, 513),
	"r": 25.0
	}, {
	"pos": Vector2(253, 596),
	"r": 30.0
	}, {
	"pos": Vector2(596, 752),
	"r": 38.0
	}, {
	"pos": Vector2(174, 769),
	"r": 41.0
	}],
	"hero": {
	"pos": Vector2(344, 270),
	"r": 36.0
	},
	"hint": "Vorsicht, Magnet!",
	"ice": [[Vector2(355, 798), Vector2(700, 798), Vector2(700, 820), Vector2(355, 820)]],
	"magnets": [{
	"pos": Vector2(110, 473),
	"r": 212.0,
	"strength": 720.0
	}],
	"spikes": [{
	"pos": Vector2(310, 868),
	"r": 16.0
	}, {
	"pos": Vector2(217, 1077),
	"r": 16.0
	}, {
	"pos": Vector2(595, 1124),
	"r": 16.0
	}],
	"stones": []
	},
	# 457 (Kandidat 289: magnet, cloud, Roboter Versuch 4)
	{
	"bees": [{
	"pos": Vector2(606, 979),
	"speed": 86.0
	}, {
	"pos": Vector2(548, 710),
	"speed": 94.0
	}],
	"dough": [Rect2(20, 300, 680, 367), Rect2(20, 920, 680, 320), Rect2(20, 667, 62, 253), Rect2(500, 667, 200, 253)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(276, 500),
	"r": 30.0
	}, {
	"pos": Vector2(353, 870),
	"r": 31.0
	}, {
	"pos": Vector2(370, 1113),
	"r": 32.0
	}, {
	"pos": Vector2(160, 1136),
	"r": 38.0
	}],
	"hero": {
	"pos": Vector2(495, 270),
	"r": 36.0
	},
	"hint": "Der Magnet zieht!",
	"magnets": [{
	"pos": Vector2(166, 460),
	"r": 222.0,
	"strength": 574.0
	}],
	"spikes": [{
	"pos": Vector2(196, 902),
	"r": 16.0
	}],
	"stones": [],
	"clouds": [Rect2(82, 667, 418, 253)]
	},
	# 458 (Kandidat 193: door, Roboter Versuch 4)
	{
	"bees": [{
	"pos": Vector2(441, 472),
	"speed": 92.0
	}],
	"dough": [Rect2(20, 300, 680, 940)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(105, 548),
	"r": 26.0
	}, {
	"pos": Vector2(225, 828),
	"r": 32.0
	}, {
	"pos": Vector2(364, 875),
	"r": 33.0
	}, {
	"pos": Vector2(514, 935),
	"r": 41.0
	}],
	"hero": {
	"pos": Vector2(580, 270),
	"r": 36.0
	},
	"hint": "Erst der Schalter!",
	"lasers": [{
	"a": Vector2(32, 717),
	"b": Vector2(688, 717),
	"off": 1.7,
	"on": 1.6,
	"phase": 0.03
	}],
	"spikes": [{
	"pos": Vector2(562, 1104),
	"r": 16.0
	}, {
	"pos": Vector2(406, 1075),
	"r": 16.0
	}],
	"stones": [[Vector2(20, 596), Vector2(215, 596), Vector2(215, 620), Vector2(20, 620)], [Vector2(20, 453), Vector2(191, 453), Vector2(191, 477), Vector2(20, 477)], [Vector2(178, 968), Vector2(246, 968), Vector2(246, 984), Vector2(178, 984)]],
	"switches": [{
	"door": Rect2(191, 453, 24, 143),
	"pos": Vector2(212, 950)
	}]
	},
	# 459 (Kandidat 275: door, ice, ice, Roboter Versuch 5)
	{
	"dough": [Rect2(20, 300, 680, 940)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(125, 548),
	"r": 28.0
	}, {
	"pos": Vector2(100, 677),
	"r": 34.0
	}, {
	"pos": Vector2(380, 893),
	"r": 31.0
	}, {
	"pos": Vector2(84, 971),
	"r": 37.0
	}, {
	"pos": Vector2(314, 1169),
	"r": 39.0
	}],
	"hero": {
	"pos": Vector2(259, 270),
	"r": 36.0
	},
	"hint": "Drück den Schalter!",
	"ice": [[Vector2(23, 691), Vector2(303, 854), Vector2(317, 831), Vector2(37, 669)], [Vector2(23, 991), Vector2(237, 1130), Vector2(251, 1108), Vector2(37, 969)]],
	"spikes": [{
	"pos": Vector2(586, 662),
	"r": 16.0
	}],
	"stones": [[Vector2(20, 596), Vector2(253, 596), Vector2(253, 620), Vector2(20, 620)], [Vector2(20, 463), Vector2(229, 463), Vector2(229, 487), Vector2(20, 487)], [Vector2(497, 533), Vector2(565, 533), Vector2(565, 549), Vector2(497, 549)]],
	"switches": [{
	"door": Rect2(229, 463, 24, 133),
	"pos": Vector2(531, 515)
	}]
	},
	# 460 (Kandidat 278: magnet, door, ice, Roboter Versuch 4)
	{
	"dough": [Rect2(20, 300, 680, 940)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(212, 560),
	"r": 24.0
	}, {
	"pos": Vector2(574, 638),
	"r": 29.0
	}, {
	"pos": Vector2(123, 848),
	"r": 31.0
	}, {
	"pos": Vector2(621, 972),
	"r": 33.0
	}, {
	"pos": Vector2(254, 990),
	"r": 43.0
	}, {
	"pos": Vector2(342, 1173),
	"r": 43.0
	}],
	"hero": {
	"pos": Vector2(583, 270),
	"r": 36.0
	},
	"hint": "Erst der Schalter!",
	"ice": [[Vector2(684, 968), Vector2(406, 1111), Vector2(418, 1134), Vector2(696, 992)]],
	"magnets": [{
	"pos": Vector2(102, 520),
	"r": 228.0,
	"strength": 714.0
	}],
	"spikes": [{
	"pos": Vector2(195, 396),
	"r": 16.0
	}],
	"stones": [[Vector2(20, 896), Vector2(251, 896), Vector2(251, 920), Vector2(20, 920)], [Vector2(20, 755), Vector2(227, 755), Vector2(227, 779), Vector2(20, 779)], [Vector2(358, 530), Vector2(426, 530), Vector2(426, 546), Vector2(358, 546)]],
	"switches": [{
	"door": Rect2(227, 755, 24, 141),
	"pos": Vector2(392, 512)
	}]
	},
	# 461 (Kandidat 205: ice, door, Roboter Versuch 5)
	{
	"dough": [Rect2(20, 300, 680, 940)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(102, 672),
	"r": 25.0
	}, {
	"pos": Vector2(531, 830),
	"r": 30.0
	}, {
	"pos": Vector2(388, 873),
	"r": 31.0
	}, {
	"pos": Vector2(324, 961),
	"r": 37.0
	}, {
	"pos": Vector2(120, 1192),
	"r": 41.0
	}],
	"hero": {
	"pos": Vector2(251, 270),
	"r": 36.0
	},
	"hint": "Schalter öffnet die Tür!",
	"ice": [[Vector2(24, 692), Vector2(312, 835), Vector2(323, 812), Vector2(36, 668)]],
	"lasers": [{
	"a": Vector2(32, 453),
	"b": Vector2(688, 453),
	"off": 1.7,
	"on": 1.5,
	"phase": 0.49
	}],
	"spikes": [],
	"stones": [[Vector2(20, 1058), Vector2(220, 1058), Vector2(220, 1082), Vector2(20, 1082)], [Vector2(460, 1036), Vector2(528, 1036), Vector2(528, 1052), Vector2(460, 1052)]],
	"switches": [{
	"door": Rect2(220, 1058, 24, 182),
	"pos": Vector2(494, 1018)
	}]
	},
	# 462 (Kandidat 258: magnet, Roboter Versuch 5)
	{
	"dough": [Rect2(20, 300, 680, 940)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(153, 445),
	"r": 23.0
	}, {
	"pos": Vector2(563, 706),
	"r": 33.0
	}, {
	"pos": Vector2(120, 702),
	"r": 34.0
	}, {
	"pos": Vector2(347, 873),
	"r": 41.0
	}, {
	"pos": Vector2(135, 923),
	"r": 42.0
	}, {
	"pos": Vector2(510, 1113),
	"r": 42.0
	}],
	"hero": {
	"pos": Vector2(448, 270),
	"r": 36.0
	},
	"hint": "Der Magnet zieht!",
	"magnets": [{
	"pos": Vector2(620, 1073),
	"r": 214.0,
	"strength": 554.0
	}],
	"spikes": [{
	"pos": Vector2(276, 1051),
	"r": 16.0
	}, {
	"pos": Vector2(452, 992),
	"r": 16.0
	}],
	"stones": [[Vector2(20, 495), Vector2(287, 495), Vector2(287, 521), Vector2(20, 521)], [Vector2(426, 756), Vector2(700, 756), Vector2(700, 782), Vector2(426, 782)]]
	},
	# 463 (Kandidat 271: ice, ice, Roboter Versuch 6)
	{
	"dough": [Rect2(20, 300, 680, 940)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(603, 467),
	"r": 26.0
	}, {
	"pos": Vector2(152, 508),
	"r": 32.0
	}, {
	"pos": Vector2(570, 822),
	"r": 30.0
	}, {
	"pos": Vector2(629, 973),
	"r": 40.0
	}, {
	"pos": Vector2(376, 1178),
	"r": 41.0
	}],
	"hero": {
	"pos": Vector2(430, 270),
	"r": 36.0
	},
	"hint": "Rutsch übers Eis!",
	"ice": [[Vector2(20, 554), Vector2(460, 554), Vector2(460, 576), Vector2(20, 576)], [Vector2(683, 969), Vector2(439, 1117), Vector2(452, 1139), Vector2(697, 991)]],
	"spikes": [{
	"pos": Vector2(505, 624),
	"r": 16.0
	}, {
	"pos": Vector2(170, 1024),
	"r": 16.0
	}],
	"stones": [[Vector2(441, 872), Vector2(700, 872), Vector2(700, 898), Vector2(441, 898)]]
	},
	# 464 (Kandidat 114: cloud, Roboter Versuch 4)
	{
	"bees": [{
	"pos": Vector2(351, 975),
	"speed": 88.0
	}],
	"dough": [Rect2(20, 300, 680, 440), Rect2(20, 920, 680, 320), Rect2(20, 740, 87, 180), Rect2(439, 740, 261, 180)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(509, 467),
	"r": 25.0
	}, {
	"pos": Vector2(149, 478),
	"r": 31.0
	}, {
	"pos": Vector2(589, 888),
	"r": 34.0
	}, {
	"pos": Vector2(299, 870),
	"r": 38.0
	}, {
	"pos": Vector2(428, 1141),
	"r": 46.0
	}, {
	"pos": Vector2(287, 1137),
	"r": 50.0
	}],
	"hero": {
	"pos": Vector2(500, 270),
	"r": 36.0
	},
	"hint": "Ab in die Wolke!",
	"spikes": [{
	"pos": Vector2(387, 795),
	"r": 16.0
	}, {
	"pos": Vector2(152, 791),
	"r": 16.0
	}],
	"stones": [[Vector2(20, 528), Vector2(279, 528), Vector2(279, 554), Vector2(20, 554)]],
	"clouds": [Rect2(107, 740, 332, 180)]
	},
	# 465 (Kandidat 148: cloud, ice, door, Roboter Versuch 4)
	{
	"dough": [Rect2(20, 300, 680, 92), Rect2(20, 620, 680, 620), Rect2(20, 392, 142, 228), Rect2(593, 392, 107, 228)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(466, 570),
	"r": 26.0
	}, {
	"pos": Vector2(198, 766),
	"r": 30.0
	}, {
	"pos": Vector2(587, 761),
	"r": 38.0
	}, {
	"pos": Vector2(159, 1042),
	"r": 34.0
	}, {
	"pos": Vector2(595, 1192),
	"r": 40.0
	}],
	"hero": {
	"pos": Vector2(584, 270),
	"r": 36.0
	},
	"hint": "Erst der Schalter!",
	"ice": [[Vector2(325, 807), Vector2(700, 807), Vector2(700, 829), Vector2(325, 829)]],
	"spikes": [{
	"pos": Vector2(314, 602),
	"r": 16.0
	}],
	"stones": [[Vector2(490, 1052), Vector2(700, 1052), Vector2(700, 1076), Vector2(490, 1076)], [Vector2(274, 1053), Vector2(342, 1053), Vector2(342, 1069), Vector2(274, 1069)]],
	"switches": [{
	"door": Rect2(466, 1052, 24, 188),
	"pos": Vector2(308, 1035)
	}],
	"clouds": [Rect2(162, 392, 431, 228)]
	},
	# 466 (Kandidat 78: magnet, door, cloud, Roboter Versuch 4)
	{
	"dough": [Rect2(20, 300, 680, 757), Rect2(20, 1057, 131, 183), Rect2(558, 1057, 142, 183)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(541, 458),
	"r": 24.0
	}, {
	"pos": Vector2(281, 478),
	"r": 32.0
	}, {
	"pos": Vector2(377, 648),
	"r": 30.0
	}, {
	"pos": Vector2(612, 848),
	"r": 39.0
	}, {
	"pos": Vector2(101, 899),
	"r": 39.0
	}, {
	"pos": Vector2(326, 1190),
	"r": 44.0
	}],
	"hero": {
	"pos": Vector2(344, 270),
	"r": 36.0
	},
	"hint": "Schalter öffnet die Tür!",
	"magnets": [{
	"pos": Vector2(171, 438),
	"r": 242.0,
	"strength": 565.0
	}],
	"spikes": [],
	"stones": [[Vector2(524, 896), Vector2(724, 896), Vector2(724, 920), Vector2(524, 920)], [Vector2(524, 742), Vector2(700, 742), Vector2(700, 766), Vector2(524, 766)], [Vector2(205, 766), Vector2(273, 766), Vector2(273, 782), Vector2(205, 782)]],
	"switches": [{
	"door": Rect2(500, 742, 24, 154),
	"pos": Vector2(239, 748)
	}],
	"clouds": [Rect2(151, 1057, 407, 183)]
	},
	# 467 (Kandidat 180: ice, door, Roboter Versuch 5)
	{
	"dough": [Rect2(20, 300, 680, 940)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(635, 390),
	"r": 28.0
	}, {
	"pos": Vector2(260, 520),
	"r": 34.0
	}, {
	"pos": Vector2(399, 587),
	"r": 35.0
	}, {
	"pos": Vector2(130, 848),
	"r": 42.0
	}],
	"hero": {
	"pos": Vector2(419, 270),
	"r": 36.0
	},
	"hint": "Erst der Schalter!",
	"ice": [[Vector2(683, 389), Vector2(462, 526), Vector2(476, 549), Vector2(697, 411)]],
	"spikes": [{
	"pos": Vector2(155, 1062),
	"r": 16.0
	}, {
	"pos": Vector2(531, 1010),
	"r": 16.0
	}, {
	"pos": Vector2(403, 673),
	"r": 16.0
	}],
	"stones": [[Vector2(20, 896), Vector2(265, 896), Vector2(265, 920), Vector2(20, 920)], [Vector2(20, 759), Vector2(241, 759), Vector2(241, 783), Vector2(20, 783)], [Vector2(322, 1112), Vector2(390, 1112), Vector2(390, 1128), Vector2(322, 1128)]],
	"switches": [{
	"door": Rect2(241, 759, 24, 137),
	"pos": Vector2(356, 1094)
	}]
	},
	# 468 (Kandidat 290: ice, door, door, Roboter Versuch 4)
	{
	"dough": [Rect2(20, 300, 680, 940)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(606, 468),
	"r": 26.0
	}, {
	"pos": Vector2(118, 525),
	"r": 28.0
	}, {
	"pos": Vector2(173, 824),
	"r": 29.0
	}, {
	"pos": Vector2(597, 848),
	"r": 37.0
	}, {
	"pos": Vector2(600, 1192),
	"r": 44.0
	}],
	"hero": {
	"pos": Vector2(127, 270),
	"r": 36.0
	},
	"hint": "Drück den Schalter!",
	"ice": [[Vector2(387, 514), Vector2(700, 514), Vector2(700, 536), Vector2(387, 536)]],
	"lasers": [{
	"a": Vector2(32, 993),
	"b": Vector2(688, 993),
	"off": 1.6,
	"on": 1.8,
	"phase": 0.27
	}],
	"spikes": [],
	"stones": [[Vector2(494, 896), Vector2(724, 896), Vector2(724, 920), Vector2(494, 920)], [Vector2(494, 758), Vector2(700, 758), Vector2(700, 782), Vector2(494, 782)], [Vector2(500, 1081), Vector2(700, 1081), Vector2(700, 1105), Vector2(500, 1105)], [Vector2(263, 921), Vector2(331, 921), Vector2(331, 937), Vector2(263, 937)], [Vector2(100, 707), Vector2(168, 707), Vector2(168, 723), Vector2(100, 723)]],
	"switches": [{
	"door": Rect2(470, 758, 24, 138),
	"pos": Vector2(297, 903)
	}, {
	"door": Rect2(476, 1081, 24, 159),
	"pos": Vector2(134, 689)
	}]
	},
	# 469 (Kandidat 39: magnet, cloud, Roboter Versuch 6)
	{
	"dough": [Rect2(20, 300, 680, 689), Rect2(20, 989, 372, 251), Rect2(684, 989, 16, 251)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(310, 484),
	"r": 25.0
	}, {
	"pos": Vector2(241, 758),
	"r": 29.0
	}, {
	"pos": Vector2(94, 916),
	"r": 32.0
	}, {
	"pos": Vector2(500, 1190),
	"r": 41.0
	}],
	"hero": {
	"pos": Vector2(148, 270),
	"r": 36.0
	},
	"hint": "Vorsicht, Magnet!",
	"magnets": [{
	"pos": Vector2(131, 718),
	"r": 260.0,
	"strength": 667.0
	}],
	"spikes": [{
	"pos": Vector2(621, 1222),
	"r": 16.0
	}],
	"stones": [[Vector2(172, 534), Vector2(449, 534), Vector2(449, 560), Vector2(172, 560)]],
	"clouds": [Rect2(392, 989, 292, 251)]
	},
	# 470 (Kandidat 55: ice, magnet, Roboter Versuch 6)
	{
	"dough": [Rect2(20, 300, 680, 940)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(595, 493),
	"r": 26.0
	}, {
	"pos": Vector2(283, 757),
	"r": 27.0
	}, {
	"pos": Vector2(451, 1079),
	"r": 35.0
	}, {
	"pos": Vector2(413, 1177),
	"r": 35.0
	}],
	"hero": {
	"pos": Vector2(364, 270),
	"r": 36.0
	},
	"hint": "Der Magnet zieht!",
	"ice": [[Vector2(348, 539), Vector2(700, 539), Vector2(700, 561), Vector2(348, 561)]],
	"magnets": [{
	"pos": Vector2(561, 1039),
	"r": 219.0,
	"strength": 729.0
	}],
	"spikes": [{
	"pos": Vector2(303, 609),
	"r": 16.0
	}, {
	"pos": Vector2(629, 826),
	"r": 16.0
	}, {
	"pos": Vector2(109, 869),
	"r": 16.0
	}],
	"stones": []
	},
	# 471 (Kandidat 247: cloud, ice, magnet, Roboter Versuch 5)
	{
	"dough": [Rect2(20, 300, 680, 98), Rect2(20, 620, 680, 620), Rect2(20, 398, 139, 222), Rect2(546, 398, 154, 222)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(329, 570),
	"r": 28.0
	}, {
	"pos": Vector2(103, 674),
	"r": 29.0
	}, {
	"pos": Vector2(392, 884),
	"r": 36.0
	}, {
	"pos": Vector2(455, 1131),
	"r": 41.0
	}],
	"hero": {
	"pos": Vector2(203, 270),
	"r": 36.0
	},
	"hint": "Der Magnet zieht!",
	"ice": [[Vector2(24, 691), Vector2(316, 845), Vector2(328, 822), Vector2(36, 669)]],
	"lasers": [{
	"a": Vector2(32, 981),
	"b": Vector2(688, 981),
	"off": 1.7,
	"on": 1.3,
	"phase": 1.84
	}],
	"magnets": [{
	"pos": Vector2(565, 1091),
	"r": 225.0,
	"strength": 675.0
	}],
	"spikes": [{
	"pos": Vector2(527, 683),
	"r": 16.0
	}],
	"stones": [],
	"clouds": [Rect2(159, 398, 387, 222)]
	},
	# 472 (Kandidat 255: ice, ice, ice, Roboter Versuch 7)
	{
	"dough": [Rect2(20, 300, 680, 940)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(626, 395),
	"r": 27.0
	}, {
	"pos": Vector2(365, 605),
	"r": 27.0
	}, {
	"pos": Vector2(133, 738),
	"r": 36.0
	}, {
	"pos": Vector2(93, 967),
	"r": 36.0
	}, {
	"pos": Vector2(352, 1152),
	"r": 44.0
	}],
	"hero": {
	"pos": Vector2(353, 270),
	"r": 36.0
	},
	"hint": "Eis ist glatt!",
	"ice": [[Vector2(683, 389), Vector2(429, 544), Vector2(442, 566), Vector2(697, 411)], [Vector2(20, 784), Vector2(396, 784), Vector2(396, 806), Vector2(20, 806)], [Vector2(24, 992), Vector2(277, 1114), Vector2(288, 1090), Vector2(36, 968)]],
	"spikes": [{
	"pos": Vector2(597, 878),
	"r": 16.0
	}],
	"stones": []
	},
	# 473 (Kandidat 139: door, Roboter Versuch 6)
	{
	"dough": [Rect2(20, 300, 680, 940)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(589, 469),
	"r": 28.0
	}, {
	"pos": Vector2(217, 694),
	"r": 34.0
	}, {
	"pos": Vector2(602, 848),
	"r": 39.0
	}, {
	"pos": Vector2(133, 1177),
	"r": 39.0
	}],
	"hero": {
	"pos": Vector2(141, 270),
	"r": 36.0
	},
	"hint": "Erst der Schalter!",
	"spikes": [{
	"pos": Vector2(378, 497),
	"r": 16.0
	}, {
	"pos": Vector2(238, 997),
	"r": 16.0
	}],
	"stones": [[Vector2(478, 519), Vector2(700, 519), Vector2(700, 545), Vector2(478, 545)], [Vector2(504, 896), Vector2(724, 896), Vector2(724, 920), Vector2(504, 920)], [Vector2(504, 739), Vector2(700, 739), Vector2(700, 763), Vector2(504, 763)], [Vector2(595, 1109), Vector2(663, 1109), Vector2(663, 1125), Vector2(595, 1125)]],
	"switches": [{
	"door": Rect2(480, 739, 24, 157),
	"pos": Vector2(629, 1091)
	}]
	},
	# 474 (Kandidat 203: cloud, Roboter Versuch 6)
	{
	"dough": [Rect2(20, 300, 680, 366), Rect2(20, 920, 680, 320), Rect2(20, 666, 52, 254), Rect2(420, 666, 280, 254)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(556, 416),
	"r": 23.0
	}, {
	"pos": Vector2(405, 437),
	"r": 28.0
	}, {
	"pos": Vector2(228, 870),
	"r": 32.0
	}, {
	"pos": Vector2(260, 1070),
	"r": 35.0
	}, {
	"pos": Vector2(614, 1058),
	"r": 39.0
	}],
	"hero": {
	"pos": Vector2(278, 270),
	"r": 36.0
	},
	"hint": "Ab in die Wolke!",
	"spikes": [{
	"pos": Vector2(487, 995),
	"r": 16.0
	}],
	"stones": [[Vector2(465, 466), Vector2(647, 466), Vector2(647, 492), Vector2(465, 492)], [Vector2(163, 1120), Vector2(358, 1120), Vector2(358, 1146), Vector2(163, 1146)], [Vector2(529, 1108), Vector2(700, 1108), Vector2(700, 1134), Vector2(529, 1134)]],
	"clouds": [Rect2(72, 666, 348, 254)]
	},
	# 475 (Kandidat 281: ice, cloud, Roboter Versuch 6)
	{
	"bees": [{
	"pos": Vector2(536, 1073),
	"speed": 88.0
	}],
	"dough": [Rect2(20, 300, 680, 696), Rect2(20, 996, 73, 244), Rect2(413, 996, 287, 244)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(98, 396),
	"r": 30.0
	}, {
	"pos": Vector2(371, 612),
	"r": 30.0
	}, {
	"pos": Vector2(127, 791),
	"r": 39.0
	}, {
	"pos": Vector2(335, 904),
	"r": 42.0
	}, {
	"pos": Vector2(205, 1190),
	"r": 44.0
	}],
	"hero": {
	"pos": Vector2(534, 270),
	"r": 36.0
	},
	"hint": "In der Wolke schwebst du!",
	"ice": [[Vector2(23, 411), Vector2(294, 573), Vector2(308, 550), Vector2(37, 389)]],
	"spikes": [{
	"pos": Vector2(446, 759),
	"r": 16.0
	}],
	"stones": [[Vector2(20, 841), Vector2(233, 841), Vector2(233, 867), Vector2(20, 867)]],
	"clouds": [Rect2(93, 996, 320, 244)]
	},
	# 476 (Kandidat 50: door, Roboter Versuch 6)
	{
	"dough": [Rect2(20, 300, 680, 940)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(388, 593),
	"r": 26.0
	}, {
	"pos": Vector2(536, 589),
	"r": 28.0
	}, {
	"pos": Vector2(597, 848),
	"r": 29.0
	}, {
	"pos": Vector2(367, 874),
	"r": 38.0
	}, {
	"pos": Vector2(485, 1086),
	"r": 40.0
	}],
	"hero": {
	"pos": Vector2(520, 270),
	"r": 36.0
	},
	"hint": "Drück den Schalter!",
	"lasers": [{
	"a": Vector2(32, 490),
	"b": Vector2(688, 490),
	"off": 1.6,
	"on": 1.9,
	"phase": 0.59
	}],
	"spikes": [],
	"stones": [[Vector2(495, 896), Vector2(724, 896), Vector2(724, 920), Vector2(495, 920)], [Vector2(495, 763), Vector2(700, 763), Vector2(700, 787), Vector2(495, 787)], [Vector2(162, 973), Vector2(230, 973), Vector2(230, 989), Vector2(162, 989)]],
	"switches": [{
	"door": Rect2(471, 763, 24, 133),
	"pos": Vector2(196, 955)
	}]
	},
	# 477 (Kandidat 108: magnet, Roboter Versuch 6)
	{
	"dough": [Rect2(20, 300, 680, 940)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(261, 481),
	"r": 28.0
	}, {
	"pos": Vector2(108, 491),
	"r": 27.0
	}, {
	"pos": Vector2(500, 494),
	"r": 35.0
	}, {
	"pos": Vector2(485, 1152),
	"r": 38.0
	}],
	"hero": {
	"pos": Vector2(353, 270),
	"r": 36.0
	},
	"hint": "Der Magnet zieht!",
	"magnets": [{
	"pos": Vector2(595, 1112),
	"r": 254.0,
	"strength": 630.0
	}],
	"spikes": [{
	"pos": Vector2(607, 722),
	"r": 16.0
	}, {
	"pos": Vector2(407, 686),
	"r": 16.0
	}, {
	"pos": Vector2(224, 686),
	"r": 16.0
	}, {
	"pos": Vector2(509, 1009),
	"r": 16.0
	}],
	"stones": [[Vector2(20, 541), Vector2(197, 541), Vector2(197, 567), Vector2(20, 567)]]
	},
	# 478 (Kandidat 42: door, door, Roboter Versuch 6)
	{
	"dough": [Rect2(20, 300, 680, 940)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(106, 548),
	"r": 29.0
	}, {
	"pos": Vector2(123, 724),
	"r": 31.0
	}, {
	"pos": Vector2(125, 965),
	"r": 35.0
	}, {
	"pos": Vector2(604, 1192),
	"r": 36.0
	}],
	"hero": {
	"pos": Vector2(259, 270),
	"r": 36.0
	},
	"hint": "Erst der Schalter!",
	"stones": [[Vector2(20, 596), Vector2(217, 596), Vector2(217, 620), Vector2(20, 620)], [Vector2(20, 430), Vector2(193, 430), Vector2(193, 454), Vector2(20, 454)], [Vector2(20, 774), Vector2(225, 774), Vector2(225, 800), Vector2(20, 800)], [Vector2(508, 1074), Vector2(700, 1074), Vector2(700, 1098), Vector2(508, 1098)], [Vector2(278, 941), Vector2(346, 941), Vector2(346, 957), Vector2(278, 957)], [Vector2(180, 1134), Vector2(248, 1134), Vector2(248, 1150), Vector2(180, 1150)]],
	"switches": [{
	"door": Rect2(193, 430, 24, 166),
	"pos": Vector2(312, 923)
	}, {
	"door": Rect2(484, 1074, 24, 166),
	"pos": Vector2(214, 1116)
	}]
	},
	# 479 (Kandidat 66: ice, door, Roboter Versuch 7)
	{
	"dough": [Rect2(20, 300, 680, 940)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(141, 431),
	"r": 28.0
	}, {
	"pos": Vector2(490, 484),
	"r": 31.0
	}, {
	"pos": Vector2(601, 848),
	"r": 33.0
	}, {
	"pos": Vector2(166, 1124),
	"r": 39.0
	}],
	"hero": {
	"pos": Vector2(234, 270),
	"r": 36.0
	},
	"hint": "Schalter öffnet die Tür!",
	"ice": [[Vector2(20, 477), Vector2(424, 477), Vector2(424, 499), Vector2(20, 499)]],
	"spikes": [{
	"pos": Vector2(396, 1097),
	"r": 16.0
	}],
	"stones": [[Vector2(501, 896), Vector2(724, 896), Vector2(724, 920), Vector2(501, 920)], [Vector2(501, 740), Vector2(700, 740), Vector2(700, 764), Vector2(501, 764)], [Vector2(187, 806), Vector2(255, 806), Vector2(255, 822), Vector2(187, 822)]],
	"switches": [{
	"door": Rect2(477, 740, 24, 156),
	"pos": Vector2(221, 788)
	}]
	},
	# 480 (Kandidat 168: cloud, door, door, Roboter Versuch 5)
	{
	"dough": [Rect2(20, 300, 680, 111), Rect2(20, 620, 680, 620), Rect2(20, 411, 227, 209), Rect2(518, 411, 182, 209)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(318, 570),
	"r": 26.0
	}, {
	"pos": Vector2(594, 848),
	"r": 31.0
	}, {
	"pos": Vector2(415, 1113),
	"r": 36.0
	}, {
	"pos": Vector2(127, 1192),
	"r": 36.0
	}],
	"hero": {
	"pos": Vector2(140, 270),
	"r": 36.0
	},
	"hint": "Schalter öffnet die Tür!",
	"spikes": [],
	"stones": [[Vector2(489, 896), Vector2(724, 896), Vector2(724, 920), Vector2(489, 920)], [Vector2(489, 739), Vector2(700, 739), Vector2(700, 763), Vector2(489, 763)], [Vector2(20, 1061), Vector2(235, 1061), Vector2(235, 1085), Vector2(20, 1085)], [Vector2(246, 813), Vector2(314, 813), Vector2(314, 829), Vector2(246, 829)], [Vector2(356, 911), Vector2(424, 911), Vector2(424, 927), Vector2(356, 927)]],
	"switches": [{
	"door": Rect2(465, 739, 24, 157),
	"pos": Vector2(280, 795)
	}, {
	"door": Rect2(235, 1061, 24, 179),
	"pos": Vector2(390, 893)
	}],
	"clouds": [Rect2(247, 411, 271, 209)]
	},
	# 481 (Kandidat 5: door, cloud, Roboter Versuch 7)
	{
	"dough": [Rect2(20, 300, 680, 710), Rect2(20, 1010, 6, 230), Rect2(434, 1010, 266, 230)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(608, 450),
	"r": 24.0
	}, {
	"pos": Vector2(294, 694),
	"r": 28.0
	}, {
	"pos": Vector2(119, 848),
	"r": 29.0
	}, {
	"pos": Vector2(307, 1190),
	"r": 31.0
	}],
	"hero": {
	"pos": Vector2(472, 270),
	"r": 36.0
	},
	"hint": "Drück den Schalter!",
	"spikes": [],
	"stones": [[Vector2(516, 500), Vector2(700, 500), Vector2(700, 526), Vector2(516, 526)], [Vector2(20, 896), Vector2(242, 896), Vector2(242, 920), Vector2(20, 920)], [Vector2(20, 769), Vector2(218, 769), Vector2(218, 793), Vector2(20, 793)], [Vector2(119, 587), Vector2(187, 587), Vector2(187, 603), Vector2(119, 603)]],
	"switches": [{
	"door": Rect2(218, 769, 24, 127),
	"pos": Vector2(153, 569)
	}],
	"clouds": [Rect2(26, 1010, 408, 230)]
	},
	# 482 (Kandidat 26: door, Roboter Versuch 7)
	{
	"dough": [Rect2(20, 300, 680, 940)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(273, 644),
	"r": 30.0
	}, {
	"pos": Vector2(464, 763),
	"r": 35.0
	}, {
	"pos": Vector2(126, 848),
	"r": 36.0
	}, {
	"pos": Vector2(401, 1106),
	"r": 36.0
	}],
	"hero": {
	"pos": Vector2(135, 270),
	"r": 36.0
	},
	"hint": "Drück den Schalter!",
	"lasers": [{
	"a": Vector2(32, 469),
	"b": Vector2(688, 469),
	"off": 1.4,
	"on": 1.9,
	"phase": 0.18
	}],
	"spikes": [{
	"pos": Vector2(251, 1041),
	"r": 16.0
	}],
	"stones": [[Vector2(20, 896), Vector2(256, 896), Vector2(256, 920), Vector2(20, 920)], [Vector2(20, 739), Vector2(232, 739), Vector2(232, 763), Vector2(20, 763)], [Vector2(558, 907), Vector2(626, 907), Vector2(626, 923), Vector2(558, 923)]],
	"switches": [{
	"door": Rect2(232, 739, 24, 157),
	"pos": Vector2(592, 889)
	}]
	},
	# 483 (Kandidat 233: ice, ice, Roboter Versuch 8)
	{
	"dough": [Rect2(20, 300, 680, 940)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(608, 456),
	"r": 25.0
	}, {
	"pos": Vector2(134, 758),
	"r": 26.0
	}, {
	"pos": Vector2(149, 1062),
	"r": 33.0
	}, {
	"pos": Vector2(510, 1038),
	"r": 32.0
	}],
	"hero": {
	"pos": Vector2(309, 270),
	"r": 36.0
	},
	"hint": "Rutsch übers Eis!",
	"ice": [[Vector2(395, 502), Vector2(700, 502), Vector2(700, 524), Vector2(395, 524)], [Vector2(20, 1108), Vector2(451, 1108), Vector2(451, 1130), Vector2(20, 1130)]],
	"spikes": [{
	"pos": Vector2(350, 572),
	"r": 16.0
	}, {
	"pos": Vector2(496, 1178),
	"r": 16.0
	}, {
	"pos": Vector2(423, 859),
	"r": 16.0
	}],
	"stones": [[Vector2(20, 808), Vector2(248, 808), Vector2(248, 834), Vector2(20, 834)]]
	},
	# 484 (Kandidat 235: door, Roboter Versuch 7)
	{
	"bees": [{
	"pos": Vector2(214, 853),
	"speed": 76.0
	}],
	"dough": [Rect2(20, 300, 680, 940)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(537, 499),
	"r": 28.0
	}, {
	"pos": Vector2(597, 741),
	"r": 30.0
	}, {
	"pos": Vector2(300, 1051),
	"r": 31.0
	}, {
	"pos": Vector2(113, 1192),
	"r": 40.0
	}],
	"hero": {
	"pos": Vector2(469, 270),
	"r": 36.0
	},
	"hint": "Erst der Schalter!",
	"spikes": [{
	"pos": Vector2(319, 435),
	"r": 16.0
	}, {
	"pos": Vector2(321, 670),
	"r": 16.0
	}],
	"stones": [[Vector2(418, 549), Vector2(656, 549), Vector2(656, 575), Vector2(418, 575)], [Vector2(494, 791), Vector2(700, 791), Vector2(700, 817), Vector2(494, 817)], [Vector2(20, 1081), Vector2(207, 1081), Vector2(207, 1105), Vector2(20, 1105)], [Vector2(393, 811), Vector2(461, 811), Vector2(461, 827), Vector2(393, 827)]],
	"switches": [{
	"door": Rect2(207, 1081, 24, 159),
	"pos": Vector2(427, 793)
	}]
	},
	# 485 (Kandidat 53: cloud, Roboter Versuch 8)
	{
	"dough": [Rect2(20, 300, 680, 434), Rect2(20, 920, 680, 320), Rect2(20, 734, 9, 186), Rect2(431, 734, 269, 186)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(624, 410),
	"r": 23.0
	}, {
	"pos": Vector2(458, 700),
	"r": 26.0
	}, {
	"pos": Vector2(184, 870),
	"r": 35.0
	}, {
	"pos": Vector2(198, 969),
	"r": 34.0
	}],
	"hero": {
	"pos": Vector2(311, 270),
	"r": 36.0
	},
	"hint": "Ab in die Wolke!",
	"spikes": [{
	"pos": Vector2(363, 1089),
	"r": 16.0
	}],
	"stones": [],
	"clouds": [Rect2(29, 734, 402, 186)]
	},
	# 486 (Kandidat 59: door, magnet, Roboter Versuch 7)
	{
	"dough": [Rect2(20, 300, 680, 940)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(135, 548),
	"r": 28.0
	}, {
	"pos": Vector2(275, 818),
	"r": 27.0
	}, {
	"pos": Vector2(393, 835),
	"r": 32.0
	}, {
	"pos": Vector2(477, 854),
	"r": 36.0
	}, {
	"pos": Vector2(441, 1092),
	"r": 42.0
	}],
	"hero": {
	"pos": Vector2(504, 270),
	"r": 36.0
	},
	"hint": "Schalter öffnet die Tür!",
	"magnets": [{
	"pos": Vector2(165, 778),
	"r": 211.0,
	"strength": 562.0
	}],
	"spikes": [{
	"pos": Vector2(162, 1155),
	"r": 16.0
	}],
	"stones": [[Vector2(20, 596), Vector2(274, 596), Vector2(274, 620), Vector2(20, 620)], [Vector2(20, 452), Vector2(250, 452), Vector2(250, 476), Vector2(20, 476)], [Vector2(313, 1142), Vector2(569, 1142), Vector2(569, 1168), Vector2(313, 1168)], [Vector2(212, 955), Vector2(280, 955), Vector2(280, 971), Vector2(212, 971)]],
	"switches": [{
	"door": Rect2(250, 452, 24, 144),
	"pos": Vector2(246, 937)
	}]
	},
	# 487 (Kandidat 179: door, Roboter Versuch 7)
	{
	"dough": [Rect2(20, 300, 680, 940)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(114, 490),
	"r": 24.0
	}, {
	"pos": Vector2(595, 458),
	"r": 29.0
	}, {
	"pos": Vector2(551, 651),
	"r": 34.0
	}, {
	"pos": Vector2(615, 848),
	"r": 40.0
	}, {
	"pos": Vector2(150, 1124),
	"r": 42.0
	}],
	"hero": {
	"pos": Vector2(223, 270),
	"r": 36.0
	},
	"hint": "Erst der Schalter!",
	"spikes": [{
	"pos": Vector2(301, 1060),
	"r": 16.0
	}, {
	"pos": Vector2(403, 1170),
	"r": 16.0
	}],
	"stones": [[Vector2(20, 540), Vector2(208, 540), Vector2(208, 566), Vector2(20, 566)], [Vector2(530, 896), Vector2(724, 896), Vector2(724, 920), Vector2(530, 920)], [Vector2(530, 736), Vector2(700, 736), Vector2(700, 760), Vector2(530, 760)], [Vector2(57, 1020), Vector2(125, 1020), Vector2(125, 1036), Vector2(57, 1036)]],
	"switches": [{
	"door": Rect2(506, 736, 24, 160),
	"pos": Vector2(91, 1002)
	}]
	},
	# 488 (Kandidat 237: door, magnet, Roboter Versuch 6)
	{
	"dough": [Rect2(20, 300, 680, 940)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(584, 439),
	"r": 28.0
	}, {
	"pos": Vector2(612, 848),
	"r": 27.0
	}, {
	"pos": Vector2(442, 1093),
	"r": 33.0
	}, {
	"pos": Vector2(82, 1172),
	"r": 37.0
	}],
	"hero": {
	"pos": Vector2(264, 270),
	"r": 36.0
	},
	"hint": "Schalter öffnet die Tür!",
	"magnets": [{
	"pos": Vector2(552, 1053),
	"r": 221.0,
	"strength": 595.0
	}],
	"spikes": [{
	"pos": Vector2(108, 487),
	"r": 16.0
	}, {
	"pos": Vector2(152, 1067),
	"r": 16.0
	}, {
	"pos": Vector2(107, 820),
	"r": 16.0
	}, {
	"pos": Vector2(253, 531),
	"r": 16.0
	}],
	"stones": [[Vector2(468, 489), Vector2(700, 489), Vector2(700, 515), Vector2(468, 515)], [Vector2(525, 896), Vector2(724, 896), Vector2(724, 920), Vector2(525, 920)], [Vector2(525, 747), Vector2(700, 747), Vector2(700, 771), Vector2(525, 771)], [Vector2(237, 828), Vector2(305, 828), Vector2(305, 844), Vector2(237, 844)]],
	"switches": [{
	"door": Rect2(501, 747, 24, 149),
	"pos": Vector2(271, 810)
	}]
	},
	# 489 (Kandidat 136: door, ice, Roboter Versuch 8)
	{
	"bees": [{
	"pos": Vector2(363, 498),
	"speed": 76.0
	}],
	"dough": [Rect2(20, 300, 680, 940)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(590, 848),
	"r": 25.0
	}, {
	"pos": Vector2(105, 972),
	"r": 33.0
	}, {
	"pos": Vector2(637, 1004),
	"r": 33.0
	}, {
	"pos": Vector2(399, 1175),
	"r": 41.0
	}],
	"hero": {
	"pos": Vector2(381, 270),
	"r": 36.0
	},
	"hint": "Drück den Schalter!",
	"ice": [[Vector2(24, 992), Vector2(323, 1136), Vector2(335, 1113), Vector2(36, 968)]],
	"spikes": [{
	"pos": Vector2(483, 1074),
	"r": 16.0
	}],
	"stones": [[Vector2(480, 896), Vector2(724, 896), Vector2(724, 920), Vector2(480, 920)], [Vector2(480, 733), Vector2(700, 733), Vector2(700, 757), Vector2(480, 757)], [Vector2(257, 684), Vector2(325, 684), Vector2(325, 700), Vector2(257, 700)]],
	"switches": [{
	"door": Rect2(456, 733, 24, 163),
	"pos": Vector2(291, 666)
	}]
	},
	# 490 (Kandidat 213: ice, ice, Roboter Versuch 8)
	{
	"dough": [Rect2(20, 300, 680, 940)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(459, 691),
	"r": 28.0
	}, {
	"pos": Vector2(374, 706),
	"r": 34.0
	}, {
	"pos": Vector2(114, 797),
	"r": 37.0
	}, {
	"pos": Vector2(601, 1115),
	"r": 41.0
	}],
	"hero": {
	"pos": Vector2(254, 270),
	"r": 36.0
	},
	"hint": "Rutsch übers Eis!",
	"ice": [[Vector2(20, 843), Vector2(333, 843), Vector2(333, 865), Vector2(20, 865)], [Vector2(369, 1161), Vector2(700, 1161), Vector2(700, 1183), Vector2(369, 1183)]],
	"lasers": [{
	"a": Vector2(32, 403),
	"b": Vector2(688, 403),
	"off": 1.3,
	"on": 1.2,
	"phase": 1.73
	}],
	"spikes": [{
	"pos": Vector2(378, 913),
	"r": 16.0
	}, {
	"pos": Vector2(427, 557),
	"r": 16.0
	}, {
	"pos": Vector2(525, 833),
	"r": 16.0
	}],
	"stones": []
	},
	# 491 (Kandidat 221: ice, cloud, Roboter Versuch 7)
	{
	"dough": [Rect2(20, 300, 680, 431), Rect2(20, 920, 680, 320), Rect2(20, 731, 176, 189), Rect2(609, 731, 91, 189)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(626, 397),
	"r": 29.0
	}, {
	"pos": Vector2(363, 614),
	"r": 30.0
	}, {
	"pos": Vector2(473, 870),
	"r": 30.0
	}, {
	"pos": Vector2(124, 761),
	"r": 36.0
	}, {
	"pos": Vector2(155, 983),
	"r": 38.0
	}, {
	"pos": Vector2(618, 1027),
	"r": 51.0
	}],
	"hero": {
	"pos": Vector2(573, 270),
	"r": 36.0
	},
	"hint": "In der Wolke schwebst du!",
	"ice": [[Vector2(683, 389), Vector2(426, 553), Vector2(440, 574), Vector2(697, 411)]],
	"spikes": [{
	"pos": Vector2(274, 1133),
	"r": 16.0
	}, {
	"pos": Vector2(242, 550),
	"r": 16.0
	}],
	"stones": [],
	"clouds": [Rect2(196, 731, 413, 189)]
	},
	# 492 (Kandidat 54: door, door, Roboter Versuch 7)
	{
	"dough": [Rect2(20, 300, 680, 940)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(587, 548),
	"r": 28.0
	}, {
	"pos": Vector2(356, 558),
	"r": 27.0
	}, {
	"pos": Vector2(337, 672),
	"r": 33.0
	}, {
	"pos": Vector2(597, 848),
	"r": 38.0
	}, {
	"pos": Vector2(90, 1003),
	"r": 47.0
	}, {
	"pos": Vector2(208, 1116),
	"r": 42.0
	}],
	"hero": {
	"pos": Vector2(360, 270),
	"r": 36.0
	},
	"hint": "Erst der Schalter!",
	"stones": [[Vector2(473, 596), Vector2(724, 596), Vector2(724, 620), Vector2(473, 620)], [Vector2(473, 455), Vector2(700, 455), Vector2(700, 479), Vector2(473, 479)], [Vector2(493, 896), Vector2(724, 896), Vector2(724, 920), Vector2(493, 920)], [Vector2(493, 751), Vector2(700, 751), Vector2(700, 775), Vector2(493, 775)], [Vector2(93, 1166), Vector2(324, 1166), Vector2(324, 1192), Vector2(93, 1192)], [Vector2(175, 802), Vector2(243, 802), Vector2(243, 818), Vector2(175, 818)], [Vector2(432, 1112), Vector2(500, 1112), Vector2(500, 1128), Vector2(432, 1128)]],
	"switches": [{
	"door": Rect2(449, 455, 24, 141),
	"pos": Vector2(209, 784)
	}, {
	"door": Rect2(469, 751, 24, 145),
	"pos": Vector2(466, 1094)
	}]
	},
	# 493 (Kandidat 229: cloud, Roboter Versuch 8)
	{
	"bees": [{
	"pos": Vector2(464, 985),
	"speed": 77.0
	}],
	"dough": [Rect2(20, 300, 680, 363), Rect2(20, 920, 680, 320), Rect2(20, 663, 133, 257), Rect2(450, 663, 250, 257)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(619, 503),
	"r": 28.0
	}, {
	"pos": Vector2(157, 521),
	"r": 33.0
	}, {
	"pos": Vector2(571, 776),
	"r": 31.0
	}, {
	"pos": Vector2(233, 870),
	"r": 34.0
	}, {
	"pos": Vector2(455, 1150),
	"r": 37.0
	}],
	"hero": {
	"pos": Vector2(242, 270),
	"r": 36.0
	},
	"hint": "Ab in die Wolke!",
	"spikes": [{
	"pos": Vector2(439, 428),
	"r": 16.0
	}],
	"stones": [[Vector2(20, 571), Vector2(293, 571), Vector2(293, 597), Vector2(20, 597)], [Vector2(539, 553), Vector2(700, 553), Vector2(700, 579), Vector2(539, 579)]],
	"clouds": [Rect2(153, 663, 297, 257)]
	},
	# 494 (Kandidat 60: ice, door, Roboter Versuch 8)
	{
	"dough": [Rect2(20, 300, 680, 940)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(534, 487),
	"r": 24.0
	}, {
	"pos": Vector2(135, 468),
	"r": 26.0
	}, {
	"pos": Vector2(611, 848),
	"r": 36.0
	}, {
	"pos": Vector2(359, 985),
	"r": 37.0
	}, {
	"pos": Vector2(286, 1156),
	"r": 37.0
	}, {
	"pos": Vector2(576, 1100),
	"r": 41.0
	}],
	"hero": {
	"pos": Vector2(294, 270),
	"r": 36.0
	},
	"hint": "Erst der Schalter!",
	"ice": [[Vector2(20, 514), Vector2(402, 514), Vector2(402, 536), Vector2(20, 536)]],
	"spikes": [{
	"pos": Vector2(447, 584),
	"r": 16.0
	}],
	"stones": [[Vector2(522, 896), Vector2(724, 896), Vector2(724, 920), Vector2(522, 920)], [Vector2(522, 751), Vector2(700, 751), Vector2(700, 775), Vector2(522, 775)], [Vector2(218, 910), Vector2(286, 910), Vector2(286, 926), Vector2(218, 926)]],
	"switches": [{
	"door": Rect2(498, 751, 24, 145),
	"pos": Vector2(252, 892)
	}]
	},
	# 495 (Kandidat 259: cloud, magnet, Roboter Versuch 7)
	{
	"dough": [Rect2(20, 300, 680, 119), Rect2(20, 620, 680, 620), Rect2(20, 419, 162, 201), Rect2(588, 419, 112, 201)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(284, 570),
	"r": 29.0
	}, {
	"pos": Vector2(281, 678),
	"r": 30.0
	}, {
	"pos": Vector2(420, 731),
	"r": 34.0
	}, {
	"pos": Vector2(147, 816),
	"r": 40.0
	}, {
	"pos": Vector2(464, 1112),
	"r": 38.0
	}],
	"hero": {
	"pos": Vector2(461, 270),
	"r": 36.0
	},
	"hint": "Vorsicht, Magnet!",
	"lasers": [{
	"a": Vector2(32, 430),
	"b": Vector2(688, 430),
	"off": 1.5,
	"on": 1.8,
	"phase": 0.55
	}],
	"magnets": [{
	"pos": Vector2(574, 1072),
	"r": 214.0,
	"strength": 733.0
	}],
	"spikes": [{
	"pos": Vector2(385, 602),
	"r": 16.0
	}, {
	"pos": Vector2(591, 825),
	"r": 16.0
	}],
	"stones": [],
	"clouds": [Rect2(182, 419, 406, 201)]
	},
	# 496 (Kandidat 287: ice, Roboter Versuch 8)
	{
	"dough": [Rect2(20, 300, 680, 940)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(83, 590),
	"r": 27.0
	}, {
	"pos": Vector2(463, 717),
	"r": 33.0
	}, {
	"pos": Vector2(99, 974),
	"r": 36.0
	}, {
	"pos": Vector2(375, 1183),
	"r": 34.0
	}],
	"hero": {
	"pos": Vector2(402, 270),
	"r": 36.0
	},
	"hint": "Rutsch übers Eis!",
	"ice": [[Vector2(24, 991), Vector2(298, 1144), Vector2(311, 1122), Vector2(36, 969)]],
	"spikes": [{
	"pos": Vector2(148, 388),
	"r": 16.0
	}, {
	"pos": Vector2(426, 469),
	"r": 16.0
	}, {
	"pos": Vector2(592, 426),
	"r": 16.0
	}, {
	"pos": Vector2(142, 864),
	"r": 16.0
	}, {
	"pos": Vector2(599, 1058),
	"r": 16.0
	}, {
	"pos": Vector2(414, 1136),
	"r": 16.0
	}],
	"stones": [[Vector2(353, 767), Vector2(574, 767), Vector2(574, 793), Vector2(353, 793)]]
	},
	# 497 (Kandidat 29: door, cloud, Roboter Versuch 7)
	{
	"dough": [Rect2(20, 300, 680, 442), Rect2(20, 920, 680, 320), Rect2(20, 742, 156, 178), Rect2(496, 742, 204, 178)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(390, 435),
	"r": 27.0
	}, {
	"pos": Vector2(128, 548),
	"r": 28.0
	}, {
	"pos": Vector2(370, 529),
	"r": 29.0
	}, {
	"pos": Vector2(576, 680),
	"r": 41.0
	}, {
	"pos": Vector2(284, 870),
	"r": 37.0
	}, {
	"pos": Vector2(432, 1071),
	"r": 50.0
	}],
	"hero": {
	"pos": Vector2(573, 270),
	"r": 36.0
	},
	"hint": "Erst der Schalter!",
	"spikes": [{
	"pos": Vector2(590, 1150),
	"r": 16.0
	}],
	"stones": [[Vector2(20, 596), Vector2(260, 596), Vector2(260, 620), Vector2(20, 620)], [Vector2(20, 468), Vector2(236, 468), Vector2(236, 492), Vector2(20, 492)], [Vector2(221, 984), Vector2(289, 984), Vector2(289, 1000), Vector2(221, 1000)]],
	"switches": [{
	"door": Rect2(236, 468, 24, 128),
	"pos": Vector2(255, 966)
	}],
	"clouds": [Rect2(176, 742, 320, 178)]
	},
	# 498 (Kandidat 102: magnet, cloud, Roboter Versuch 8)
	{
	"dough": [Rect2(20, 300, 680, 414), Rect2(20, 920, 680, 320), Rect2(20, 714, 114, 206), Rect2(396, 714, 304, 206)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(435, 472),
	"r": 24.0
	}, {
	"pos": Vector2(390, 644),
	"r": 28.0
	}, {
	"pos": Vector2(609, 830),
	"r": 36.0
	}, {
	"pos": Vector2(138, 990),
	"r": 33.0
	}, {
	"pos": Vector2(230, 870),
	"r": 44.0
	}, {
	"pos": Vector2(593, 1096),
	"r": 45.0
	}],
	"hero": {
	"pos": Vector2(247, 270),
	"r": 36.0
	},
	"hint": "Vorsicht, Magnet!",
	"magnets": [{
	"pos": Vector2(545, 432),
	"r": 238.0,
	"strength": 611.0
	}],
	"spikes": [{
	"pos": Vector2(212, 1111),
	"r": 16.0
	}],
	"stones": [[Vector2(485, 1146), Vector2(700, 1146), Vector2(700, 1172), Vector2(485, 1172)]],
	"clouds": [Rect2(134, 714, 262, 206)]
	},
	# 499 (Kandidat 197: magnet, door, Roboter Versuch 8)
	{
	"bees": [{
	"pos": Vector2(379, 793),
	"speed": 89.0
	}],
	"dough": [Rect2(20, 300, 680, 940)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(408, 573),
	"r": 24.0
	}, {
	"pos": Vector2(208, 543),
	"r": 27.0
	}, {
	"pos": Vector2(206, 788),
	"r": 30.0
	}, {
	"pos": Vector2(567, 827),
	"r": 38.0
	}, {
	"pos": Vector2(594, 943),
	"r": 44.0
	}, {
	"pos": Vector2(112, 1192),
	"r": 40.0
	}],
	"hero": {
	"pos": Vector2(413, 270),
	"r": 36.0
	},
	"hint": "Erst der Schalter!",
	"magnets": [{
	"pos": Vector2(98, 503),
	"r": 237.0,
	"strength": 628.0
	}],
	"spikes": [{
	"pos": Vector2(361, 448),
	"r": 16.0
	}],
	"stones": [[Vector2(20, 1053), Vector2(204, 1053), Vector2(204, 1077), Vector2(20, 1077)], [Vector2(99, 657), Vector2(167, 657), Vector2(167, 673), Vector2(99, 673)]],
	"switches": [{
	"door": Rect2(204, 1053, 24, 187),
	"pos": Vector2(133, 639)
	}]
	},
	# 500 (Kandidat 260: cloud, door, Roboter Versuch 7)
	{
	"dough": [Rect2(20, 300, 680, 421), Rect2(20, 920, 680, 320), Rect2(20, 721, 40, 199), Rect2(494, 721, 206, 199)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(436, 475),
	"r": 29.0
	}, {
	"pos": Vector2(309, 667),
	"r": 34.0
	}, {
	"pos": Vector2(308, 870),
	"r": 34.0
	}, {
	"pos": Vector2(122, 1192),
	"r": 36.0
	}],
	"hero": {
	"pos": Vector2(175, 270),
	"r": 36.0
	},
	"hint": "Drück den Schalter!",
	"spikes": [{
	"pos": Vector2(555, 418),
	"r": 16.0
	}, {
	"pos": Vector2(109, 534),
	"r": 16.0
	}, {
	"pos": Vector2(587, 830),
	"r": 16.0
	}, {
	"pos": Vector2(200, 782),
	"r": 16.0
	}],
	"stones": [[Vector2(344, 525), Vector2(527, 525), Vector2(527, 551), Vector2(344, 551)], [Vector2(20, 1086), Vector2(225, 1086), Vector2(225, 1110), Vector2(20, 1110)], [Vector2(586, 1150), Vector2(654, 1150), Vector2(654, 1166), Vector2(586, 1166)]],
	"switches": [{
	"door": Rect2(225, 1086, 24, 154),
	"pos": Vector2(620, 1132)
	}],
	"clouds": [Rect2(60, 721, 434, 199)]
	},
]
