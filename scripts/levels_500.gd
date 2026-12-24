extends RefCounted
## Levels 401-500: neue Elemente (Eis, Magnet, Schalter mit Tuer, Maschinen).
## Erzeugt mit tools/levelgen6.gd und vom Loesbarkeits-Roboter geprueft:
## Jedes Level hier hat er mindestens einmal geschafft. Nicht von Hand aendern.
## Die Levels mit Wolke sind seit 24.12.2026 ersetzt durch Kandidaten mit
## Maschinen (LEVELGEN_SEED=170000), aehnlich schwer.

const ALL := [
	# 401 (Kandidat 9: belt, cannon, Roboter Versuch 1, ersetzt Wolke)
	{
	"belts": [{
	"a": Vector2(478, 482),
	"b": Vector2(166, 482),
	"speed": 163.0
	}],
	"cannons": [{
	"angle": 65.0,
	"pos": Vector2(86, 1189),
	"power": 1156.0
	}],
	"dough": [Rect2(20, 300, 680, 64), Rect2(20, 610, 680, 326), Rect2(20, 1232, 680, 8), Rect2(650, 908, 50, 352), Rect2(20, 482, 24, 156), Rect2(154, 482, 546, 156), Rect2(20, 336, 24, 174), Rect2(508, 336, 192, 174)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(99, 564),
	"r": 29.0
	}, {
	"pos": Vector2(141, 741),
	"r": 31.0
	}, {
	"pos": Vector2(364, 773),
	"r": 34.0
	}, {
	"pos": Vector2(540, 1067),
	"r": 35.0
	}],
	"hero": {
	"pos": Vector2(577, 270),
	"r": 36.0
	},
	"hint": "Ab in die Kanone!",
	"spikes": [],
	"stones": [[Vector2(41, 791), Vector2(241, 791), Vector2(241, 817), Vector2(41, 817)], [Vector2(226, 823), Vector2(502, 823), Vector2(502, 849), Vector2(226, 849)], [Vector2(40, 1230), Vector2(132, 1230), Vector2(132, 1248), Vector2(40, 1248)], [Vector2(650, 1099), Vector2(500, 1109), Vector2(500, 1127), Vector2(650, 1117)], [Vector2(500, 969), Vector2(650, 969), Vector2(650, 987), Vector2(500, 987)], [Vector2(530, 1188), Vector2(126, 1230), Vector2(126, 1248), Vector2(530, 1248)]]
	},
	# 402 (Kandidat 25: belt, Roboter Versuch 1, ersetzt Wolke)
	{
	"belts": [{
	"a": Vector2(185, 761),
	"b": Vector2(556, 761),
	"speed": 155.0
	}],
	"dough": [Rect2(20, 300, 680, 343), Rect2(20, 910, 680, 330), Rect2(20, 761, 548, 177), Rect2(678, 761, 22, 177), Rect2(20, 615, 135, 174), Rect2(678, 615, 22, 174)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(524, 536),
	"r": 25.0
	}, {
	"pos": Vector2(623, 864),
	"r": 27.0
	}, {
	"pos": Vector2(223, 1010),
	"r": 34.0
	}, {
	"pos": Vector2(606, 1128),
	"r": 36.0
	}, {
	"pos": Vector2(319, 1112),
	"r": 45.0
	}],
	"hero": {
	"pos": Vector2(234, 270),
	"r": 36.0
	},
	"hint": "Ab aufs Förderband!",
	"spikes": [{
	"pos": Vector2(314, 576),
	"r": 16.0
	}],
	"stones": [[Vector2(512, 1178), Vector2(700, 1178), Vector2(700, 1204), Vector2(512, 1204)]]
	},
	# 403 (Kandidat 57: belt, magnet, Roboter Versuch 1, ersetzt Wolke)
	{
	"belts": [{
	"a": Vector2(145, 480),
	"b": Vector2(544, 480),
	"speed": 166.0
	}],
	"dough": [Rect2(20, 300, 680, 62), Rect2(20, 610, 680, 630), Rect2(20, 480, 536, 158), Rect2(666, 480, 34, 158), Rect2(20, 334, 95, 174), Rect2(666, 334, 34, 174)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(611, 564),
	"r": 29.0
	}, {
	"pos": Vector2(172, 640),
	"r": 30.0
	}, {
	"pos": Vector2(152, 1025),
	"r": 31.0
	}, {
	"pos": Vector2(469, 1163),
	"r": 36.0
	}],
	"hero": {
	"pos": Vector2(133, 270),
	"r": 36.0
	},
	"hint": "Ab aufs Förderband!",
	"magnets": [{
	"pos": Vector2(579, 1123),
	"r": 213.0,
	"strength": 650.0
	}],
	"spikes": [{
	"pos": Vector2(569, 820),
	"r": 16.0
	}],
	"stones": []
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
	# 406 (Kandidat 61: lift, Roboter Versuch 2, ersetzt Wolke)
	{
	"bees": [{
	"pos": Vector2(189, 984),
	"speed": 92.0
	}],
	"dough": [Rect2(20, 300, 680, 57), Rect2(20, 920, 680, 320), Rect2(20, 329, 507, 58), Rect2(20, 523, 507, 425), Rect2(20, 359, 358, 192), Rect2(689, 329, 11, 619)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(410, 461),
	"r": 26.0
	}, {
	"pos": Vector2(424, 1104),
	"r": 30.0
	}, {
	"pos": Vector2(404, 1027),
	"r": 31.0
	}, {
	"pos": Vector2(552, 1114),
	"r": 37.0
	}, {
	"pos": Vector2(322, 1158),
	"r": 45.0
	}],
	"hero": {
	"pos": Vector2(193, 270),
	"r": 36.0
	},
	"hint": "Fahr mit dem Aufzug!",
	"lifts": [{
	"bottom": 912.0,
	"dir": -1,
	"phase": 0.96,
	"top": 507.0,
	"w": 150.0,
	"x": 608.0
	}],
	"stones": [[Vector2(511, 335), Vector2(705, 335), Vector2(705, 357), Vector2(511, 357)], [Vector2(358, 369), Vector2(527, 369), Vector2(527, 387), Vector2(358, 387)], [Vector2(358, 369), Vector2(378, 369), Vector2(378, 537), Vector2(358, 537)], [Vector2(527, 503), Vector2(378, 490), Vector2(378, 512), Vector2(527, 525)], [Vector2(438, 498), Vector2(448, 478), Vector2(458, 498)], [Vector2(525, 920), Vector2(691, 920), Vector2(691, 938), Vector2(525, 938)]]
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
	# 408 (Kandidat 174: ice, belt, Roboter Versuch 1, ersetzt Wolke)
	{
	"belts": [{
	"a": Vector2(153, 757),
	"b": Vector2(567, 757),
	"speed": 196.0
	}],
	"dough": [Rect2(20, 300, 680, 339), Rect2(20, 910, 680, 330), Rect2(20, 757, 559, 181), Rect2(689, 757, 11, 181), Rect2(20, 611, 103, 174), Rect2(690, 611, 10, 174)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(586, 446),
	"r": 30.0
	}, {
	"pos": Vector2(164, 386),
	"r": 28.0
	}, {
	"pos": Vector2(220, 494),
	"r": 33.0
	}, {
	"pos": Vector2(634, 864),
	"r": 34.0
	}, {
	"pos": Vector2(328, 1005),
	"r": 39.0
	}],
	"hero": {
	"pos": Vector2(402, 270),
	"r": 36.0
	},
	"hint": "Ab aufs Förderband!",
	"ice": [[Vector2(320, 492), Vector2(700, 492), Vector2(700, 514), Vector2(320, 514)]],
	"lasers": [{
	"a": Vector2(32, 1134),
	"b": Vector2(688, 1134),
	"off": 1.6,
	"on": 1.5,
	"phase": 0.81
	}],
	"spikes": [],
	"stones": []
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
	# 410 (Kandidat 189: cannon, Roboter Versuch 3, ersetzt Wolke)
	{
	"cannons": [{
	"angle": 65.0,
	"pos": Vector2(86, 569),
	"power": 1024.0
	}],
	"dough": [Rect2(20, 300, 680, 56), Rect2(20, 612, 680, 628), Rect2(593, 328, 107, 312)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(483, 468),
	"r": 24.0
	}, {
	"pos": Vector2(587, 798),
	"r": 30.0
	}, {
	"pos": Vector2(145, 926),
	"r": 33.0
	}, {
	"pos": Vector2(531, 1033),
	"r": 35.0
	}, {
	"pos": Vector2(143, 1147),
	"r": 37.0
	}],
	"hero": {
	"pos": Vector2(131, 270),
	"r": 36.0
	},
	"hint": "Bumm! Flieg zur Kugel!",
	"spikes": [],
	"stones": [[Vector2(40, 610), Vector2(132, 610), Vector2(132, 628), Vector2(40, 628)], [Vector2(593, 500), Vector2(443, 510), Vector2(443, 528), Vector2(593, 518)], [Vector2(443, 370), Vector2(593, 370), Vector2(593, 388), Vector2(443, 388)], [Vector2(473, 570), Vector2(126, 610), Vector2(126, 628), Vector2(473, 628)], [Vector2(474, 848), Vector2(700, 848), Vector2(700, 874), Vector2(474, 874)], [Vector2(447, 1083), Vector2(615, 1083), Vector2(615, 1109), Vector2(447, 1109)]]
	},
	# 411 (Kandidat 23: lift, Roboter Versuch 2, ersetzt Wolke)
	{
	"dough": [Rect2(20, 300, 680, 79), Rect2(20, 920, 680, 320), Rect2(20, 351, 17, 597), Rect2(199, 351, 501, 58), Rect2(199, 545, 501, 403), Rect2(339, 381, 361, 192)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(307, 484),
	"r": 30.0
	}, {
	"pos": Vector2(425, 431),
	"r": 33.0
	}, {
	"pos": Vector2(567, 690),
	"r": 31.0
	}, {
	"pos": Vector2(317, 665),
	"r": 38.0
	}, {
	"pos": Vector2(567, 1174),
	"r": 43.0
	}],
	"hero": {
	"pos": Vector2(264, 270),
	"r": 36.0
	},
	"hint": "Der Aufzug bringt dich hoch!",
	"lifts": [{
	"bottom": 912.0,
	"dir": 1,
	"phase": 0.41000000000000003,
	"top": 529.0,
	"w": 150.0,
	"x": 118.0
	}],
	"spikes": [{
	"pos": Vector2(561, 966),
	"r": 16.0
	}],
	"stones": [[Vector2(21, 357), Vector2(215, 357), Vector2(215, 379), Vector2(21, 379)], [Vector2(199, 391), Vector2(359, 391), Vector2(359, 409), Vector2(199, 409)], [Vector2(339, 391), Vector2(359, 391), Vector2(359, 559), Vector2(339, 559)], [Vector2(199, 525), Vector2(339, 513), Vector2(339, 535), Vector2(199, 547)], [Vector2(259, 521), Vector2(269, 501), Vector2(279, 521)], [Vector2(35, 920), Vector2(201, 920), Vector2(201, 938), Vector2(35, 938)]]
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
	# 413 (Kandidat 26: belt, lift, Roboter Versuch 1, ersetzt Wolke)
	{
	"belts": [{
	"a": Vector2(503, 466),
	"b": Vector2(144, 466),
	"speed": 167.0
	}],
	"dough": [Rect2(20, 300, 680, 48), Rect2(20, 610, 680, 22), Rect2(20, 604, 488, 58), Rect2(20, 798, 488, 442), Rect2(20, 634, 352, 192), Rect2(670, 604, 30, 636), Rect2(132, 466, 568, 166), Rect2(132, 604, 376, 34), Rect2(670, 604, 30, 34), Rect2(533, 320, 167, 174)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(404, 737),
	"r": 27.0
	}, {
	"pos": Vector2(77, 564),
	"r": 34.0
	}, {
	"pos": Vector2(351, 1105),
	"r": 30.0
	}, {
	"pos": Vector2(181, 1149),
	"r": 42.0
	}],
	"hero": {
	"pos": Vector2(423, 270),
	"r": 36.0
	},
	"hint": "Fahr mit dem Aufzug!",
	"lifts": [{
	"bottom": 1232.0,
	"dir": -1,
	"phase": 0.71,
	"top": 782.0,
	"w": 150.0,
	"x": 589.0
	}],
	"stones": [[Vector2(492, 610), Vector2(686, 610), Vector2(686, 632), Vector2(492, 632)], [Vector2(352, 644), Vector2(508, 644), Vector2(508, 662), Vector2(352, 662)], [Vector2(352, 644), Vector2(372, 644), Vector2(372, 812), Vector2(352, 812)], [Vector2(508, 778), Vector2(372, 766), Vector2(372, 788), Vector2(508, 800)], [Vector2(432, 774), Vector2(442, 754), Vector2(452, 774)]]
	},
	# 414 (Kandidat 5: seesaw, Roboter Versuch 3, ersetzt Wolke)
	{
	"dough": [Rect2(20, 300, 680, 66), Rect2(20, 614, 680, 626), Rect2(20, 338, 119, 304), Rect2(560, 338, 140, 304)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(455, 533),
	"r": 24.0
	}, {
	"pos": Vector2(228, 948),
	"r": 33.0
	}, {
	"pos": Vector2(545, 785),
	"r": 33.0
	}, {
	"pos": Vector2(167, 1134),
	"r": 34.0
	}],
	"hero": {
	"pos": Vector2(522, 270),
	"r": 36.0
	},
	"hint": "Hüpf auf die Wippe!",
	"seesaws": [{
	"angle": 20.0,
	"h": 70.0,
	"len": 311.0,
	"max": 20.0,
	"pos": Vector2(350, 544)
	}],
	"spikes": [{
	"pos": Vector2(488, 1119),
	"r": 16.0
	}],
	"stones": [[Vector2(306, 610), Vector2(394, 610), Vector2(394, 628), Vector2(306, 628)], [Vector2(413, 835), Vector2(677, 835), Vector2(677, 861), Vector2(413, 861)]]
	},
	# 415 (Kandidat 11: seesaw, ice, Roboter Versuch 2, ersetzt Wolke)
	{
	"dough": [Rect2(20, 300, 680, 346), Rect2(20, 914, 680, 326), Rect2(20, 618, 8, 324), Rect2(475, 618, 225, 324)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(572, 562),
	"r": 28.0
	}, {
	"pos": Vector2(370, 837),
	"r": 30.0
	}, {
	"pos": Vector2(594, 712),
	"r": 35.0
	}, {
	"pos": Vector2(90, 968),
	"r": 37.0
	}, {
	"pos": Vector2(340, 1157),
	"r": 45.0
	}],
	"hero": {
	"pos": Vector2(547, 270),
	"r": 36.0
	},
	"hint": "Hüpf auf die Wippe!",
	"ice": [[Vector2(24, 991), Vector2(264, 1118), Vector2(277, 1095), Vector2(36, 969)]],
	"seesaws": [{
	"angle": 20.0,
	"h": 71.0,
	"len": 337.0,
	"max": 20.0,
	"pos": Vector2(252, 843)
	}],
	"spikes": [{
	"pos": Vector2(397, 521),
	"r": 16.0
	}, {
	"pos": Vector2(97, 475),
	"r": 16.0
	}],
	"stones": [[Vector2(208, 910), Vector2(296, 910), Vector2(296, 928), Vector2(208, 928)]]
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
	# 420 (Kandidat 14: belt, magnet, cannon, Roboter Versuch 1, ersetzt Wolke)
	{
	"belts": [{
	"a": Vector2(487, 456),
	"b": Vector2(162, 456),
	"speed": 200.0
	}],
	"cannons": [{
	"angle": -55.0,
	"pos": Vector2(634, 1189),
	"power": 906.0
	}],
	"dough": [Rect2(20, 300, 680, 38), Rect2(20, 609, 680, 327), Rect2(20, 1232, 680, 8), Rect2(20, 908, 76, 352), Rect2(20, 456, 20, 181), Rect2(150, 456, 550, 181), Rect2(20, 310, 20, 174), Rect2(517, 310, 183, 174)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(95, 563),
	"r": 29.0
	}, {
	"pos": Vector2(266, 857),
	"r": 31.0
	}, {
	"pos": Vector2(206, 1062),
	"r": 37.0
	}, {
	"pos": Vector2(474, 865),
	"r": 38.0
	}],
	"hero": {
	"pos": Vector2(176, 270),
	"r": 36.0
	},
	"hint": "Bumm! Flieg zur Kugel!",
	"magnets": [{
	"pos": Vector2(584, 825),
	"r": 234.0,
	"strength": 650.0
	}],
	"stones": [[Vector2(588, 1230), Vector2(680, 1230), Vector2(680, 1248), Vector2(588, 1248)], [Vector2(96, 1094), Vector2(246, 1104), Vector2(246, 1122), Vector2(96, 1112)], [Vector2(96, 964), Vector2(246, 964), Vector2(246, 982), Vector2(96, 982)], [Vector2(216, 1178), Vector2(594, 1230), Vector2(594, 1248), Vector2(216, 1248)]]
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
	# 423 (Kandidat 15: door, seesaw, Roboter Versuch 2, ersetzt Wolke)
	{
	"dough": [Rect2(20, 300, 680, 346), Rect2(20, 914, 680, 326), Rect2(20, 618, 71, 324), Rect2(495, 618, 205, 324)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(599, 548),
	"r": 26.0
	}, {
	"pos": Vector2(314, 541),
	"r": 32.0
	}, {
	"pos": Vector2(196, 831),
	"r": 30.0
	}, {
	"pos": Vector2(117, 1021),
	"r": 33.0
	}, {
	"pos": Vector2(598, 1084),
	"r": 39.0
	}],
	"hero": {
	"pos": Vector2(442, 270),
	"r": 36.0
	},
	"hint": "Hüpf auf die Wippe!",
	"seesaws": [{
	"angle": -20.0,
	"h": 69.0,
	"len": 294.0,
	"max": 20.0,
	"pos": Vector2(293, 845)
	}],
	"spikes": [],
	"stones": [[Vector2(498, 596), Vector2(724, 596), Vector2(724, 620), Vector2(498, 620)], [Vector2(498, 447), Vector2(700, 447), Vector2(700, 471), Vector2(498, 471)], [Vector2(249, 910), Vector2(337, 910), Vector2(337, 928), Vector2(249, 928)], [Vector2(497, 1134), Vector2(700, 1134), Vector2(700, 1160), Vector2(497, 1160)], [Vector2(20, 1071), Vector2(214, 1071), Vector2(214, 1097), Vector2(20, 1097)], [Vector2(270, 1105), Vector2(338, 1105), Vector2(338, 1121), Vector2(270, 1121)]],
	"switches": [{
	"door": Rect2(474, 447, 24, 149),
	"pos": Vector2(304, 1087)
	}]
	},
	# 424 (Kandidat 42: magnet, belt, Roboter Versuch 1, ersetzt Wolke)
	{
	"belts": [{
	"a": Vector2(234, 1066),
	"b": Vector2(541, 1066),
	"speed": 187.0
	}],
	"dough": [Rect2(20, 300, 680, 648), Rect2(20, 1230, 680, 10), Rect2(20, 1066, 533, 192), Rect2(663, 1066, 37, 192), Rect2(20, 920, 184, 174), Rect2(662, 920, 38, 28), Rect2(663, 920, 37, 174)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(152, 466),
	"r": 28.0
	}, {
	"pos": Vector2(379, 696),
	"r": 34.0
	}, {
	"pos": Vector2(246, 783),
	"r": 35.0
	}, {
	"pos": Vector2(608, 1184),
	"r": 36.0
	}],
	"hero": {
	"pos": Vector2(352, 270),
	"r": 36.0
	},
	"hint": "Das Band trägt dich!",
	"magnets": [{
	"pos": Vector2(136, 743),
	"r": 215.0,
	"strength": 569.0
	}],
	"spikes": [{
	"pos": Vector2(287, 540),
	"r": 16.0
	}, {
	"pos": Vector2(503, 749),
	"r": 16.0
	}],
	"stones": []
	},
	# 425 (Kandidat 92: seesaw, door, Roboter Versuch 2, ersetzt Wolke)
	{
	"dough": [Rect2(20, 300, 680, 66), Rect2(20, 614, 680, 626), Rect2(20, 338, 258, 304), Rect2(681, 338, 19, 304)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(383, 531),
	"r": 26.0
	}, {
	"pos": Vector2(567, 706),
	"r": 33.0
	}, {
	"pos": Vector2(112, 827),
	"r": 31.0
	}, {
	"pos": Vector2(297, 824),
	"r": 39.0
	}, {
	"pos": Vector2(134, 1192),
	"r": 41.0
	}],
	"hero": {
	"pos": Vector2(143, 270),
	"r": 36.0
	},
	"hint": "Hüpf auf die Wippe!",
	"seesaws": [{
	"angle": -20.0,
	"h": 69.0,
	"len": 293.0,
	"max": 20.0,
	"pos": Vector2(479, 545)
	}],
	"stones": [[Vector2(435, 610), Vector2(523, 610), Vector2(523, 628), Vector2(435, 628)], [Vector2(434, 756), Vector2(700, 756), Vector2(700, 782), Vector2(434, 782)], [Vector2(20, 877), Vector2(205, 877), Vector2(205, 903), Vector2(20, 903)], [Vector2(20, 1059), Vector2(249, 1059), Vector2(249, 1083), Vector2(20, 1083)], [Vector2(482, 1079), Vector2(550, 1079), Vector2(550, 1095), Vector2(482, 1095)]],
	"switches": [{
	"door": Rect2(249, 1059, 24, 181),
	"pos": Vector2(516, 1061)
	}]
	},
	# 426 (Kandidat 164: belt, Roboter Versuch 1, ersetzt Wolke)
	{
	"belts": [{
	"a": Vector2(208, 1050),
	"b": Vector2(559, 1050),
	"speed": 169.0
	}],
	"dough": [Rect2(20, 300, 680, 632), Rect2(20, 1211, 680, 29), Rect2(20, 1050, 551, 189), Rect2(681, 1050, 19, 189), Rect2(20, 904, 158, 174), Rect2(680, 904, 20, 28), Rect2(681, 904, 19, 174)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(319, 423),
	"r": 28.0
	}, {
	"pos": Vector2(589, 611),
	"r": 31.0
	}, {
	"pos": Vector2(427, 706),
	"r": 35.0
	}, {
	"pos": Vector2(626, 1165),
	"r": 39.0
	}, {
	"pos": Vector2(99, 1081),
	"r": 40.0
	}],
	"hero": {
	"pos": Vector2(198, 270),
	"r": 36.0
	},
	"hint": "Ab aufs Förderband!",
	"spikes": [{
	"pos": Vector2(547, 425),
	"r": 16.0
	}, {
	"pos": Vector2(167, 760),
	"r": 16.0
	}],
	"stones": [[Vector2(182, 473), Vector2(457, 473), Vector2(457, 499), Vector2(182, 499)], [Vector2(290, 756), Vector2(564, 756), Vector2(564, 782), Vector2(290, 782)]]
	},
	# 427 (Kandidat 244: ice, belt, Roboter Versuch 1, ersetzt Wolke)
	{
	"bees": [{
	"pos": Vector2(594, 490),
	"speed": 91.0
	}],
	"belts": [{
	"a": Vector2(541, 761),
	"b": Vector2(157, 761),
	"speed": 165.0
	}],
	"dough": [Rect2(20, 300, 680, 343), Rect2(20, 910, 680, 330), Rect2(20, 761, 15, 177), Rect2(145, 761, 555, 177), Rect2(20, 615, 15, 174), Rect2(571, 615, 129, 174)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(100, 393),
	"r": 24.0
	}, {
	"pos": Vector2(381, 596),
	"r": 30.0
	}, {
	"pos": Vector2(613, 1007),
	"r": 30.0
	}, {
	"pos": Vector2(90, 864),
	"r": 32.0
	}, {
	"pos": Vector2(329, 1130),
	"r": 42.0
	}],
	"hero": {
	"pos": Vector2(290, 270),
	"r": 36.0
	},
	"hint": "Das Band trägt dich!",
	"ice": [[Vector2(24, 412), Vector2(305, 558), Vector2(317, 535), Vector2(36, 388)]],
	"spikes": [{
	"pos": Vector2(425, 973),
	"r": 16.0
	}, {
	"pos": Vector2(596, 1172),
	"r": 16.0
	}],
	"stones": []
	},
	# 428 (Kandidat 75: seesaw, cannon, Roboter Versuch 3, ersetzt Wolke)
	{
	"cannons": [{
	"angle": -60.0,
	"pos": Vector2(634, 1189),
	"power": 937.0
	}],
	"dough": [Rect2(20, 300, 680, 66), Rect2(20, 614, 680, 322), Rect2(20, 1232, 680, 8), Rect2(20, 908, 148, 352), Rect2(20, 338, 101, 304), Rect2(513, 338, 187, 304)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(408, 530),
	"r": 27.0
	}, {
	"pos": Vector2(212, 787),
	"r": 30.0
	}, {
	"pos": Vector2(278, 1066),
	"r": 32.0
	}, {
	"pos": Vector2(86, 1070),
	"r": 38.0
	}],
	"hero": {
	"pos": Vector2(514, 270),
	"r": 36.0
	},
	"hint": "Bumm! Flieg zur Kugel!",
	"seesaws": [{
	"angle": 20.0,
	"h": 68.0,
	"len": 282.0,
	"max": 20.0,
	"pos": Vector2(317, 546)
	}],
	"stones": [[Vector2(273, 610), Vector2(361, 610), Vector2(361, 628), Vector2(273, 628)], [Vector2(78, 837), Vector2(347, 837), Vector2(347, 863), Vector2(78, 863)], [Vector2(588, 1230), Vector2(680, 1230), Vector2(680, 1248), Vector2(588, 1248)], [Vector2(168, 1098), Vector2(318, 1108), Vector2(318, 1126), Vector2(168, 1116)], [Vector2(168, 968), Vector2(318, 968), Vector2(318, 986), Vector2(168, 986)], [Vector2(288, 1184), Vector2(594, 1230), Vector2(594, 1248), Vector2(288, 1248)]]
	},
	# 429 (Kandidat 134: door, ice, cannon, Roboter Versuch 3, ersetzt Wolke)
	{
	"cannons": [{
	"angle": -65.0,
	"pos": Vector2(634, 1189),
	"power": 1319.0
	}],
	"dough": [Rect2(20, 300, 680, 636), Rect2(20, 1232, 680, 8), Rect2(20, 908, 79, 352)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(127, 548),
	"r": 27.0
	}, {
	"pos": Vector2(106, 678),
	"r": 31.0
	}, {
	"pos": Vector2(405, 899),
	"r": 32.0
	}, {
	"pos": Vector2(209, 1047),
	"r": 36.0
	}],
	"hero": {
	"pos": Vector2(331, 270),
	"r": 36.0
	},
	"hint": "Bumm! Flieg zur Kugel!",
	"ice": [[Vector2(24, 691), Vector2(328, 860), Vector2(341, 837), Vector2(36, 669)]],
	"spikes": [],
	"stones": [[Vector2(20, 596), Vector2(258, 596), Vector2(258, 620), Vector2(20, 620)], [Vector2(20, 433), Vector2(234, 433), Vector2(234, 457), Vector2(20, 457)], [Vector2(588, 1230), Vector2(680, 1230), Vector2(680, 1248), Vector2(588, 1248)], [Vector2(99, 1079), Vector2(249, 1089), Vector2(249, 1107), Vector2(99, 1097)], [Vector2(99, 949), Vector2(249, 949), Vector2(249, 967), Vector2(99, 967)], [Vector2(219, 1181), Vector2(594, 1230), Vector2(594, 1248), Vector2(219, 1248)], [Vector2(453, 687), Vector2(521, 687), Vector2(521, 703), Vector2(453, 703)]],
	"switches": [{
	"door": Rect2(234, 433, 24, 163),
	"pos": Vector2(487, 669)
	}]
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
	# 432 (Kandidat 6: belt, ice, belt, Roboter Versuch 1, ersetzt Wolke)
	{
	"belts": [{
	"a": Vector2(131, 484),
	"b": Vector2(531, 484),
	"speed": 158.0
	}, {
	"a": Vector2(496, 1043),
	"b": Vector2(162, 1043),
	"speed": 187.0
	}],
	"dough": [Rect2(20, 300, 680, 66), Rect2(20, 610, 680, 315), Rect2(20, 1206, 680, 34), Rect2(20, 1043, 20, 191), Rect2(150, 1043, 550, 191), Rect2(20, 897, 20, 174), Rect2(526, 897, 174, 174), Rect2(20, 484, 523, 154), Rect2(653, 484, 47, 154), Rect2(20, 338, 81, 174), Rect2(653, 338, 47, 174)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(598, 564),
	"r": 29.0
	}, {
	"pos": Vector2(99, 667),
	"r": 28.0
	}, {
	"pos": Vector2(374, 855),
	"r": 33.0
	}, {
	"pos": Vector2(95, 1160),
	"r": 33.0
	}],
	"hero": {
	"pos": Vector2(490, 270),
	"r": 36.0
	},
	"hint": "Ab aufs Förderband!",
	"ice": [[Vector2(25, 692), Vector2(299, 817), Vector2(309, 793), Vector2(35, 668)]],
	"stones": []
	},
	# 433 (Kandidat 82: belt, belt, Roboter Versuch 1, ersetzt Wolke)
	{
	"belts": [{
	"a": Vector2(573, 458),
	"b": Vector2(150, 458),
	"speed": 172.0
	}, {
	"a": Vector2(149, 1050),
	"b": Vector2(550, 1050),
	"speed": 174.0
	}],
	"dough": [Rect2(20, 300, 680, 40), Rect2(20, 610, 680, 322), Rect2(20, 1220, 680, 20), Rect2(20, 1050, 542, 198), Rect2(672, 1050, 28, 198), Rect2(20, 904, 99, 174), Rect2(672, 904, 28, 174), Rect2(20, 458, 8, 180), Rect2(138, 458, 562, 180), Rect2(20, 312, 8, 174), Rect2(603, 312, 97, 174)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(83, 564),
	"r": 30.0
	}, {
	"pos": Vector2(221, 775),
	"r": 30.0
	}, {
	"pos": Vector2(384, 1158),
	"r": 32.0
	}, {
	"pos": Vector2(617, 1174),
	"r": 34.0
	}],
	"hero": {
	"pos": Vector2(349, 270),
	"r": 36.0
	},
	"hint": "Das Band trägt dich!",
	"spikes": [],
	"stones": [[Vector2(112, 825), Vector2(330, 825), Vector2(330, 851), Vector2(112, 851)]]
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
	# 436 (Kandidat 148: seesaw, door, Roboter Versuch 1, ersetzt Wolke)
	{
	"dough": [Rect2(20, 300, 680, 66), Rect2(20, 614, 680, 626), Rect2(20, 338, 24, 304), Rect2(443, 338, 257, 304)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(149, 535),
	"r": 28.0
	}, {
	"pos": Vector2(469, 940),
	"r": 29.0
	}, {
	"pos": Vector2(367, 1021),
	"r": 31.0
	}, {
	"pos": Vector2(141, 832),
	"r": 39.0
	}, {
	"pos": Vector2(603, 1192),
	"r": 42.0
	}],
	"hero": {
	"pos": Vector2(252, 270),
	"r": 36.0
	},
	"hint": "Wippe, wippe!",
	"seesaws": [{
	"angle": -20.0,
	"h": 64.0,
	"len": 289.0,
	"max": 20.0,
	"pos": Vector2(243, 550)
	}],
	"spikes": [{
	"pos": Vector2(407, 739),
	"r": 16.0
	}, {
	"pos": Vector2(262, 731),
	"r": 16.0
	}, {
	"pos": Vector2(254, 1130),
	"r": 16.0
	}],
	"stones": [[Vector2(199, 610), Vector2(287, 610), Vector2(287, 628), Vector2(199, 628)], [Vector2(505, 1076), Vector2(700, 1076), Vector2(700, 1100), Vector2(505, 1100)], [Vector2(149, 1030), Vector2(217, 1030), Vector2(217, 1046), Vector2(149, 1046)]],
	"switches": [{
	"door": Rect2(481, 1076, 24, 164),
	"pos": Vector2(183, 1012)
	}]
	},
	# 437 (Kandidat 73: belt, ice, Roboter Versuch 3, ersetzt Wolke)
	{
	"belts": [{
	"a": Vector2(218, 482),
	"b": Vector2(536, 482),
	"speed": 160.0
	}],
	"dough": [Rect2(20, 300, 680, 64), Rect2(20, 610, 680, 630), Rect2(20, 482, 528, 156), Rect2(658, 482, 42, 156), Rect2(20, 336, 168, 174), Rect2(658, 336, 42, 174)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(603, 564),
	"r": 28.0
	}, {
	"pos": Vector2(132, 557),
	"r": 32.0
	}, {
	"pos": Vector2(576, 799),
	"r": 34.0
	}, {
	"pos": Vector2(137, 1009),
	"r": 43.0
	}],
	"hero": {
	"pos": Vector2(155, 270),
	"r": 36.0
	},
	"hint": "Ab aufs Förderband!",
	"ice": [[Vector2(286, 845), Vector2(700, 845), Vector2(700, 867), Vector2(286, 867)]],
	"spikes": [{
	"pos": Vector2(241, 915),
	"r": 16.0
	}],
	"stones": []
	},
	# 438 (Kandidat 113: cannon, door, Roboter Versuch 3, ersetzt Wolke)
	{
	"cannons": [{
	"angle": -40.0,
	"pos": Vector2(634, 869),
	"power": 1320.0
	}],
	"dough": [Rect2(20, 300, 680, 56), Rect2(20, 912, 680, 328), Rect2(20, 328, 127, 612)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(257, 501),
	"r": 28.0
	}, {
	"pos": Vector2(590, 993),
	"r": 26.0
	}, {
	"pos": Vector2(178, 1141),
	"r": 32.0
	}, {
	"pos": Vector2(349, 1169),
	"r": 41.0
	}, {
	"pos": Vector2(610, 1192),
	"r": 41.0
	}],
	"hero": {
	"pos": Vector2(388, 270),
	"r": 36.0
	},
	"hint": "Ab in die Kanone!",
	"spikes": [],
	"stones": [[Vector2(588, 910), Vector2(680, 910), Vector2(680, 928), Vector2(588, 928)], [Vector2(147, 533), Vector2(297, 543), Vector2(297, 561), Vector2(147, 551)], [Vector2(147, 403), Vector2(297, 403), Vector2(297, 421), Vector2(147, 421)], [Vector2(267, 866), Vector2(594, 910), Vector2(594, 928), Vector2(267, 928)], [Vector2(521, 1067), Vector2(700, 1067), Vector2(700, 1091), Vector2(521, 1091)], [Vector2(238, 1059), Vector2(306, 1059), Vector2(306, 1075), Vector2(238, 1075)]],
	"switches": [{
	"door": Rect2(497, 1067, 24, 173),
	"pos": Vector2(272, 1041)
	}]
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
	# 444 (Kandidat 28: ice, belt, belt, Roboter Versuch 1, ersetzt Wolke)
	{
	"belts": [{
	"a": Vector2(518, 766),
	"b": Vector2(153, 766),
	"speed": 154.0
	}, {
	"a": Vector2(534, 1063),
	"b": Vector2(184, 1063),
	"speed": 175.0
	}],
	"dough": [Rect2(20, 300, 680, 348), Rect2(20, 910, 680, 35), Rect2(20, 1230, 680, 10), Rect2(20, 1063, 42, 195), Rect2(172, 1063, 528, 195), Rect2(20, 917, 42, 174), Rect2(564, 917, 136, 174), Rect2(20, 766, 11, 172), Rect2(141, 766, 559, 172), Rect2(20, 620, 11, 174), Rect2(548, 620, 152, 174)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(604, 456),
	"r": 25.0
	}, {
	"pos": Vector2(202, 550),
	"r": 29.0
	}, {
	"pos": Vector2(86, 864),
	"r": 32.0
	}, {
	"pos": Vector2(117, 1184),
	"r": 42.0
	}],
	"hero": {
	"pos": Vector2(247, 270),
	"r": 36.0
	},
	"hint": "Ab aufs Förderband!",
	"ice": [[Vector2(381, 502), Vector2(700, 502), Vector2(700, 524), Vector2(381, 524)]],
	"spikes": [{
	"pos": Vector2(336, 572),
	"r": 16.0
	}],
	"stones": []
	},
	# 445 (Kandidat 225: lift, Roboter Versuch 4, ersetzt Wolke)
	{
	"bees": [{
	"pos": Vector2(493, 560),
	"speed": 79.0
	}],
	"dough": [Rect2(20, 300, 680, 346), Rect2(20, 618, 29, 622), Rect2(211, 618, 489, 58), Rect2(211, 812, 489, 428), Rect2(363, 648, 337, 192)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(564, 403),
	"r": 25.0
	}, {
	"pos": Vector2(318, 412),
	"r": 33.0
	}, {
	"pos": Vector2(331, 750),
	"r": 30.0
	}, {
	"pos": Vector2(580, 979),
	"r": 34.0
	}],
	"hero": {
	"pos": Vector2(249, 270),
	"r": 36.0
	},
	"hint": "Fahr mit dem Aufzug!",
	"lifts": [{
	"bottom": 1232.0,
	"dir": 1,
	"phase": 0.32,
	"top": 796.0,
	"w": 150.0,
	"x": 130.0
	}],
	"spikes": [{
	"pos": Vector2(396, 976),
	"r": 16.0
	}],
	"stones": [[Vector2(33, 624), Vector2(227, 624), Vector2(227, 646), Vector2(33, 646)], [Vector2(211, 658), Vector2(383, 658), Vector2(383, 676), Vector2(211, 676)], [Vector2(363, 658), Vector2(383, 658), Vector2(383, 826), Vector2(363, 826)], [Vector2(211, 792), Vector2(363, 779), Vector2(363, 801), Vector2(211, 814)], [Vector2(283, 787), Vector2(293, 767), Vector2(303, 787)]]
	},
	# 446 (Kandidat 261: lift, Roboter Versuch 2, ersetzt Wolke)
	{
	"bees": [{
	"pos": Vector2(588, 843),
	"speed": 76.0
	}],
	"dough": [Rect2(20, 300, 680, 352), Rect2(20, 624, 32, 616), Rect2(214, 624, 486, 58), Rect2(214, 818, 486, 422), Rect2(365, 654, 335, 192)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(393, 544),
	"r": 26.0
	}, {
	"pos": Vector2(333, 756),
	"r": 29.0
	}, {
	"pos": Vector2(353, 985),
	"r": 31.0
	}, {
	"pos": Vector2(621, 1045),
	"r": 41.0
	}, {
	"pos": Vector2(435, 1109),
	"r": 38.0
	}, {
	"pos": Vector2(533, 1164),
	"r": 42.0
	}],
	"hero": {
	"pos": Vector2(163, 270),
	"r": 36.0
	},
	"hint": "Fahr mit dem Aufzug!",
	"lifts": [{
	"bottom": 1232.0,
	"dir": 1,
	"phase": 0.25,
	"top": 802.0,
	"w": 150.0,
	"x": 133.0
	}],
	"spikes": [{
	"pos": Vector2(100, 485),
	"r": 16.0
	}, {
	"pos": Vector2(553, 563),
	"r": 16.0
	}, {
	"pos": Vector2(248, 575),
	"r": 16.0
	}],
	"stones": [[Vector2(36, 630), Vector2(230, 630), Vector2(230, 652), Vector2(36, 652)], [Vector2(214, 664), Vector2(385, 664), Vector2(385, 682), Vector2(214, 682)], [Vector2(365, 664), Vector2(385, 664), Vector2(385, 832), Vector2(365, 832)], [Vector2(214, 798), Vector2(365, 785), Vector2(365, 807), Vector2(214, 820)], [Vector2(285, 793), Vector2(295, 773), Vector2(305, 793)]]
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
	# 448 (Kandidat 145: seesaw, ice, Roboter Versuch 5, ersetzt Wolke)
	{
	"dough": [Rect2(20, 300, 680, 66), Rect2(20, 614, 680, 626), Rect2(20, 338, 122, 304), Rect2(546, 338, 154, 304)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(441, 528),
	"r": 29.0
	}, {
	"pos": Vector2(579, 685),
	"r": 30.0
	}, {
	"pos": Vector2(307, 874),
	"r": 36.0
	}, {
	"pos": Vector2(571, 1138),
	"r": 38.0
	}],
	"hero": {
	"pos": Vector2(459, 270),
	"r": 36.0
	},
	"hint": "Wippe, wippe!",
	"ice": [[Vector2(269, 1184), Vector2(700, 1184), Vector2(700, 1206), Vector2(269, 1206)]],
	"seesaws": [{
	"angle": 20.0,
	"h": 72.0,
	"len": 294.0,
	"max": 20.0,
	"pos": Vector2(344, 542)
	}],
	"spikes": [],
	"stones": [[Vector2(300, 610), Vector2(388, 610), Vector2(388, 628), Vector2(300, 628)], [Vector2(458, 735), Vector2(700, 735), Vector2(700, 761), Vector2(458, 761)]]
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
	# 450 (Kandidat 10: belt, magnet, Roboter Versuch 3, ersetzt Wolke)
	{
	"belts": [{
	"a": Vector2(483, 462),
	"b": Vector2(171, 462),
	"speed": 186.0
	}],
	"dough": [Rect2(20, 300, 680, 44), Rect2(20, 610, 680, 630), Rect2(20, 462, 29, 176), Rect2(159, 462, 541, 176), Rect2(20, 316, 29, 174), Rect2(513, 316, 187, 174)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(104, 564),
	"r": 24.0
	}, {
	"pos": Vector2(301, 612),
	"r": 31.0
	}, {
	"pos": Vector2(136, 1036),
	"r": 37.0
	}, {
	"pos": Vector2(471, 1086),
	"r": 39.0
	}],
	"hero": {
	"pos": Vector2(459, 270),
	"r": 36.0
	},
	"hint": "Ab aufs Förderband!",
	"lasers": [{
	"a": Vector2(32, 821),
	"b": Vector2(688, 821),
	"off": 1.7,
	"on": 1.3,
	"phase": 0.77
	}],
	"magnets": [{
	"pos": Vector2(581, 1046),
	"r": 214.0,
	"strength": 636.0
	}],
	"stones": []
	},
	# 451 (Kandidat 108: belt, belt, ice, Roboter Versuch 1, ersetzt Wolke)
	{
	"bees": [{
	"pos": Vector2(582, 851),
	"speed": 94.0
	}],
	"belts": [{
	"a": Vector2(252, 465),
	"b": Vector2(558, 465),
	"speed": 157.0
	}, {
	"a": Vector2(483, 746),
	"b": Vector2(150, 746),
	"speed": 157.0
	}],
	"dough": [Rect2(20, 300, 680, 47), Rect2(20, 610, 680, 18), Rect2(20, 898, 680, 342), Rect2(20, 746, 8, 180), Rect2(138, 746, 562, 180), Rect2(20, 600, 8, 174), Rect2(513, 600, 187, 174), Rect2(20, 465, 550, 163), Rect2(20, 600, 8, 38), Rect2(513, 600, 57, 38), Rect2(680, 465, 20, 173), Rect2(20, 319, 202, 174), Rect2(680, 319, 20, 174)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(625, 564),
	"r": 25.0
	}, {
	"pos": Vector2(83, 852),
	"r": 28.0
	}, {
	"pos": Vector2(594, 1099),
	"r": 36.0
	}, {
	"pos": Vector2(123, 1121),
	"r": 35.0
	}],
	"hero": {
	"pos": Vector2(193, 270),
	"r": 36.0
	},
	"hint": "Das Band trägt dich!",
	"ice": [[Vector2(346, 1145), Vector2(700, 1145), Vector2(700, 1167), Vector2(346, 1167)]],
	"stones": []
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
	# 453 (Kandidat 56: cannon, belt, Roboter Versuch 4, ersetzt Wolke)
	{
	"belts": [{
	"a": Vector2(158, 1064),
	"b": Vector2(570, 1064),
	"speed": 176.0
	}],
	"cannons": [{
	"angle": -40.0,
	"pos": Vector2(634, 869),
	"power": 1280.0
	}],
	"dough": [Rect2(20, 300, 680, 56), Rect2(20, 912, 680, 34), Rect2(20, 1230, 680, 10), Rect2(20, 1064, 562, 194), Rect2(692, 1064, 8, 194), Rect2(20, 918, 108, 174), Rect2(692, 918, 8, 174), Rect2(20, 328, 39, 612)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(169, 485),
	"r": 26.0
	}, {
	"pos": Vector2(637, 1184),
	"r": 32.0
	}, {
	"pos": Vector2(478, 1160),
	"r": 33.0
	}],
	"hero": {
	"pos": Vector2(517, 270),
	"r": 36.0
	},
	"hint": "Ab in die Kanone!",
	"stones": [[Vector2(588, 910), Vector2(680, 910), Vector2(680, 928), Vector2(588, 928)], [Vector2(59, 517), Vector2(209, 527), Vector2(209, 545), Vector2(59, 535)], [Vector2(59, 387), Vector2(209, 387), Vector2(209, 405), Vector2(59, 405)], [Vector2(179, 862), Vector2(594, 910), Vector2(594, 928), Vector2(179, 928)]]
	},
	# 454 (Kandidat 157: seesaw, seesaw, Roboter Versuch 3, ersetzt Wolke)
	{
	"dough": [Rect2(20, 300, 680, 66), Rect2(20, 614, 680, 32), Rect2(20, 914, 680, 326), Rect2(20, 618, 216, 324), Rect2(631, 618, 69, 324), Rect2(20, 338, 212, 304), Rect2(666, 338, 34, 304)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(337, 538),
	"r": 25.0
	}, {
	"pos": Vector2(341, 831),
	"r": 27.0
	}, {
	"pos": Vector2(103, 856),
	"r": 32.0
	}, {
	"pos": Vector2(95, 955),
	"r": 35.0
	}, {
	"pos": Vector2(590, 1010),
	"r": 36.0
	}, {
	"pos": Vector2(534, 1167),
	"r": 41.0
	}],
	"hero": {
	"pos": Vector2(226, 270),
	"r": 36.0
	},
	"hint": "Hüpf auf die Wippe!",
	"seesaws": [{
	"angle": -20.0,
	"h": 68.0,
	"len": 324.0,
	"max": 20.0,
	"pos": Vector2(449, 546)
	}, {
	"angle": -20.0,
	"h": 68.0,
	"len": 285.0,
	"max": 20.0,
	"pos": Vector2(434, 846)
	}],
	"spikes": [],
	"stones": [[Vector2(405, 610), Vector2(493, 610), Vector2(493, 628), Vector2(405, 628)], [Vector2(390, 910), Vector2(478, 910), Vector2(478, 928), Vector2(390, 928)]]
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
	# 457 (Kandidat 52: seesaw, Roboter Versuch 5, ersetzt Wolke)
	{
	"dough": [Rect2(20, 300, 680, 66), Rect2(20, 614, 680, 626), Rect2(20, 338, 212, 304), Rect2(649, 338, 51, 304)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(129, 567),
	"r": 26.0
	}, {
	"pos": Vector2(337, 533),
	"r": 30.0
	}, {
	"pos": Vector2(167, 708),
	"r": 30.0
	}, {
	"pos": Vector2(282, 881),
	"r": 32.0
	}, {
	"pos": Vector2(533, 984),
	"r": 37.0
	}, {
	"pos": Vector2(339, 1037),
	"r": 41.0
	}],
	"hero": {
	"pos": Vector2(374, 270),
	"r": 36.0
	},
	"hint": "Wippe, wippe!",
	"seesaws": [{
	"angle": -20.0,
	"h": 70.0,
	"len": 307.0,
	"max": 20.0,
	"pos": Vector2(441, 544)
	}],
	"spikes": [],
	"stones": [[Vector2(397, 610), Vector2(485, 610), Vector2(485, 628), Vector2(397, 628)], [Vector2(232, 1087), Vector2(445, 1087), Vector2(445, 1113), Vector2(232, 1113)], [Vector2(437, 1034), Vector2(628, 1034), Vector2(628, 1060), Vector2(437, 1060)]]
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
	# 464 (Kandidat 29: belt, door, Roboter Versuch 3, ersetzt Wolke)
	{
	"belts": [{
	"a": Vector2(124, 463),
	"b": Vector2(541, 463),
	"speed": 152.0
	}],
	"dough": [Rect2(20, 300, 680, 45), Rect2(20, 610, 680, 630), Rect2(20, 463, 533, 175), Rect2(663, 463, 37, 175), Rect2(20, 317, 74, 174), Rect2(663, 317, 37, 174)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(608, 564),
	"r": 26.0
	}, {
	"pos": Vector2(442, 705),
	"r": 33.0
	}, {
	"pos": Vector2(596, 848),
	"r": 38.0
	}, {
	"pos": Vector2(580, 1081),
	"r": 41.0
	}, {
	"pos": Vector2(149, 1029),
	"r": 39.0
	}, {
	"pos": Vector2(465, 1120),
	"r": 45.0
	}],
	"hero": {
	"pos": Vector2(548, 270),
	"r": 36.0
	},
	"hint": "Ab aufs Förderband!",
	"stones": [[Vector2(493, 896), Vector2(724, 896), Vector2(724, 920), Vector2(493, 920)], [Vector2(493, 769), Vector2(700, 769), Vector2(700, 793), Vector2(493, 793)], [Vector2(20, 1079), Vector2(278, 1079), Vector2(278, 1105), Vector2(20, 1105)], [Vector2(259, 767), Vector2(327, 767), Vector2(327, 783), Vector2(259, 783)]],
	"switches": [{
	"door": Rect2(469, 769, 24, 127),
	"pos": Vector2(293, 749)
	}]
	},
	# 465 (Kandidat 144: lift, Roboter Versuch 5, ersetzt Wolke)
	{
	"bees": [{
	"pos": Vector2(502, 1021),
	"speed": 81.0
	}],
	"dough": [Rect2(20, 300, 680, 56), Rect2(20, 920, 680, 320), Rect2(189, 328, 511, 58), Rect2(189, 522, 511, 426), Rect2(333, 358, 367, 192)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(301, 460),
	"r": 28.0
	}, {
	"pos": Vector2(436, 561),
	"r": 29.0
	}, {
	"pos": Vector2(599, 792),
	"r": 32.0
	}, {
	"pos": Vector2(130, 1040),
	"r": 34.0
	}, {
	"pos": Vector2(259, 1061),
	"r": 44.0
	}, {
	"pos": Vector2(423, 1180),
	"r": 43.0
	}],
	"hero": {
	"pos": Vector2(304, 270),
	"r": 36.0
	},
	"hint": "Der Aufzug bringt dich hoch!",
	"lifts": [{
	"bottom": 912.0,
	"dir": 1,
	"phase": 0.1,
	"top": 506.0,
	"w": 150.0,
	"x": 108.0
	}],
	"spikes": [],
	"stones": [[Vector2(11, 334), Vector2(205, 334), Vector2(205, 356), Vector2(11, 356)], [Vector2(189, 368), Vector2(353, 368), Vector2(353, 386), Vector2(189, 386)], [Vector2(333, 368), Vector2(353, 368), Vector2(353, 536), Vector2(333, 536)], [Vector2(189, 502), Vector2(333, 490), Vector2(333, 512), Vector2(189, 524)], [Vector2(253, 498), Vector2(263, 478), Vector2(273, 498)], [Vector2(25, 920), Vector2(191, 920), Vector2(191, 938), Vector2(25, 938)]]
	},
	# 466 (Kandidat 48: belt, magnet, Roboter Versuch 4, ersetzt Wolke)
	{
	"belts": [{
	"a": Vector2(144, 490),
	"b": Vector2(551, 490),
	"speed": 157.0
	}],
	"dough": [Rect2(20, 300, 680, 72), Rect2(20, 610, 680, 630), Rect2(20, 490, 543, 148), Rect2(673, 490, 27, 148), Rect2(20, 344, 94, 174), Rect2(673, 344, 27, 174)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(618, 564),
	"r": 29.0
	}, {
	"pos": Vector2(604, 725),
	"r": 28.0
	}, {
	"pos": Vector2(511, 1059),
	"r": 30.0
	}, {
	"pos": Vector2(206, 1025),
	"r": 37.0
	}, {
	"pos": Vector2(292, 1165),
	"r": 47.0
	}],
	"hero": {
	"pos": Vector2(369, 270),
	"r": 36.0
	},
	"hint": "Ab aufs Förderband!",
	"magnets": [{
	"pos": Vector2(621, 1019),
	"r": 255.0,
	"strength": 737.0
	}],
	"spikes": [{
	"pos": Vector2(305, 689),
	"r": 16.0
	}],
	"stones": [[Vector2(507, 775), Vector2(700, 775), Vector2(700, 801), Vector2(507, 801)]]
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
	# 469 (Kandidat 135: belt, belt, seesaw, Roboter Versuch 2, ersetzt Wolke)
	{
	"belts": [{
	"a": Vector2(220, 484),
	"b": Vector2(559, 484),
	"speed": 157.0
	}, {
	"a": Vector2(184, 761),
	"b": Vector2(529, 761),
	"speed": 180.0
	}],
	"dough": [Rect2(20, 300, 680, 66), Rect2(20, 610, 680, 33), Rect2(20, 910, 680, 36), Rect2(20, 918, 29, 344), Rect2(439, 918, 261, 344), Rect2(20, 761, 521, 177), Rect2(651, 761, 49, 177), Rect2(20, 615, 134, 174), Rect2(651, 615, 49, 174), Rect2(20, 484, 551, 154), Rect2(681, 484, 19, 154), Rect2(20, 338, 170, 174), Rect2(680, 338, 20, 28), Rect2(681, 338, 19, 174)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(626, 564),
	"r": 25.0
	}, {
	"pos": Vector2(596, 864),
	"r": 26.0
	}, {
	"pos": Vector2(363, 859),
	"r": 32.0
	}, {
	"pos": Vector2(154, 1149),
	"r": 32.0
	}],
	"hero": {
	"pos": Vector2(575, 270),
	"r": 36.0
	},
	"hint": "Wippe, wippe!",
	"seesaws": [{
	"angle": -20.0,
	"h": 69.0,
	"len": 280.0,
	"max": 20.0,
	"pos": Vector2(244, 1165)
	}],
	"spikes": [],
	"stones": [[Vector2(200, 1230), Vector2(288, 1230), Vector2(288, 1248), Vector2(200, 1248)]]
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
	# 471 (Kandidat 97: magnet, lift, Roboter Versuch 5, ersetzt Wolke)
	{
	"dough": [Rect2(20, 300, 680, 339), Rect2(20, 611, 12, 629), Rect2(194, 611, 506, 58), Rect2(194, 805, 506, 435), Rect2(338, 641, 362, 192)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(468, 540),
	"r": 27.0
	}, {
	"pos": Vector2(482, 729),
	"r": 29.0
	}, {
	"pos": Vector2(306, 743),
	"r": 30.0
	}, {
	"pos": Vector2(579, 731),
	"r": 35.0
	}, {
	"pos": Vector2(383, 897),
	"r": 46.0
	}],
	"hero": {
	"pos": Vector2(136, 270),
	"r": 36.0
	},
	"hint": "Der Aufzug bringt dich hoch!",
	"lifts": [{
	"bottom": 1232.0,
	"dir": 1,
	"phase": 0.8200000000000001,
	"top": 789.0,
	"w": 150.0,
	"x": 113.0
	}],
	"magnets": [{
	"pos": Vector2(578, 500),
	"r": 233.0,
	"strength": 612.0
	}],
	"spikes": [{
	"pos": Vector2(151, 559),
	"r": 16.0
	}],
	"stones": [[Vector2(16, 617), Vector2(210, 617), Vector2(210, 639), Vector2(16, 639)], [Vector2(194, 651), Vector2(358, 651), Vector2(358, 669), Vector2(194, 669)], [Vector2(338, 651), Vector2(358, 651), Vector2(358, 819), Vector2(338, 819)], [Vector2(194, 785), Vector2(338, 773), Vector2(338, 795), Vector2(194, 807)], [Vector2(258, 781), Vector2(268, 761), Vector2(278, 781)]]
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
	# 474 (Kandidat 193: lift, Roboter Versuch 6, ersetzt Wolke)
	{
	"dough": [Rect2(20, 300, 680, 330), Rect2(20, 602, 13, 638), Rect2(195, 602, 505, 58), Rect2(195, 796, 505, 444), Rect2(346, 632, 354, 192)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(559, 499),
	"r": 30.0
	}, {
	"pos": Vector2(314, 734),
	"r": 29.0
	}, {
	"pos": Vector2(606, 905),
	"r": 37.0
	}, {
	"pos": Vector2(529, 1156),
	"r": 37.0
	}],
	"hero": {
	"pos": Vector2(477, 270),
	"r": 36.0
	},
	"hint": "Der Aufzug bringt dich hoch!",
	"lifts": [{
	"bottom": 1232.0,
	"dir": 1,
	"phase": 0.29,
	"top": 780.0,
	"w": 150.0,
	"x": 114.0
	}],
	"spikes": [{
	"pos": Vector2(204, 447),
	"r": 16.0
	}, {
	"pos": Vector2(390, 1032),
	"r": 16.0
	}],
	"stones": [[Vector2(448, 549), Vector2(669, 549), Vector2(669, 575), Vector2(448, 575)], [Vector2(17, 608), Vector2(211, 608), Vector2(211, 630), Vector2(17, 630)], [Vector2(195, 642), Vector2(366, 642), Vector2(366, 660), Vector2(195, 660)], [Vector2(346, 642), Vector2(366, 642), Vector2(366, 810), Vector2(346, 810)], [Vector2(195, 776), Vector2(346, 763), Vector2(346, 785), Vector2(195, 798)], [Vector2(266, 771), Vector2(276, 751), Vector2(286, 771)]]
	},
	# 475 (Kandidat 39: belt, belt, Roboter Versuch 2, ersetzt Wolke)
	{
	"belts": [{
	"a": Vector2(150, 474),
	"b": Vector2(567, 474),
	"speed": 179.0
	}, {
	"a": Vector2(207, 1041),
	"b": Vector2(560, 1041),
	"speed": 168.0
	}],
	"dough": [Rect2(20, 300, 680, 56), Rect2(20, 610, 680, 313), Rect2(20, 1204, 680, 36), Rect2(20, 1041, 552, 191), Rect2(682, 1041, 18, 191), Rect2(20, 895, 157, 174), Rect2(682, 895, 18, 174), Rect2(20, 474, 559, 164), Rect2(689, 474, 11, 164), Rect2(20, 328, 100, 174), Rect2(689, 328, 11, 174)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(634, 564),
	"r": 28.0
	}, {
	"pos": Vector2(160, 580),
	"r": 29.0
	}, {
	"pos": Vector2(439, 660),
	"r": 35.0
	}, {
	"pos": Vector2(84, 703),
	"r": 42.0
	}, {
	"pos": Vector2(627, 1158),
	"r": 40.0
	}],
	"hero": {
	"pos": Vector2(256, 270),
	"r": 36.0
	},
	"hint": "Das Band trägt dich!",
	"spikes": [{
	"pos": Vector2(349, 877),
	"r": 16.0
	}, {
	"pos": Vector2(176, 833),
	"r": 16.0
	}, {
	"pos": Vector2(600, 834),
	"r": 16.0
	}],
	"stones": []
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
	# 480 (Kandidat 27: seesaw, door, Roboter Versuch 6, ersetzt Wolke)
	{
	"bees": [{
	"pos": Vector2(370, 751),
	"speed": 80.0
	}],
	"dough": [Rect2(20, 300, 680, 66), Rect2(20, 614, 680, 626), Rect2(20, 338, 153, 304), Rect2(614, 338, 86, 304)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(278, 537),
	"r": 26.0
	}, {
	"pos": Vector2(177, 927),
	"r": 31.0
	}, {
	"pos": Vector2(454, 1117),
	"r": 33.0
	}, {
	"pos": Vector2(111, 1192),
	"r": 35.0
	}],
	"hero": {
	"pos": Vector2(349, 270),
	"r": 36.0
	},
	"hint": "Hüpf auf die Wippe!",
	"seesaws": [{
	"angle": -20.0,
	"h": 70.0,
	"len": 331.0,
	"max": 20.0,
	"pos": Vector2(393, 544)
	}],
	"stones": [[Vector2(349, 610), Vector2(437, 610), Vector2(437, 628), Vector2(349, 628)], [Vector2(20, 1081), Vector2(202, 1081), Vector2(202, 1105), Vector2(20, 1105)], [Vector2(577, 1046), Vector2(645, 1046), Vector2(645, 1062), Vector2(577, 1062)]],
	"switches": [{
	"door": Rect2(202, 1081, 24, 159),
	"pos": Vector2(611, 1028)
	}]
	},
	# 481 (Kandidat 227: belt, seesaw, Roboter Versuch 5, ersetzt Wolke)
	{
	"belts": [{
	"a": Vector2(583, 747),
	"b": Vector2(182, 747),
	"speed": 151.0
	}],
	"dough": [Rect2(20, 300, 680, 329), Rect2(20, 910, 680, 36), Rect2(20, 918, 205, 344), Rect2(624, 918, 76, 344), Rect2(20, 747, 40, 191), Rect2(170, 747, 530, 191), Rect2(20, 601, 40, 174), Rect2(614, 601, 86, 174)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(157, 546),
	"r": 25.0
	}, {
	"pos": Vector2(115, 864),
	"r": 32.0
	}, {
	"pos": Vector2(330, 1157),
	"r": 31.0
	}, {
	"pos": Vector2(104, 1158),
	"r": 42.0
	}],
	"hero": {
	"pos": Vector2(435, 270),
	"r": 36.0
	},
	"hint": "Hüpf auf die Wippe!",
	"seesaws": [{
	"angle": -20.0,
	"h": 62.0,
	"len": 289.0,
	"max": 20.0,
	"pos": Vector2(425, 1172)
	}],
	"spikes": [{
	"pos": Vector2(588, 487),
	"r": 16.0
	}, {
	"pos": Vector2(273, 402),
	"r": 16.0
	}],
	"stones": [[Vector2(381, 1230), Vector2(469, 1230), Vector2(469, 1248), Vector2(381, 1248)]]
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
	# 485 (Kandidat 34: ice, cannon, Roboter Versuch 8, ersetzt Wolke)
	{
	"bees": [{
	"pos": Vector2(534, 473),
	"speed": 93.0
	}],
	"cannons": [{
	"angle": -65.0,
	"pos": Vector2(634, 1189),
	"power": 1138.0
	}],
	"dough": [Rect2(20, 300, 680, 636), Rect2(20, 1232, 680, 8), Rect2(20, 908, 105, 352)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(310, 620),
	"r": 30.0
	}, {
	"pos": Vector2(203, 553),
	"r": 28.0
	}, {
	"pos": Vector2(584, 771),
	"r": 31.0
	}, {
	"pos": Vector2(235, 1069),
	"r": 38.0
	}],
	"hero": {
	"pos": Vector2(322, 270),
	"r": 36.0
	},
	"hint": "Ab in die Kanone!",
	"ice": [[Vector2(313, 817), Vector2(700, 817), Vector2(700, 839), Vector2(313, 839)]],
	"spikes": [{
	"pos": Vector2(268, 887),
	"r": 16.0
	}],
	"stones": [[Vector2(588, 1230), Vector2(680, 1230), Vector2(680, 1248), Vector2(588, 1248)], [Vector2(125, 1101), Vector2(275, 1111), Vector2(275, 1129), Vector2(125, 1119)], [Vector2(125, 971), Vector2(275, 971), Vector2(275, 989), Vector2(125, 989)], [Vector2(245, 1191), Vector2(594, 1230), Vector2(594, 1248), Vector2(245, 1248)]]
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
	# 491 (Kandidat 154: seesaw, magnet, Roboter Versuch 7, ersetzt Wolke)
	{
	"dough": [Rect2(20, 300, 680, 66), Rect2(20, 614, 680, 626), Rect2(20, 338, 159, 304), Rect2(580, 338, 120, 304)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(284, 536),
	"r": 27.0
	}, {
	"pos": Vector2(437, 890),
	"r": 28.0
	}, {
	"pos": Vector2(625, 1067),
	"r": 34.0
	}, {
	"pos": Vector2(258, 1041),
	"r": 38.0
	}, {
	"pos": Vector2(260, 1169),
	"r": 41.0
	}],
	"hero": {
	"pos": Vector2(386, 270),
	"r": 36.0
	},
	"hint": "Wippe, wippe!",
	"magnets": [{
	"pos": Vector2(150, 1129),
	"r": 217.0,
	"strength": 644.0
	}],
	"seesaws": [{
	"angle": -20.0,
	"h": 64.0,
	"len": 291.0,
	"max": 20.0,
	"pos": Vector2(380, 550)
	}],
	"spikes": [{
	"pos": Vector2(248, 758),
	"r": 16.0
	}, {
	"pos": Vector2(501, 1128),
	"r": 16.0
	}],
	"stones": [[Vector2(336, 610), Vector2(424, 610), Vector2(424, 628), Vector2(336, 628)]]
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
	# 493 (Kandidat 177: belt, belt, Roboter Versuch 5, ersetzt Wolke)
	{
	"belts": [{
	"a": Vector2(499, 466),
	"b": Vector2(169, 466),
	"speed": 195.0
	}, {
	"a": Vector2(513, 768),
	"b": Vector2(185, 768),
	"speed": 175.0
	}],
	"dough": [Rect2(20, 300, 680, 48), Rect2(20, 610, 680, 40), Rect2(20, 910, 680, 330), Rect2(20, 768, 43, 170), Rect2(173, 768, 527, 170), Rect2(20, 622, 43, 174), Rect2(543, 622, 157, 174), Rect2(20, 466, 27, 172), Rect2(157, 466, 543, 172), Rect2(20, 320, 27, 174), Rect2(530, 320, 170, 174)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(102, 564),
	"r": 23.0
	}, {
	"pos": Vector2(118, 864),
	"r": 29.0
	}, {
	"pos": Vector2(557, 917),
	"r": 35.0
	}, {
	"pos": Vector2(118, 1031),
	"r": 38.0
	}, {
	"pos": Vector2(516, 1088),
	"r": 44.0
	}],
	"hero": {
	"pos": Vector2(461, 270),
	"r": 36.0
	},
	"hint": "Das Band trägt dich!",
	"spikes": [{
	"pos": Vector2(415, 1005),
	"r": 16.0
	}],
	"stones": [[Vector2(20, 1081), Vector2(217, 1081), Vector2(217, 1107), Vector2(20, 1107)], [Vector2(429, 1138), Vector2(604, 1138), Vector2(604, 1164), Vector2(429, 1164)]]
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
	# 495 (Kandidat 201: cannon, ice, Roboter Versuch 8, ersetzt Wolke)
	{
	"cannons": [{
	"angle": -65.0,
	"pos": Vector2(634, 569),
	"power": 1070.0
	}],
	"dough": [Rect2(20, 300, 680, 56), Rect2(20, 612, 680, 628), Rect2(20, 328, 135, 312)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(265, 459),
	"r": 25.0
	}, {
	"pos": Vector2(501, 732),
	"r": 32.0
	}, {
	"pos": Vector2(89, 677),
	"r": 34.0
	}, {
	"pos": Vector2(335, 892),
	"r": 36.0
	}, {
	"pos": Vector2(176, 996),
	"r": 38.0
	}, {
	"pos": Vector2(444, 1050),
	"r": 44.0
	}],
	"hero": {
	"pos": Vector2(180, 270),
	"r": 36.0
	},
	"hint": "Bumm! Flieg zur Kugel!",
	"ice": [[Vector2(23, 691), Vector2(258, 853), Vector2(273, 832), Vector2(37, 669)]],
	"spikes": [{
	"pos": Vector2(610, 1027),
	"r": 16.0
	}, {
	"pos": Vector2(163, 1169),
	"r": 16.0
	}],
	"stones": [[Vector2(588, 610), Vector2(680, 610), Vector2(680, 628), Vector2(588, 628)], [Vector2(155, 491), Vector2(305, 501), Vector2(305, 519), Vector2(155, 509)], [Vector2(155, 361), Vector2(305, 361), Vector2(305, 379), Vector2(155, 379)], [Vector2(275, 563), Vector2(594, 610), Vector2(594, 628), Vector2(275, 628)]]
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
	# 497 (Kandidat 120: lift, belt, Roboter Versuch 7, ersetzt Wolke)
	{
	"belts": [{
	"a": Vector2(216, 1068),
	"b": Vector2(560, 1068),
	"speed": 152.0
	}],
	"dough": [Rect2(20, 300, 680, 63), Rect2(20, 920, 680, 30), Rect2(20, 1230, 680, 10), Rect2(20, 1068, 552, 190), Rect2(682, 1068, 18, 190), Rect2(20, 922, 166, 174), Rect2(683, 922, 17, 174), Rect2(20, 335, 27, 613), Rect2(209, 335, 491, 58), Rect2(209, 529, 491, 419), Rect2(364, 365, 336, 192)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(332, 467),
	"r": 24.0
	}, {
	"pos": Vector2(405, 646),
	"r": 33.0
	}, {
	"pos": Vector2(348, 797),
	"r": 30.0
	}, {
	"pos": Vector2(627, 1184),
	"r": 36.0
	}],
	"hero": {
	"pos": Vector2(259, 270),
	"r": 36.0
	},
	"hint": "Fahr mit dem Aufzug!",
	"lifts": [{
	"bottom": 912.0,
	"dir": 1,
	"phase": 0.9500000000000001,
	"top": 513.0,
	"w": 150.0,
	"x": 128.0
	}],
	"spikes": [{
	"pos": Vector2(536, 790),
	"r": 16.0
	}],
	"stones": [[Vector2(31, 341), Vector2(225, 341), Vector2(225, 363), Vector2(31, 363)], [Vector2(209, 375), Vector2(384, 375), Vector2(384, 393), Vector2(209, 393)], [Vector2(364, 375), Vector2(384, 375), Vector2(384, 543), Vector2(364, 543)], [Vector2(209, 509), Vector2(364, 496), Vector2(364, 518), Vector2(209, 531)], [Vector2(284, 504), Vector2(294, 484), Vector2(304, 504)], [Vector2(45, 920), Vector2(211, 920), Vector2(211, 938), Vector2(45, 938)]]
	},
	# 498 (Kandidat 283: ice, belt, magnet, Roboter Versuch 6, ersetzt Wolke)
	{
	"belts": [{
	"a": Vector2(157, 746),
	"b": Vector2(535, 746),
	"speed": 151.0
	}],
	"dough": [Rect2(20, 300, 680, 328), Rect2(20, 910, 680, 330), Rect2(20, 746, 527, 192), Rect2(657, 746, 43, 192), Rect2(20, 600, 107, 174), Rect2(657, 600, 43, 174)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(598, 464),
	"r": 25.0
	}, {
	"pos": Vector2(378, 847),
	"r": 30.0
	}, {
	"pos": Vector2(602, 864),
	"r": 32.0
	}, {
	"pos": Vector2(186, 1040),
	"r": 38.0
	}, {
	"pos": Vector2(513, 1059),
	"r": 43.0
	}, {
	"pos": Vector2(545, 1166),
	"r": 42.0
	}],
	"hero": {
	"pos": Vector2(363, 270),
	"r": 36.0
	},
	"hint": "Ab aufs Förderband!",
	"ice": [[Vector2(360, 510), Vector2(700, 510), Vector2(700, 532), Vector2(360, 532)]],
	"magnets": [{
	"pos": Vector2(623, 1019),
	"r": 214.0,
	"strength": 664.0
	}],
	"spikes": [{
	"pos": Vector2(270, 502),
	"r": 16.0
	}],
	"stones": []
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
	# 500 (Kandidat 226: belt, Roboter Versuch 8, ersetzt Wolke)
	{
	"belts": [{
	"a": Vector2(148, 484),
	"b": Vector2(539, 484),
	"speed": 181.0
	}],
	"dough": [Rect2(20, 300, 680, 66), Rect2(20, 610, 680, 630), Rect2(20, 484, 531, 154), Rect2(661, 484, 39, 154), Rect2(20, 338, 98, 174), Rect2(661, 338, 39, 174)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(606, 564),
	"r": 25.0
	}, {
	"pos": Vector2(358, 619),
	"r": 27.0
	}, {
	"pos": Vector2(549, 827),
	"r": 34.0
	}, {
	"pos": Vector2(451, 927),
	"r": 39.0
	}, {
	"pos": Vector2(223, 949),
	"r": 42.0
	}, {
	"pos": Vector2(209, 1174),
	"r": 51.0
	}],
	"hero": {
	"pos": Vector2(443, 270),
	"r": 36.0
	},
	"hint": "Das Band trägt dich!",
	"lasers": [{
	"a": Vector2(32, 712),
	"b": Vector2(688, 712),
	"off": 1.7,
	"on": 1.9,
	"phase": 0.45
	}, {
	"a": Vector2(32, 1055),
	"b": Vector2(688, 1055),
	"off": 1.5,
	"on": 1.3,
	"phase": 1.25
	}],
	"spikes": [],
	"stones": []
	},
]
