extends RefCounted
## Levels ab 501: Maschinen (Foerderband, Kanone, Wippe, Aufzug).
## Erzeugt mit tools/levelgen7.gd und vom Loesbarkeits-Roboter geprueft:
## Jedes Level hier hat er mindestens einmal geschafft. Nicht von Hand aendern.

const ALL := [
	# 501 (Kandidat 323: belt, Roboter Versuch 2)
	{
	"belts": [{
	"a": Vector2(539, 759),
	"b": Vector2(167, 759),
	"speed": 169.0
	}],
	"dough": [Rect2(20, 300, 680, 341), Rect2(20, 910, 680, 330), Rect2(20, 759, 25, 179), Rect2(155, 759, 545, 179), Rect2(20, 613, 25, 174), Rect2(568, 613, 132, 174)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(358, 543),
	"r": 25.0
	}, {
	"pos": Vector2(638, 862),
	"r": 28.0
	}, {
	"pos": Vector2(100, 864),
	"r": 35.0
	}, {
	"pos": Vector2(265, 1029),
	"r": 37.0
	}, {
	"pos": Vector2(402, 1134),
	"r": 41.0
	}, {
	"pos": Vector2(577, 1125),
	"r": 53.0
	}],
	"hero": {
	"pos": Vector2(525, 270),
	"r": 36.0
	},
	"hint": "Das Band trägt dich!",
	"lasers": [{
	"a": Vector2(32, 460),
	"b": Vector2(688, 460),
	"off": 1.8,
	"on": 1.2,
	"phase": 0.88
	}],
	"spikes": [],
	"stones": []
	},
	# 502 (Kandidat 344: belt, Roboter Versuch 2)
	{
	"belts": [{
	"a": Vector2(106, 469),
	"b": Vector2(534, 469),
	"speed": 152.0
	}],
	"dough": [Rect2(20, 300, 680, 51), Rect2(20, 610, 680, 630), Rect2(20, 469, 526, 169), Rect2(656, 469, 44, 169), Rect2(20, 323, 56, 174), Rect2(656, 323, 44, 174)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(601, 564),
	"r": 29.0
	}, {
	"pos": Vector2(601, 709),
	"r": 34.0
	}, {
	"pos": Vector2(444, 734),
	"r": 36.0
	}, {
	"pos": Vector2(339, 890),
	"r": 41.0
	}],
	"hero": {
	"pos": Vector2(350, 270),
	"r": 36.0
	},
	"hint": "Das Band trägt dich!",
	"spikes": [{
	"pos": Vector2(542, 884),
	"r": 16.0
	}, {
	"pos": Vector2(224, 1116),
	"r": 16.0
	}, {
	"pos": Vector2(377, 1110),
	"r": 16.0
	}],
	"stones": []
	},
	# 503 (Kandidat 6: belt, Roboter Versuch 2)
	{
	"bees": [{
	"pos": Vector2(202, 717),
	"speed": 85.0
	}],
	"belts": [{
	"a": Vector2(139, 477),
	"b": Vector2(556, 477),
	"speed": 156.0
	}],
	"dough": [Rect2(20, 300, 680, 59), Rect2(20, 610, 680, 630), Rect2(20, 477, 548, 161), Rect2(678, 477, 22, 161), Rect2(20, 331, 89, 174), Rect2(678, 331, 22, 174)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(623, 564),
	"r": 29.0
	}, {
	"pos": Vector2(358, 808),
	"r": 30.0
	}, {
	"pos": Vector2(632, 830),
	"r": 35.0
	}, {
	"pos": Vector2(106, 846),
	"r": 37.0
	}, {
	"pos": Vector2(608, 919),
	"r": 43.0
	}],
	"hero": {
	"pos": Vector2(229, 270),
	"r": 36.0
	},
	"hint": "Das Band trägt dich!",
	"lasers": [{
	"a": Vector2(32, 1044),
	"b": Vector2(688, 1044),
	"off": 1.6,
	"on": 1.5,
	"phase": 1.89
	}],
	"stones": []
	},
	# 504 (Kandidat 53: seesaw, lift, Roboter Versuch 3)
	{
	"dough": [Rect2(20, 300, 680, 66), Rect2(20, 614, 680, 34), Rect2(20, 620, 488, 58), Rect2(20, 814, 488, 426), Rect2(20, 650, 336, 192), Rect2(670, 620, 30, 620), Rect2(20, 338, 227, 304), Rect2(680, 338, 20, 304)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(575, 543),
	"r": 24.0
	}, {
	"pos": Vector2(107, 395),
	"r": 33.0
	}, {
	"pos": Vector2(388, 752),
	"r": 30.0
	}, {
	"pos": Vector2(82, 926),
	"r": 35.0
	}, {
	"pos": Vector2(187, 904),
	"r": 46.0
	}],
	"hero": {
	"pos": Vector2(268, 270),
	"r": 36.0
	},
	"hint": "Fahr mit dem Aufzug!",
	"lifts": [{
	"bottom": 1232.0,
	"dir": -1,
	"phase": 0.56,
	"top": 798.0,
	"w": 150.0,
	"x": 589.0
	}],
	"seesaws": [{
	"angle": 20.0,
	"h": 63.0,
	"len": 323.0,
	"max": 20.0,
	"pos": Vector2(464, 551)
	}],
	"stones": [[Vector2(420, 610), Vector2(508, 610), Vector2(508, 628), Vector2(420, 628)], [Vector2(492, 626), Vector2(686, 626), Vector2(686, 648), Vector2(492, 648)], [Vector2(336, 660), Vector2(508, 660), Vector2(508, 678), Vector2(336, 678)], [Vector2(336, 660), Vector2(356, 660), Vector2(356, 828), Vector2(336, 828)], [Vector2(508, 794), Vector2(356, 781), Vector2(356, 803), Vector2(508, 816)], [Vector2(416, 789), Vector2(426, 769), Vector2(436, 789)]]
	},
	# 505 (Kandidat 58: cannon, Roboter Versuch 2)
	{
	"cannons": [{
	"angle": 65.0,
	"pos": Vector2(86, 869),
	"power": 1098.0
	}],
	"dough": [Rect2(20, 300, 680, 336), Rect2(20, 912, 680, 328), Rect2(668, 608, 32, 332)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(400, 557),
	"r": 27.0
	}, {
	"pos": Vector2(560, 557),
	"r": 31.0
	}, {
	"pos": Vector2(558, 761),
	"r": 30.0
	}],
	"hero": {
	"pos": Vector2(490, 270),
	"r": 36.0
	},
	"hint": "Bumm! Flieg zur Kugel!",
	"lasers": [{
	"a": Vector2(32, 480),
	"b": Vector2(688, 480),
	"off": 1.8,
	"on": 1.5,
	"phase": 1.84
	}, {
	"a": Vector2(32, 1073),
	"b": Vector2(688, 1073),
	"off": 1.7,
	"on": 1.2,
	"phase": 1.71
	}],
	"stones": [[Vector2(40, 910), Vector2(132, 910), Vector2(132, 928), Vector2(40, 928)], [Vector2(668, 793), Vector2(518, 803), Vector2(518, 821), Vector2(668, 811)], [Vector2(518, 663), Vector2(668, 663), Vector2(668, 681), Vector2(518, 681)], [Vector2(548, 864), Vector2(126, 910), Vector2(126, 928), Vector2(548, 928)]]
	},
	# 506 (Kandidat 87: belt, Roboter Versuch 3)
	{
	"belts": [{
	"a": Vector2(481, 749),
	"b": Vector2(158, 749),
	"speed": 178.0
	}],
	"dough": [Rect2(20, 300, 680, 331), Rect2(20, 910, 680, 330), Rect2(20, 749, 16, 189), Rect2(146, 749, 554, 189), Rect2(20, 603, 16, 174), Rect2(511, 603, 189, 174)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(501, 438),
	"r": 29.0
	}, {
	"pos": Vector2(422, 894),
	"r": 29.0
	}, {
	"pos": Vector2(91, 864),
	"r": 36.0
	}, {
	"pos": Vector2(429, 1068),
	"r": 39.0
	}, {
	"pos": Vector2(160, 1108),
	"r": 44.0
	}],
	"hero": {
	"pos": Vector2(263, 270),
	"r": 36.0
	},
	"hint": "Das Band trägt dich!",
	"stones": [[Vector2(362, 488), Vector2(639, 488), Vector2(639, 514), Vector2(362, 514)], [Vector2(310, 1118), Vector2(549, 1118), Vector2(549, 1144), Vector2(310, 1144)], [Vector2(30, 1158), Vector2(290, 1158), Vector2(290, 1184), Vector2(30, 1184)]]
	},
	# 507 (Kandidat 109: seesaw, seesaw, Roboter Versuch 3)
	{
	"dough": [Rect2(20, 300, 680, 66), Rect2(20, 614, 680, 32), Rect2(20, 914, 680, 326), Rect2(20, 618, 123, 324), Rect2(585, 618, 115, 324), Rect2(20, 338, 154, 304), Rect2(591, 338, 109, 304)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(279, 535),
	"r": 25.0
	}, {
	"pos": Vector2(248, 836),
	"r": 32.0
	}, {
	"pos": Vector2(136, 1026),
	"r": 30.0
	}, {
	"pos": Vector2(448, 1024),
	"r": 40.0
	}, {
	"pos": Vector2(342, 1171),
	"r": 38.0
	}],
	"hero": {
	"pos": Vector2(292, 270),
	"r": 36.0
	},
	"hint": "Wippe, wippe!",
	"seesaws": [{
	"angle": -20.0,
	"h": 68.0,
	"len": 307.0,
	"max": 20.0,
	"pos": Vector2(382, 546)
	}, {
	"angle": -20.0,
	"h": 71.0,
	"len": 332.0,
	"max": 20.0,
	"pos": Vector2(364, 843)
	}],
	"stones": [[Vector2(338, 610), Vector2(426, 610), Vector2(426, 628), Vector2(338, 628)], [Vector2(320, 910), Vector2(408, 910), Vector2(408, 928), Vector2(320, 928)], [Vector2(20, 1076), Vector2(253, 1076), Vector2(253, 1102), Vector2(20, 1102)]]
	},
	# 508 (Kandidat 161: lift, Roboter Versuch 3)
	{
	"dough": [Rect2(20, 300, 680, 68), Rect2(20, 920, 680, 320), Rect2(20, 340, 507, 58), Rect2(20, 534, 507, 414), Rect2(20, 370, 350, 192), Rect2(689, 340, 11, 608)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(402, 471),
	"r": 30.0
	}, {
	"pos": Vector2(259, 553),
	"r": 32.0
	}, {
	"pos": Vector2(96, 758),
	"r": 37.0
	}, {
	"pos": Vector2(379, 847),
	"r": 43.0
	}, {
	"pos": Vector2(103, 994),
	"r": 44.0
	}],
	"hero": {
	"pos": Vector2(224, 270),
	"r": 36.0
	},
	"hint": "Der Aufzug bringt dich hoch!",
	"lifts": [{
	"bottom": 912.0,
	"dir": -1,
	"phase": 0.85,
	"top": 518.0,
	"w": 150.0,
	"x": 608.0
	}],
	"spikes": [],
	"stones": [[Vector2(511, 346), Vector2(705, 346), Vector2(705, 368), Vector2(511, 368)], [Vector2(350, 380), Vector2(527, 380), Vector2(527, 398), Vector2(350, 398)], [Vector2(350, 380), Vector2(370, 380), Vector2(370, 548), Vector2(350, 548)], [Vector2(527, 514), Vector2(370, 501), Vector2(370, 523), Vector2(527, 536)], [Vector2(430, 509), Vector2(440, 489), Vector2(450, 509)], [Vector2(525, 920), Vector2(691, 920), Vector2(691, 938), Vector2(525, 938)], [Vector2(20, 1044), Vector2(186, 1044), Vector2(186, 1070), Vector2(20, 1070)]]
	},
	# 509 (Kandidat 175: cannon, belt, Roboter Versuch 3)
	{
	"belts": [{
	"a": Vector2(237, 1069),
	"b": Vector2(554, 1069),
	"speed": 175.0
	}],
	"cannons": [{
	"angle": -65.0,
	"pos": Vector2(634, 569),
	"power": 1038.0
	}],
	"dough": [Rect2(20, 300, 680, 56), Rect2(20, 612, 680, 339), Rect2(20, 1230, 680, 10), Rect2(20, 1069, 546, 189), Rect2(676, 1069, 24, 189), Rect2(20, 923, 187, 174), Rect2(676, 923, 24, 174), Rect2(20, 328, 101, 312)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(231, 464),
	"r": 27.0
	}, {
	"pos": Vector2(603, 757),
	"r": 30.0
	}, {
	"pos": Vector2(509, 863),
	"r": 35.0
	}, {
	"pos": Vector2(157, 760),
	"r": 37.0
	}, {
	"pos": Vector2(621, 1184),
	"r": 38.0
	}],
	"hero": {
	"pos": Vector2(402, 270),
	"r": 36.0
	},
	"hint": "Bumm! Flieg zur Kugel!",
	"spikes": [],
	"stones": [[Vector2(588, 610), Vector2(680, 610), Vector2(680, 628), Vector2(588, 628)], [Vector2(121, 496), Vector2(271, 506), Vector2(271, 524), Vector2(121, 514)], [Vector2(121, 366), Vector2(271, 366), Vector2(271, 384), Vector2(121, 384)], [Vector2(241, 566), Vector2(594, 610), Vector2(594, 628), Vector2(241, 628)], [Vector2(20, 810), Vector2(293, 810), Vector2(293, 836), Vector2(20, 836)]]
	},
	# 510 (Kandidat 232: cannon, Roboter Versuch 3)
	{
	"cannons": [{
	"angle": -60.0,
	"pos": Vector2(634, 569),
	"power": 918.0
	}],
	"dough": [Rect2(20, 300, 680, 56), Rect2(20, 612, 680, 628), Rect2(20, 328, 86, 312)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(216, 462),
	"r": 24.0
	}, {
	"pos": Vector2(249, 816),
	"r": 33.0
	}, {
	"pos": Vector2(224, 922),
	"r": 37.0
	}, {
	"pos": Vector2(510, 983),
	"r": 39.0
	}, {
	"pos": Vector2(242, 1081),
	"r": 39.0
	}],
	"hero": {
	"pos": Vector2(577, 270),
	"r": 36.0
	},
	"hint": "Ab in die Kanone!",
	"spikes": [],
	"stones": [[Vector2(588, 610), Vector2(680, 610), Vector2(680, 628), Vector2(588, 628)], [Vector2(106, 494), Vector2(256, 504), Vector2(256, 522), Vector2(106, 512)], [Vector2(106, 364), Vector2(256, 364), Vector2(256, 382), Vector2(106, 382)], [Vector2(226, 559), Vector2(594, 610), Vector2(594, 628), Vector2(226, 628)]]
	},
	# 511 (Kandidat 371: seesaw, Roboter Versuch 2)
	{
	"bees": [{
	"pos": Vector2(345, 501),
	"speed": 82.0
	}],
	"dough": [Rect2(20, 300, 680, 346), Rect2(20, 914, 680, 326), Rect2(20, 618, 187, 324), Rect2(648, 618, 52, 324)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(534, 429),
	"r": 26.0
	}, {
	"pos": Vector2(557, 506),
	"r": 32.0
	}, {
	"pos": Vector2(312, 844),
	"r": 30.0
	}, {
	"pos": Vector2(105, 1006),
	"r": 41.0
	}, {
	"pos": Vector2(575, 1157),
	"r": 45.0
	}],
	"hero": {
	"pos": Vector2(597, 270),
	"r": 36.0
	},
	"hint": "Hüpf auf die Wippe!",
	"seesaws": [{
	"angle": -20.0,
	"h": 63.0,
	"len": 331.0,
	"max": 20.0,
	"pos": Vector2(427, 851)
	}],
	"spikes": [{
	"pos": Vector2(166, 1173),
	"r": 16.0
	}, {
	"pos": Vector2(119, 712),
	"r": 16.0
	}],
	"stones": [[Vector2(383, 910), Vector2(471, 910), Vector2(471, 928), Vector2(383, 928)]]
	},
	# 512 (Kandidat 379: lift, Roboter Versuch 2)
	{
	"dough": [Rect2(20, 300, 680, 64), Rect2(20, 920, 680, 320), Rect2(20, 336, 511, 58), Rect2(20, 530, 511, 418), Rect2(20, 366, 369, 192)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(273, 521),
	"r": 24.0
	}, {
	"pos": Vector2(421, 469),
	"r": 29.0
	}, {
	"pos": Vector2(82, 694),
	"r": 31.0
	}, {
	"pos": Vector2(139, 883),
	"r": 33.0
	}, {
	"pos": Vector2(156, 1156),
	"r": 44.0
	}],
	"hero": {
	"pos": Vector2(349, 270),
	"r": 36.0
	},
	"hint": "Fahr mit dem Aufzug!",
	"lifts": [{
	"bottom": 912.0,
	"dir": -1,
	"phase": 0.53,
	"top": 514.0,
	"w": 150.0,
	"x": 612.0
	}],
	"spikes": [{
	"pos": Vector2(362, 1153),
	"r": 16.0
	}, {
	"pos": Vector2(492, 1100),
	"r": 16.0
	}, {
	"pos": Vector2(281, 663),
	"r": 16.0
	}],
	"stones": [[Vector2(515, 342), Vector2(709, 342), Vector2(709, 364), Vector2(515, 364)], [Vector2(369, 376), Vector2(531, 376), Vector2(531, 394), Vector2(369, 394)], [Vector2(369, 376), Vector2(389, 376), Vector2(389, 544), Vector2(369, 544)], [Vector2(531, 510), Vector2(389, 498), Vector2(389, 520), Vector2(531, 532)], [Vector2(449, 506), Vector2(459, 486), Vector2(469, 506)], [Vector2(529, 920), Vector2(695, 920), Vector2(695, 938), Vector2(529, 938)]]
	},
	# 513 (Kandidat 40: belt, belt, Roboter Versuch 3)
	{
	"bees": [{
	"pos": Vector2(365, 751),
	"speed": 91.0
	}],
	"belts": [{
	"a": Vector2(198, 480),
	"b": Vector2(553, 480),
	"speed": 160.0
	}, {
	"a": Vector2(518, 1046),
	"b": Vector2(159, 1046),
	"speed": 162.0
	}],
	"dough": [Rect2(20, 300, 680, 62), Rect2(20, 610, 680, 318), Rect2(20, 1212, 680, 28), Rect2(20, 1046, 17, 194), Rect2(147, 1046, 553, 194), Rect2(20, 900, 17, 174), Rect2(549, 900, 151, 174), Rect2(20, 480, 545, 158), Rect2(675, 480, 25, 158), Rect2(20, 334, 148, 174), Rect2(675, 334, 25, 174)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(620, 564),
	"r": 28.0
	}, {
	"pos": Vector2(196, 609),
	"r": 32.0
	}, {
	"pos": Vector2(96, 498),
	"r": 34.0
	}, {
	"pos": Vector2(92, 1166),
	"r": 35.0
	}],
	"hero": {
	"pos": Vector2(252, 270),
	"r": 36.0
	},
	"hint": "Ab aufs Förderband!",
	"stones": []
	},
	# 514 (Kandidat 104: lift, Roboter Versuch 3)
	{
	"dough": [Rect2(20, 300, 680, 55), Rect2(20, 920, 680, 320), Rect2(20, 327, 31, 621), Rect2(213, 327, 487, 58), Rect2(213, 521, 487, 427), Rect2(360, 357, 340, 192)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(328, 459),
	"r": 27.0
	}, {
	"pos": Vector2(510, 666),
	"r": 28.0
	}, {
	"pos": Vector2(556, 922),
	"r": 32.0
	}, {
	"pos": Vector2(282, 1138),
	"r": 41.0
	}],
	"hero": {
	"pos": Vector2(184, 270),
	"r": 36.0
	},
	"hint": "Der Aufzug bringt dich hoch!",
	"lifts": [{
	"bottom": 912.0,
	"dir": 1,
	"phase": 0.9,
	"top": 505.0,
	"w": 150.0,
	"x": 132.0
	}],
	"spikes": [{
	"pos": Vector2(539, 1127),
	"r": 16.0
	}],
	"stones": [[Vector2(35, 333), Vector2(229, 333), Vector2(229, 355), Vector2(35, 355)], [Vector2(213, 367), Vector2(380, 367), Vector2(380, 385), Vector2(213, 385)], [Vector2(360, 367), Vector2(380, 367), Vector2(380, 535), Vector2(360, 535)], [Vector2(213, 501), Vector2(360, 489), Vector2(360, 511), Vector2(213, 523)], [Vector2(280, 496), Vector2(290, 476), Vector2(300, 496)], [Vector2(49, 920), Vector2(215, 920), Vector2(215, 938), Vector2(49, 938)]]
	},
	# 515 (Kandidat 186: belt, Roboter Versuch 3)
	{
	"belts": [{
	"a": Vector2(192, 752),
	"b": Vector2(554, 752),
	"speed": 171.0
	}],
	"dough": [Rect2(20, 300, 680, 334), Rect2(20, 902, 680, 338), Rect2(20, 752, 546, 178), Rect2(676, 752, 24, 178), Rect2(20, 606, 142, 174), Rect2(676, 606, 24, 174)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(321, 432),
	"r": 28.0
	}, {
	"pos": Vector2(534, 417),
	"r": 34.0
	}, {
	"pos": Vector2(621, 856),
	"r": 33.0
	}, {
	"pos": Vector2(449, 1015),
	"r": 42.0
	}, {
	"pos": Vector2(235, 1017),
	"r": 45.0
	}, {
	"pos": Vector2(415, 1129),
	"r": 44.0
	}],
	"hero": {
	"pos": Vector2(528, 270),
	"r": 36.0
	},
	"hint": "Ab aufs Förderband!",
	"spikes": [],
	"stones": [[Vector2(433, 467), Vector2(634, 467), Vector2(634, 493), Vector2(433, 493)], [Vector2(191, 482), Vector2(452, 482), Vector2(452, 508), Vector2(191, 508)], [Vector2(128, 1067), Vector2(342, 1067), Vector2(342, 1093), Vector2(128, 1093)]]
	},
	# 516 (Kandidat 193: cannon, Roboter Versuch 3)
	{
	"bees": [{
	"pos": Vector2(172, 403),
	"speed": 86.0
	}],
	"cannons": [{
	"angle": 60.0,
	"pos": Vector2(86, 869),
	"power": 929.0
	}],
	"dough": [Rect2(20, 300, 680, 336), Rect2(20, 912, 680, 328), Rect2(612, 608, 88, 332)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(566, 523),
	"r": 25.0
	}, {
	"pos": Vector2(612, 442),
	"r": 34.0
	}, {
	"pos": Vector2(279, 510),
	"r": 35.0
	}, {
	"pos": Vector2(502, 762),
	"r": 37.0
	}],
	"hero": {
	"pos": Vector2(504, 270),
	"r": 36.0
	},
	"hint": "Ab in die Kanone!",
	"spikes": [],
	"stones": [[Vector2(40, 910), Vector2(132, 910), Vector2(132, 928), Vector2(40, 928)], [Vector2(612, 794), Vector2(462, 804), Vector2(462, 822), Vector2(612, 812)], [Vector2(462, 664), Vector2(612, 664), Vector2(612, 682), Vector2(462, 682)], [Vector2(492, 863), Vector2(126, 910), Vector2(126, 928), Vector2(492, 928)]]
	},
	# 517 (Kandidat 264: belt, belt, Roboter Versuch 3)
	{
	"belts": [{
	"a": Vector2(509, 749),
	"b": Vector2(143, 749),
	"speed": 184.0
	}, {
	"a": Vector2(136, 1059),
	"b": Vector2(562, 1059),
	"speed": 188.0
	}],
	"dough": [Rect2(20, 300, 680, 331), Rect2(20, 908, 680, 33), Rect2(20, 1230, 680, 10), Rect2(20, 1059, 554, 199), Rect2(684, 1059, 16, 199), Rect2(20, 913, 86, 174), Rect2(684, 913, 16, 174), Rect2(131, 749, 569, 187), Rect2(540, 603, 160, 174)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(207, 463),
	"r": 29.0
	}, {
	"pos": Vector2(598, 507),
	"r": 29.0
	}, {
	"pos": Vector2(84, 451),
	"r": 32.0
	}, {
	"pos": Vector2(76, 862),
	"r": 42.0
	}, {
	"pos": Vector2(629, 1184),
	"r": 44.0
	}, {
	"pos": Vector2(444, 1169),
	"r": 51.0
	}],
	"hero": {
	"pos": Vector2(357, 270),
	"r": 36.0
	},
	"hint": "Das Band trägt dich!",
	"spikes": [],
	"stones": [[Vector2(495, 557), Vector2(700, 557), Vector2(700, 583), Vector2(495, 583)]]
	},
	# 518 (Kandidat 7: belt, Roboter Versuch 3)
	{
	"belts": [{
	"a": Vector2(106, 754),
	"b": Vector2(528, 754),
	"speed": 173.0
	}],
	"dough": [Rect2(20, 300, 680, 336), Rect2(20, 910, 680, 330), Rect2(20, 754, 520, 184), Rect2(650, 754, 50, 184), Rect2(20, 608, 56, 174), Rect2(650, 608, 50, 174)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(560, 484),
	"r": 26.0
	}, {
	"pos": Vector2(595, 864),
	"r": 32.0
	}, {
	"pos": Vector2(389, 909),
	"r": 38.0
	}, {
	"pos": Vector2(396, 1072),
	"r": 41.0
	}, {
	"pos": Vector2(626, 1094),
	"r": 47.0
	}],
	"hero": {
	"pos": Vector2(576, 270),
	"r": 36.0
	},
	"hint": "Ab aufs Förderband!",
	"spikes": [{
	"pos": Vector2(135, 1104),
	"r": 16.0
	}],
	"stones": [[Vector2(420, 534), Vector2(700, 534), Vector2(700, 560), Vector2(420, 560)]]
	},
	# 519 (Kandidat 115: lift, Roboter Versuch 3)
	{
	"bees": [{
	"pos": Vector2(149, 463),
	"speed": 86.0
	}],
	"dough": [Rect2(20, 300, 680, 336), Rect2(20, 608, 13, 632), Rect2(195, 608, 505, 58), Rect2(195, 802, 505, 438), Rect2(344, 638, 356, 192)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(312, 740),
	"r": 24.0
	}, {
	"pos": Vector2(500, 627),
	"r": 31.0
	}, {
	"pos": Vector2(356, 953),
	"r": 32.0
	}, {
	"pos": Vector2(372, 1063),
	"r": 38.0
	}, {
	"pos": Vector2(330, 1176),
	"r": 46.0
	}],
	"hero": {
	"pos": Vector2(247, 270),
	"r": 36.0
	},
	"hint": "Fahr mit dem Aufzug!",
	"lifts": [{
	"bottom": 1232.0,
	"dir": 1,
	"phase": 0.11,
	"top": 786.0,
	"w": 150.0,
	"x": 114.0
	}],
	"stones": [[Vector2(17, 614), Vector2(211, 614), Vector2(211, 636), Vector2(17, 636)], [Vector2(195, 648), Vector2(364, 648), Vector2(364, 666), Vector2(195, 666)], [Vector2(344, 648), Vector2(364, 648), Vector2(364, 816), Vector2(344, 816)], [Vector2(195, 782), Vector2(344, 769), Vector2(344, 791), Vector2(195, 804)], [Vector2(264, 777), Vector2(274, 757), Vector2(284, 777)]]
	},
	# 520 (Kandidat 287: belt, seesaw, Roboter Versuch 2)
	{
	"belts": [{
	"a": Vector2(591, 466),
	"b": Vector2(184, 466),
	"speed": 176.0
	}],
	"dough": [Rect2(20, 300, 680, 48), Rect2(20, 610, 680, 36), Rect2(20, 914, 680, 326), Rect2(20, 618, 241, 324), Rect2(687, 618, 13, 324), Rect2(20, 466, 42, 172), Rect2(172, 466, 528, 172), Rect2(20, 320, 42, 174), Rect2(620, 320, 80, 174)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(117, 564),
	"r": 28.0
	}, {
	"pos": Vector2(123, 758),
	"r": 27.0
	}, {
	"pos": Vector2(143, 831),
	"r": 35.0
	}, {
	"pos": Vector2(582, 834),
	"r": 33.0
	}, {
	"pos": Vector2(81, 1031),
	"r": 47.0
	}],
	"hero": {
	"pos": Vector2(241, 270),
	"r": 36.0
	},
	"hint": "Hüpf auf die Wippe!",
	"lasers": [{
	"a": Vector2(32, 1166),
	"b": Vector2(688, 1166),
	"off": 1.6,
	"on": 1.8,
	"phase": 1.35
	}, {
	"a": Vector2(32, 1111),
	"b": Vector2(688, 1111),
	"off": 1.8,
	"on": 1.9,
	"phase": 0.92
	}],
	"seesaws": [{
	"angle": 20.0,
	"h": 70.0,
	"len": 316.0,
	"max": 20.0,
	"pos": Vector2(474, 844)
	}],
	"spikes": [],
	"stones": [[Vector2(430, 910), Vector2(518, 910), Vector2(518, 928), Vector2(430, 928)]]
	},
	# 521 (Kandidat 21: lift, Roboter Versuch 3)
	{
	"dough": [Rect2(20, 300, 680, 66), Rect2(20, 920, 680, 320), Rect2(20, 338, 32, 610), Rect2(214, 338, 486, 58), Rect2(214, 532, 486, 416), Rect2(369, 368, 331, 192)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(337, 470),
	"r": 27.0
	}, {
	"pos": Vector2(555, 700),
	"r": 27.0
	}, {
	"pos": Vector2(444, 764),
	"r": 30.0
	}, {
	"pos": Vector2(320, 1167),
	"r": 40.0
	}],
	"hero": {
	"pos": Vector2(324, 270),
	"r": 36.0
	},
	"hint": "Fahr mit dem Aufzug!",
	"lifts": [{
	"bottom": 912.0,
	"dir": 1,
	"phase": 0.26,
	"top": 516.0,
	"w": 150.0,
	"x": 133.0
	}],
	"spikes": [{
	"pos": Vector2(384, 1044),
	"r": 16.0
	}, {
	"pos": Vector2(210, 1036),
	"r": 16.0
	}],
	"stones": [[Vector2(36, 344), Vector2(230, 344), Vector2(230, 366), Vector2(36, 366)], [Vector2(214, 378), Vector2(389, 378), Vector2(389, 396), Vector2(214, 396)], [Vector2(369, 378), Vector2(389, 378), Vector2(389, 546), Vector2(369, 546)], [Vector2(214, 512), Vector2(369, 499), Vector2(369, 521), Vector2(214, 534)], [Vector2(289, 507), Vector2(299, 487), Vector2(309, 507)], [Vector2(50, 920), Vector2(216, 920), Vector2(216, 938), Vector2(50, 938)]]
	},
	# 522 (Kandidat 79: cannon, Roboter Versuch 3)
	{
	"cannons": [{
	"angle": -60.0,
	"pos": Vector2(634, 569),
	"power": 898.0
	}],
	"dough": [Rect2(20, 300, 680, 56), Rect2(20, 612, 680, 628), Rect2(20, 328, 110, 312)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(240, 462),
	"r": 25.0
	}, {
	"pos": Vector2(589, 892),
	"r": 31.0
	}, {
	"pos": Vector2(407, 999),
	"r": 33.0
	}, {
	"pos": Vector2(609, 1106),
	"r": 36.0
	}],
	"hero": {
	"pos": Vector2(547, 270),
	"r": 36.0
	},
	"hint": "Bumm! Flieg zur Kugel!",
	"spikes": [{
	"pos": Vector2(95, 811),
	"r": 16.0
	}, {
	"pos": Vector2(504, 758),
	"r": 16.0
	}],
	"stones": [[Vector2(588, 610), Vector2(680, 610), Vector2(680, 628), Vector2(588, 628)], [Vector2(130, 494), Vector2(280, 504), Vector2(280, 522), Vector2(130, 512)], [Vector2(130, 364), Vector2(280, 364), Vector2(280, 382), Vector2(130, 382)], [Vector2(250, 555), Vector2(594, 610), Vector2(594, 628), Vector2(250, 628)], [Vector2(271, 1049), Vector2(542, 1049), Vector2(542, 1075), Vector2(271, 1075)]]
	},
	# 523 (Kandidat 172: lift, Roboter Versuch 3)
	{
	"bees": [{
	"pos": Vector2(578, 500),
	"speed": 78.0
	}],
	"dough": [Rect2(20, 300, 680, 356), Rect2(187, 628, 513, 58), Rect2(187, 822, 513, 418), Rect2(334, 658, 366, 192)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(302, 760),
	"r": 24.0
	}, {
	"pos": Vector2(552, 819),
	"r": 27.0
	}, {
	"pos": Vector2(467, 976),
	"r": 34.0
	}, {
	"pos": Vector2(384, 1156),
	"r": 36.0
	}],
	"hero": {
	"pos": Vector2(486, 270),
	"r": 36.0
	},
	"hint": "Der Aufzug bringt dich hoch!",
	"lifts": [{
	"bottom": 1232.0,
	"dir": 1,
	"phase": 0.05,
	"top": 806.0,
	"w": 150.0,
	"x": 106.0
	}],
	"spikes": [{
	"pos": Vector2(579, 1053),
	"r": 16.0
	}],
	"stones": [[Vector2(9, 634), Vector2(203, 634), Vector2(203, 656), Vector2(9, 656)], [Vector2(187, 668), Vector2(354, 668), Vector2(354, 686), Vector2(187, 686)], [Vector2(334, 668), Vector2(354, 668), Vector2(354, 836), Vector2(334, 836)], [Vector2(187, 802), Vector2(334, 789), Vector2(334, 811), Vector2(187, 824)], [Vector2(254, 797), Vector2(264, 777), Vector2(274, 797)]]
	},
	# 524 (Kandidat 219: seesaw, Roboter Versuch 3)
	{
	"bees": [{
	"pos": Vector2(144, 768),
	"speed": 83.0
	}],
	"dough": [Rect2(20, 300, 680, 66), Rect2(20, 614, 680, 626), Rect2(20, 338, 209, 304), Rect2(646, 338, 54, 304)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(334, 535),
	"r": 28.0
	}, {
	"pos": Vector2(446, 741),
	"r": 34.0
	}, {
	"pos": Vector2(581, 1025),
	"r": 36.0
	}, {
	"pos": Vector2(414, 1031),
	"r": 41.0
	}],
	"hero": {
	"pos": Vector2(205, 270),
	"r": 36.0
	},
	"hint": "Hüpf auf die Wippe!",
	"seesaws": [{
	"angle": -20.0,
	"h": 68.0,
	"len": 307.0,
	"max": 20.0,
	"pos": Vector2(437, 546)
	}],
	"spikes": [{
	"pos": Vector2(288, 870),
	"r": 16.0
	}],
	"stones": [[Vector2(393, 610), Vector2(481, 610), Vector2(481, 628), Vector2(393, 628)], [Vector2(333, 1081), Vector2(495, 1081), Vector2(495, 1107), Vector2(333, 1107)], [Vector2(462, 1075), Vector2(700, 1075), Vector2(700, 1101), Vector2(462, 1101)]]
	},
	# 525 (Kandidat 251: lift, Roboter Versuch 3)
	{
	"dough": [Rect2(20, 300, 680, 334), Rect2(20, 606, 498, 58), Rect2(20, 800, 498, 440), Rect2(20, 636, 341, 192), Rect2(680, 606, 20, 634)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(202, 676),
	"r": 28.0
	}, {
	"pos": Vector2(393, 737),
	"r": 29.0
	}, {
	"pos": Vector2(277, 1154),
	"r": 36.0
	}, {
	"pos": Vector2(91, 1150),
	"r": 40.0
	}],
	"hero": {
	"pos": Vector2(233, 270),
	"r": 36.0
	},
	"hint": "Der Aufzug bringt dich hoch!",
	"lasers": [{
	"a": Vector2(32, 549),
	"b": Vector2(688, 549),
	"off": 1.4,
	"on": 1.5,
	"phase": 0.38
	}],
	"lifts": [{
	"bottom": 1232.0,
	"dir": -1,
	"phase": 0.8300000000000001,
	"top": 784.0,
	"w": 150.0,
	"x": 599.0
	}],
	"spikes": [],
	"stones": [[Vector2(502, 612), Vector2(696, 612), Vector2(696, 634), Vector2(502, 634)], [Vector2(341, 646), Vector2(518, 646), Vector2(518, 664), Vector2(341, 664)], [Vector2(341, 646), Vector2(361, 646), Vector2(361, 814), Vector2(341, 814)], [Vector2(518, 780), Vector2(361, 767), Vector2(361, 789), Vector2(518, 802)], [Vector2(421, 775), Vector2(431, 755), Vector2(441, 775)]]
	},
	# 526 (Kandidat 256: belt, Roboter Versuch 3)
	{
	"bees": [{
	"pos": Vector2(176, 785),
	"speed": 87.0
	}, {
	"pos": Vector2(369, 980),
	"speed": 78.0
	}],
	"belts": [{
	"a": Vector2(130, 462),
	"b": Vector2(537, 462),
	"speed": 166.0
	}],
	"dough": [Rect2(20, 300, 680, 44), Rect2(20, 610, 680, 630), Rect2(20, 462, 529, 176), Rect2(659, 462, 41, 176), Rect2(20, 316, 80, 174), Rect2(659, 316, 41, 174)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(365, 585),
	"r": 28.0
	}, {
	"pos": Vector2(604, 564),
	"r": 31.0
	}, {
	"pos": Vector2(237, 577),
	"r": 33.0
	}, {
	"pos": Vector2(222, 941),
	"r": 34.0
	}],
	"hero": {
	"pos": Vector2(185, 270),
	"r": 36.0
	},
	"hint": "Das Band trägt dich!",
	"spikes": [],
	"stones": []
	},
	# 527 (Kandidat 272: seesaw, cannon, Roboter Versuch 3)
	{
	"cannons": [{
	"angle": 60.0,
	"pos": Vector2(86, 1189),
	"power": 1077.0
	}],
	"dough": [Rect2(20, 300, 680, 66), Rect2(20, 614, 680, 322), Rect2(20, 1232, 680, 8), Rect2(569, 908, 131, 352), Rect2(20, 338, 140, 304), Rect2(562, 338, 138, 304)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(265, 530),
	"r": 24.0
	}, {
	"pos": Vector2(85, 591),
	"r": 30.0
	}, {
	"pos": Vector2(633, 731),
	"r": 34.0
	}, {
	"pos": Vector2(459, 1040),
	"r": 36.0
	}],
	"hero": {
	"pos": Vector2(593, 270),
	"r": 36.0
	},
	"hint": "Ab in die Kanone!",
	"seesaws": [{
	"angle": -20.0,
	"h": 70.0,
	"len": 292.0,
	"max": 20.0,
	"pos": Vector2(361, 544)
	}],
	"spikes": [{
	"pos": Vector2(390, 874),
	"r": 16.0
	}, {
	"pos": Vector2(138, 824),
	"r": 16.0
	}],
	"stones": [[Vector2(317, 610), Vector2(405, 610), Vector2(405, 628), Vector2(317, 628)], [Vector2(40, 1230), Vector2(132, 1230), Vector2(132, 1248), Vector2(40, 1248)], [Vector2(569, 1072), Vector2(419, 1082), Vector2(419, 1100), Vector2(569, 1090)], [Vector2(419, 942), Vector2(569, 942), Vector2(569, 960), Vector2(419, 960)], [Vector2(449, 1183), Vector2(126, 1230), Vector2(126, 1248), Vector2(449, 1248)]]
	},
	# 528 (Kandidat 357: belt, Roboter Versuch 2)
	{
	"belts": [{
	"a": Vector2(491, 489),
	"b": Vector2(142, 489),
	"speed": 157.0
	}],
	"dough": [Rect2(20, 300, 680, 71), Rect2(20, 610, 680, 630), Rect2(130, 489, 570, 149), Rect2(521, 343, 179, 174)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(75, 564),
	"r": 28.0
	}, {
	"pos": Vector2(464, 710),
	"r": 26.0
	}, {
	"pos": Vector2(225, 786),
	"r": 36.0
	}, {
	"pos": Vector2(218, 919),
	"r": 34.0
	}, {
	"pos": Vector2(311, 967),
	"r": 44.0
	}, {
	"pos": Vector2(601, 974),
	"r": 44.0
	}],
	"hero": {
	"pos": Vector2(187, 270),
	"r": 36.0
	},
	"hint": "Ab aufs Förderband!",
	"lasers": [{
	"a": Vector2(32, 1116),
	"b": Vector2(688, 1116),
	"off": 1.7,
	"on": 1.3,
	"phase": 1.8
	}, {
	"a": Vector2(32, 1061),
	"b": Vector2(688, 1061),
	"off": 1.6,
	"on": 1.9,
	"phase": 0.71
	}],
	"spikes": [],
	"stones": [[Vector2(338, 760), Vector2(590, 760), Vector2(590, 786), Vector2(338, 786)]]
	},
	# 529 (Kandidat 376: seesaw, seesaw, Roboter Versuch 3)
	{
	"bees": [{
	"pos": Vector2(545, 1137),
	"speed": 77.0
	}],
	"dough": [Rect2(20, 300, 680, 66), Rect2(20, 614, 680, 32), Rect2(20, 914, 680, 326), Rect2(20, 618, 173, 324), Rect2(613, 618, 87, 324), Rect2(20, 338, 155, 304), Rect2(599, 338, 101, 304)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(280, 541),
	"r": 26.0
	}, {
	"pos": Vector2(298, 837),
	"r": 26.0
	}, {
	"pos": Vector2(103, 1140),
	"r": 31.0
	}, {
	"pos": Vector2(385, 1162),
	"r": 33.0
	}],
	"hero": {
	"pos": Vector2(430, 270),
	"r": 36.0
	},
	"hint": "Hüpf auf die Wippe!",
	"seesaws": [{
	"angle": -20.0,
	"h": 63.0,
	"len": 314.0,
	"max": 20.0,
	"pos": Vector2(387, 551)
	}, {
	"angle": -20.0,
	"h": 66.0,
	"len": 310.0,
	"max": 20.0,
	"pos": Vector2(403, 848)
	}],
	"spikes": [{
	"pos": Vector2(229, 1088),
	"r": 16.0
	}],
	"stones": [[Vector2(343, 610), Vector2(431, 610), Vector2(431, 628), Vector2(343, 628)], [Vector2(359, 910), Vector2(447, 910), Vector2(447, 928), Vector2(359, 928)]]
	},
	# 530 (Kandidat 128: cannon, seesaw, seesaw, Roboter Versuch 4)
	{
	"cannons": [{
	"angle": -65.0,
	"pos": Vector2(634, 569),
	"power": 1067.0
	}],
	"dough": [Rect2(20, 300, 680, 56), Rect2(20, 612, 680, 34), Rect2(20, 914, 680, 32), Rect2(20, 918, 73, 344), Rect2(523, 918, 177, 344), Rect2(20, 618, 39, 324), Rect2(486, 618, 214, 324), Rect2(20, 328, 126, 312)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(256, 459),
	"r": 27.0
	}, {
	"pos": Vector2(164, 838),
	"r": 30.0
	}, {
	"pos": Vector2(418, 1161),
	"r": 34.0
	}],
	"hero": {
	"pos": Vector2(394, 270),
	"r": 36.0
	},
	"hint": "Ab in die Kanone!",
	"seesaws": [{
	"angle": -20.0,
	"h": 66.0,
	"len": 317.0,
	"max": 20.0,
	"pos": Vector2(272, 848)
	}, {
	"angle": 20.0,
	"h": 64.0,
	"len": 320.0,
	"max": 20.0,
	"pos": Vector2(308, 1170)
	}],
	"stones": [[Vector2(588, 610), Vector2(680, 610), Vector2(680, 628), Vector2(588, 628)], [Vector2(146, 491), Vector2(296, 501), Vector2(296, 519), Vector2(146, 509)], [Vector2(146, 361), Vector2(296, 361), Vector2(296, 379), Vector2(146, 379)], [Vector2(266, 569), Vector2(594, 610), Vector2(594, 628), Vector2(266, 628)], [Vector2(228, 910), Vector2(316, 910), Vector2(316, 928), Vector2(228, 928)], [Vector2(264, 1230), Vector2(352, 1230), Vector2(352, 1248), Vector2(264, 1248)]]
	},
	# 531 (Kandidat 205: lift, Roboter Versuch 3)
	{
	"bees": [{
	"pos": Vector2(571, 532),
	"speed": 91.0
	}],
	"dough": [Rect2(20, 300, 680, 337), Rect2(20, 609, 28, 631), Rect2(210, 609, 490, 58), Rect2(210, 803, 490, 437), Rect2(367, 639, 333, 192)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(501, 671),
	"r": 23.0
	}, {
	"pos": Vector2(335, 740),
	"r": 30.0
	}, {
	"pos": Vector2(614, 880),
	"r": 33.0
	}, {
	"pos": Vector2(434, 984),
	"r": 37.0
	}, {
	"pos": Vector2(366, 1117),
	"r": 36.0
	}],
	"hero": {
	"pos": Vector2(544, 270),
	"r": 36.0
	},
	"hint": "Fahr mit dem Aufzug!",
	"lifts": [{
	"bottom": 1232.0,
	"dir": 1,
	"phase": 0.03,
	"top": 787.0,
	"w": 150.0,
	"x": 129.0
	}],
	"spikes": [{
	"pos": Vector2(554, 1156),
	"r": 16.0
	}],
	"stones": [[Vector2(32, 615), Vector2(226, 615), Vector2(226, 637), Vector2(32, 637)], [Vector2(210, 649), Vector2(387, 649), Vector2(387, 667), Vector2(210, 667)], [Vector2(367, 649), Vector2(387, 649), Vector2(387, 817), Vector2(367, 817)], [Vector2(210, 783), Vector2(367, 770), Vector2(367, 792), Vector2(210, 805)], [Vector2(287, 778), Vector2(297, 758), Vector2(307, 778)]]
	},
	# 532 (Kandidat 211: seesaw, Roboter Versuch 3)
	{
	"dough": [Rect2(20, 300, 680, 346), Rect2(20, 914, 680, 326), Rect2(20, 618, 103, 324), Rect2(524, 618, 176, 324)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(581, 483),
	"r": 25.0
	}, {
	"pos": Vector2(101, 496),
	"r": 26.0
	}, {
	"pos": Vector2(419, 829),
	"r": 31.0
	}, {
	"pos": Vector2(340, 1071),
	"r": 31.0
	}, {
	"pos": Vector2(94, 1155),
	"r": 40.0
	}],
	"hero": {
	"pos": Vector2(470, 270),
	"r": 36.0
	},
	"hint": "Wippe, wippe!",
	"seesaws": [{
	"angle": 20.0,
	"h": 71.0,
	"len": 291.0,
	"max": 20.0,
	"pos": Vector2(324, 843)
	}],
	"spikes": [{
	"pos": Vector2(228, 1172),
	"r": 16.0
	}, {
	"pos": Vector2(389, 527),
	"r": 16.0
	}],
	"stones": [[Vector2(461, 533), Vector2(700, 533), Vector2(700, 559), Vector2(461, 559)], [Vector2(20, 546), Vector2(181, 546), Vector2(181, 572), Vector2(20, 572)], [Vector2(280, 910), Vector2(368, 910), Vector2(368, 928), Vector2(280, 928)]]
	},
	# 533 (Kandidat 263: seesaw, Roboter Versuch 3)
	{
	"bees": [{
	"pos": Vector2(123, 969),
	"speed": 90.0
	}],
	"dough": [Rect2(20, 300, 680, 346), Rect2(20, 914, 680, 326), Rect2(20, 618, 192, 324), Rect2(630, 618, 70, 324)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(473, 529),
	"r": 30.0
	}, {
	"pos": Vector2(198, 416),
	"r": 28.0
	}, {
	"pos": Vector2(317, 833),
	"r": 33.0
	}, {
	"pos": Vector2(491, 1010),
	"r": 37.0
	}, {
	"pos": Vector2(585, 1180),
	"r": 40.0
	}],
	"hero": {
	"pos": Vector2(345, 270),
	"r": 36.0
	},
	"hint": "Hüpf auf die Wippe!",
	"seesaws": [{
	"angle": -20.0,
	"h": 70.0,
	"len": 308.0,
	"max": 20.0,
	"pos": Vector2(421, 844)
	}],
	"spikes": [{
	"pos": Vector2(176, 1151),
	"r": 16.0
	}],
	"stones": [[Vector2(75, 466), Vector2(320, 466), Vector2(320, 492), Vector2(75, 492)], [Vector2(377, 910), Vector2(465, 910), Vector2(465, 928), Vector2(377, 928)]]
	},
	# 534 (Kandidat 337: seesaw, Roboter Versuch 3)
	{
	"dough": [Rect2(20, 300, 680, 66), Rect2(20, 614, 680, 626), Rect2(20, 338, 59, 304), Rect2(484, 338, 216, 304)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(225, 746),
	"r": 27.0
	}, {
	"pos": Vector2(379, 534),
	"r": 32.0
	}, {
	"pos": Vector2(582, 688),
	"r": 34.0
	}, {
	"pos": Vector2(145, 771),
	"r": 37.0
	}, {
	"pos": Vector2(249, 1027),
	"r": 48.0
	}],
	"hero": {
	"pos": Vector2(374, 270),
	"r": 36.0
	},
	"hint": "Wippe, wippe!",
	"seesaws": [{
	"angle": 20.0,
	"h": 66.0,
	"len": 295.0,
	"max": 20.0,
	"pos": Vector2(282, 548)
	}],
	"spikes": [{
	"pos": Vector2(602, 868),
	"r": 16.0
	}, {
	"pos": Vector2(570, 1076),
	"r": 16.0
	}],
	"stones": [[Vector2(238, 610), Vector2(326, 610), Vector2(326, 628), Vector2(238, 628)]]
	},
	# 535 (Kandidat 114: lift, Roboter Versuch 4)
	{
	"dough": [Rect2(20, 300, 680, 79), Rect2(20, 920, 680, 320), Rect2(20, 351, 502, 58), Rect2(20, 545, 502, 403), Rect2(20, 381, 354, 192), Rect2(684, 351, 16, 597)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(406, 483),
	"r": 26.0
	}, {
	"pos": Vector2(216, 662),
	"r": 34.0
	}, {
	"pos": Vector2(523, 1032),
	"r": 36.0
	}, {
	"pos": Vector2(153, 1115),
	"r": 39.0
	}],
	"hero": {
	"pos": Vector2(362, 270),
	"r": 36.0
	},
	"hint": "Fahr mit dem Aufzug!",
	"lifts": [{
	"bottom": 912.0,
	"dir": -1,
	"phase": 0.76,
	"top": 529.0,
	"w": 150.0,
	"x": 603.0
	}],
	"spikes": [],
	"stones": [[Vector2(506, 357), Vector2(700, 357), Vector2(700, 379), Vector2(506, 379)], [Vector2(354, 391), Vector2(522, 391), Vector2(522, 409), Vector2(354, 409)], [Vector2(354, 391), Vector2(374, 391), Vector2(374, 559), Vector2(354, 559)], [Vector2(522, 525), Vector2(374, 512), Vector2(374, 534), Vector2(522, 547)], [Vector2(434, 520), Vector2(444, 500), Vector2(454, 520)], [Vector2(520, 920), Vector2(686, 920), Vector2(686, 938), Vector2(520, 938)]]
	},
	# 536 (Kandidat 159: lift, Roboter Versuch 3)
	{
	"dough": [Rect2(20, 300, 680, 64), Rect2(20, 920, 680, 320), Rect2(20, 336, 11, 612), Rect2(193, 336, 507, 58), Rect2(193, 530, 507, 418), Rect2(337, 366, 363, 192)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(305, 468),
	"r": 26.0
	}, {
	"pos": Vector2(587, 612),
	"r": 33.0
	}, {
	"pos": Vector2(540, 759),
	"r": 32.0
	}, {
	"pos": Vector2(585, 896),
	"r": 35.0
	}, {
	"pos": Vector2(217, 1052),
	"r": 43.0
	}, {
	"pos": Vector2(422, 1079),
	"r": 44.0
	}],
	"hero": {
	"pos": Vector2(360, 270),
	"r": 36.0
	},
	"hint": "Der Aufzug bringt dich hoch!",
	"lifts": [{
	"bottom": 912.0,
	"dir": 1,
	"phase": 0.18,
	"top": 514.0,
	"w": 150.0,
	"x": 112.0
	}],
	"spikes": [{
	"pos": Vector2(613, 1064),
	"r": 16.0
	}, {
	"pos": Vector2(542, 464),
	"r": 16.0
	}],
	"stones": [[Vector2(15, 342), Vector2(209, 342), Vector2(209, 364), Vector2(15, 364)], [Vector2(193, 376), Vector2(357, 376), Vector2(357, 394), Vector2(193, 394)], [Vector2(337, 376), Vector2(357, 376), Vector2(357, 544), Vector2(337, 544)], [Vector2(193, 510), Vector2(337, 498), Vector2(337, 520), Vector2(193, 532)], [Vector2(257, 506), Vector2(267, 486), Vector2(277, 506)], [Vector2(29, 920), Vector2(195, 920), Vector2(195, 938), Vector2(29, 938)]]
	},
	# 537 (Kandidat 170: cannon, Roboter Versuch 3)
	{
	"bees": [{
	"pos": Vector2(143, 382),
	"speed": 89.0
	}],
	"cannons": [{
	"angle": 60.0,
	"pos": Vector2(86, 1189),
	"power": 1077.0
	}],
	"dough": [Rect2(20, 300, 680, 636), Rect2(20, 1232, 680, 8), Rect2(617, 908, 83, 352)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(613, 494),
	"r": 27.0
	}, {
	"pos": Vector2(380, 484),
	"r": 34.0
	}, {
	"pos": Vector2(451, 665),
	"r": 31.0
	}, {
	"pos": Vector2(507, 1040),
	"r": 34.0
	}],
	"hero": {
	"pos": Vector2(366, 270),
	"r": 36.0
	},
	"hint": "Ab in die Kanone!",
	"lasers": [{
	"a": Vector2(32, 798),
	"b": Vector2(688, 798),
	"off": 1.6,
	"on": 1.5,
	"phase": 0.58
	}],
	"spikes": [],
	"stones": [[Vector2(40, 1230), Vector2(132, 1230), Vector2(132, 1248), Vector2(40, 1248)], [Vector2(617, 1072), Vector2(467, 1082), Vector2(467, 1100), Vector2(617, 1090)], [Vector2(467, 942), Vector2(617, 942), Vector2(617, 960), Vector2(467, 960)], [Vector2(497, 1174), Vector2(126, 1230), Vector2(126, 1248), Vector2(497, 1248)]]
	},
	# 538 (Kandidat 221: lift, Roboter Versuch 3)
	{
	"dough": [Rect2(20, 300, 680, 54), Rect2(20, 920, 680, 320), Rect2(20, 326, 30, 622), Rect2(212, 326, 488, 58), Rect2(212, 520, 488, 428), Rect2(370, 356, 330, 192)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(590, 391),
	"r": 27.0
	}, {
	"pos": Vector2(338, 457),
	"r": 30.0
	}, {
	"pos": Vector2(500, 584),
	"r": 33.0
	}, {
	"pos": Vector2(461, 929),
	"r": 36.0
	}, {
	"pos": Vector2(616, 1060),
	"r": 36.0
	}, {
	"pos": Vector2(590, 1160),
	"r": 40.0
	}],
	"hero": {
	"pos": Vector2(299, 270),
	"r": 36.0
	},
	"hint": "Fahr mit dem Aufzug!",
	"lifts": [{
	"bottom": 912.0,
	"dir": 1,
	"phase": 0.61,
	"top": 504.0,
	"w": 150.0,
	"x": 131.0
	}],
	"spikes": [{
	"pos": Vector2(288, 1046),
	"r": 16.0
	}, {
	"pos": Vector2(459, 1089),
	"r": 16.0
	}],
	"stones": [[Vector2(34, 332), Vector2(228, 332), Vector2(228, 354), Vector2(34, 354)], [Vector2(212, 366), Vector2(390, 366), Vector2(390, 384), Vector2(212, 384)], [Vector2(370, 366), Vector2(390, 366), Vector2(390, 534), Vector2(370, 534)], [Vector2(212, 500), Vector2(370, 487), Vector2(370, 509), Vector2(212, 522)], [Vector2(290, 495), Vector2(300, 475), Vector2(310, 495)], [Vector2(48, 920), Vector2(214, 920), Vector2(214, 938), Vector2(48, 938)]]
	},
	# 539 (Kandidat 235: lift, Roboter Versuch 3)
	{
	"dough": [Rect2(20, 300, 680, 59), Rect2(20, 920, 680, 320), Rect2(20, 331, 513, 58), Rect2(20, 525, 513, 423), Rect2(20, 361, 373, 192)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(152, 491),
	"r": 28.0
	}, {
	"pos": Vector2(425, 464),
	"r": 30.0
	}, {
	"pos": Vector2(451, 664),
	"r": 32.0
	}, {
	"pos": Vector2(100, 820),
	"r": 34.0
	}],
	"hero": {
	"pos": Vector2(204, 270),
	"r": 36.0
	},
	"hint": "Der Aufzug bringt dich hoch!",
	"lasers": [{
	"a": Vector2(32, 1070),
	"b": Vector2(688, 1070),
	"off": 1.3,
	"on": 1.7,
	"phase": 1.34
	}],
	"lifts": [{
	"bottom": 912.0,
	"dir": -1,
	"phase": 0.02,
	"top": 509.0,
	"w": 150.0,
	"x": 614.0
	}],
	"spikes": [{
	"pos": Vector2(202, 1174),
	"r": 16.0
	}],
	"stones": [[Vector2(517, 337), Vector2(711, 337), Vector2(711, 359), Vector2(517, 359)], [Vector2(373, 371), Vector2(533, 371), Vector2(533, 389), Vector2(373, 389)], [Vector2(373, 371), Vector2(393, 371), Vector2(393, 539), Vector2(373, 539)], [Vector2(533, 505), Vector2(393, 493), Vector2(393, 515), Vector2(533, 527)], [Vector2(453, 501), Vector2(463, 481), Vector2(473, 501)], [Vector2(531, 920), Vector2(697, 920), Vector2(697, 938), Vector2(531, 938)]]
	},
	# 540 (Kandidat 243: cannon, Roboter Versuch 4)
	{
	"cannons": [{
	"angle": 40.0,
	"pos": Vector2(86, 869),
	"power": 1115.0
	}],
	"dough": [Rect2(20, 300, 680, 56), Rect2(20, 912, 680, 328), Rect2(634, 328, 66, 612)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(524, 562),
	"r": 25.0
	}, {
	"pos": Vector2(307, 999),
	"r": 27.0
	}, {
	"pos": Vector2(555, 1037),
	"r": 29.0
	}, {
	"pos": Vector2(87, 1130),
	"r": 33.0
	}],
	"hero": {
	"pos": Vector2(330, 270),
	"r": 36.0
	},
	"hint": "Bumm! Flieg zur Kugel!",
	"spikes": [],
	"stones": [[Vector2(40, 910), Vector2(132, 910), Vector2(132, 928), Vector2(40, 928)], [Vector2(634, 594), Vector2(484, 604), Vector2(484, 622), Vector2(634, 612)], [Vector2(484, 464), Vector2(634, 464), Vector2(634, 482), Vector2(484, 482)], [Vector2(514, 863), Vector2(126, 910), Vector2(126, 928), Vector2(514, 928)], [Vector2(429, 1087), Vector2(681, 1087), Vector2(681, 1113), Vector2(429, 1113)]]
	},
	# 541 (Kandidat 395: seesaw, belt, Roboter Versuch 4)
	{
	"belts": [{
	"a": Vector2(577, 770),
	"b": Vector2(180, 770),
	"speed": 184.0
	}],
	"dough": [Rect2(20, 300, 680, 66), Rect2(20, 614, 680, 38), Rect2(20, 910, 680, 330), Rect2(20, 770, 38, 168), Rect2(168, 770, 532, 168), Rect2(20, 624, 38, 174), Rect2(607, 624, 93, 174), Rect2(20, 338, 228, 304), Rect2(692, 338, 8, 304)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(353, 546),
	"r": 24.0
	}, {
	"pos": Vector2(113, 864),
	"r": 31.0
	}, {
	"pos": Vector2(310, 1112),
	"r": 35.0
	}, {
	"pos": Vector2(158, 1150),
	"r": 36.0
	}],
	"hero": {
	"pos": Vector2(194, 270),
	"r": 36.0
	},
	"hint": "Wippe, wippe!",
	"seesaws": [{
	"angle": -20.0,
	"h": 62.0,
	"len": 334.0,
	"max": 20.0,
	"pos": Vector2(470, 552)
	}],
	"spikes": [],
	"stones": [[Vector2(426, 610), Vector2(514, 610), Vector2(514, 628), Vector2(426, 628)], [Vector2(226, 1162), Vector2(394, 1162), Vector2(394, 1188), Vector2(226, 1188)]]
	},
	# 542 (Kandidat 365: belt, Roboter Versuch 3)
	{
	"belts": [{
	"a": Vector2(497, 760),
	"b": Vector2(158, 760),
	"speed": 190.0
	}],
	"dough": [Rect2(20, 300, 680, 342), Rect2(20, 910, 680, 330), Rect2(20, 760, 16, 178), Rect2(146, 760, 554, 178), Rect2(20, 614, 16, 174), Rect2(528, 614, 172, 174)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(442, 387),
	"r": 26.0
	}, {
	"pos": Vector2(590, 493),
	"r": 31.0
	}, {
	"pos": Vector2(142, 531),
	"r": 33.0
	}, {
	"pos": Vector2(91, 864),
	"r": 34.0
	}, {
	"pos": Vector2(567, 877),
	"r": 44.0
	}],
	"hero": {
	"pos": Vector2(145, 270),
	"r": 36.0
	},
	"hint": "Ab aufs Förderband!",
	"spikes": [{
	"pos": Vector2(199, 1069),
	"r": 16.0
	}, {
	"pos": Vector2(415, 1041),
	"r": 16.0
	}, {
	"pos": Vector2(603, 1049),
	"r": 16.0
	}],
	"stones": [[Vector2(481, 543), Vector2(700, 543), Vector2(700, 569), Vector2(481, 569)]]
	},
	# 543 (Kandidat 44: lift, Roboter Versuch 4)
	{
	"dough": [Rect2(20, 300, 680, 78), Rect2(20, 920, 680, 320), Rect2(20, 350, 516, 58), Rect2(20, 544, 516, 404), Rect2(20, 380, 363, 192)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(415, 482),
	"r": 29.0
	}, {
	"pos": Vector2(176, 526),
	"r": 29.0
	}, {
	"pos": Vector2(450, 878),
	"r": 31.0
	}, {
	"pos": Vector2(602, 1131),
	"r": 41.0
	}, {
	"pos": Vector2(101, 1117),
	"r": 47.0
	}, {
	"pos": Vector2(359, 1121),
	"r": 49.0
	}],
	"hero": {
	"pos": Vector2(122, 270),
	"r": 36.0
	},
	"hint": "Fahr mit dem Aufzug!",
	"lifts": [{
	"bottom": 912.0,
	"dir": -1,
	"phase": 0.61,
	"top": 528.0,
	"w": 150.0,
	"x": 617.0
	}],
	"spikes": [],
	"stones": [[Vector2(520, 356), Vector2(714, 356), Vector2(714, 378), Vector2(520, 378)], [Vector2(363, 390), Vector2(536, 390), Vector2(536, 408), Vector2(363, 408)], [Vector2(363, 390), Vector2(383, 390), Vector2(383, 558), Vector2(363, 558)], [Vector2(536, 524), Vector2(383, 511), Vector2(383, 533), Vector2(536, 546)], [Vector2(443, 519), Vector2(453, 499), Vector2(463, 519)], [Vector2(534, 920), Vector2(700, 920), Vector2(700, 938), Vector2(534, 938)]]
	},
	# 544 (Kandidat 50: lift, Roboter Versuch 4)
	{
	"bees": [{
	"pos": Vector2(473, 441),
	"speed": 95.0
	}],
	"dough": [Rect2(20, 300, 680, 338), Rect2(189, 610, 511, 58), Rect2(189, 804, 511, 436), Rect2(342, 640, 358, 192)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(481, 641),
	"r": 24.0
	}, {
	"pos": Vector2(310, 742),
	"r": 28.0
	}, {
	"pos": Vector2(523, 722),
	"r": 30.0
	}, {
	"pos": Vector2(345, 989),
	"r": 32.0
	}],
	"hero": {
	"pos": Vector2(395, 270),
	"r": 36.0
	},
	"hint": "Der Aufzug bringt dich hoch!",
	"lifts": [{
	"bottom": 1232.0,
	"dir": 1,
	"phase": 0.71,
	"top": 788.0,
	"w": 150.0,
	"x": 108.0
	}],
	"stones": [[Vector2(11, 616), Vector2(205, 616), Vector2(205, 638), Vector2(11, 638)], [Vector2(189, 650), Vector2(362, 650), Vector2(362, 668), Vector2(189, 668)], [Vector2(342, 650), Vector2(362, 650), Vector2(362, 818), Vector2(342, 818)], [Vector2(189, 784), Vector2(342, 771), Vector2(342, 793), Vector2(189, 806)], [Vector2(262, 779), Vector2(272, 759), Vector2(282, 779)]]
	},
	# 545 (Kandidat 191: lift, belt, Roboter Versuch 4)
	{
	"belts": [{
	"a": Vector2(490, 1068),
	"b": Vector2(179, 1068),
	"speed": 171.0
	}],
	"dough": [Rect2(20, 300, 680, 54), Rect2(20, 920, 680, 30), Rect2(20, 1230, 680, 10), Rect2(20, 1068, 37, 190), Rect2(167, 1068, 533, 190), Rect2(20, 922, 37, 174), Rect2(520, 922, 180, 174), Rect2(20, 326, 512, 58), Rect2(20, 520, 512, 428), Rect2(20, 356, 373, 192)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(425, 459),
	"r": 26.0
	}, {
	"pos": Vector2(306, 531),
	"r": 30.0
	}, {
	"pos": Vector2(306, 809),
	"r": 31.0
	}, {
	"pos": Vector2(112, 1184),
	"r": 34.0
	}],
	"hero": {
	"pos": Vector2(527, 270),
	"r": 36.0
	},
	"hint": "Fahr mit dem Aufzug!",
	"lifts": [{
	"bottom": 912.0,
	"dir": -1,
	"phase": 0.35000000000000003,
	"top": 504.0,
	"w": 150.0,
	"x": 613.0
	}],
	"spikes": [{
	"pos": Vector2(180, 685),
	"r": 16.0
	}],
	"stones": [[Vector2(516, 332), Vector2(710, 332), Vector2(710, 354), Vector2(516, 354)], [Vector2(373, 366), Vector2(532, 366), Vector2(532, 384), Vector2(373, 384)], [Vector2(373, 366), Vector2(393, 366), Vector2(393, 534), Vector2(373, 534)], [Vector2(532, 500), Vector2(393, 488), Vector2(393, 510), Vector2(532, 522)], [Vector2(453, 496), Vector2(463, 476), Vector2(473, 496)], [Vector2(530, 920), Vector2(696, 920), Vector2(696, 938), Vector2(530, 938)]]
	},
	# 546 (Kandidat 208: belt, Roboter Versuch 4)
	{
	"belts": [{
	"a": Vector2(228, 1043),
	"b": Vector2(575, 1043),
	"speed": 170.0
	}],
	"dough": [Rect2(20, 300, 680, 625), Rect2(20, 1230, 680, 10), Rect2(20, 1043, 567, 215), Rect2(20, 897, 178, 174)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(526, 489),
	"r": 27.0
	}, {
	"pos": Vector2(608, 684),
	"r": 33.0
	}, {
	"pos": Vector2(435, 755),
	"r": 32.0
	}, {
	"pos": Vector2(642, 1184),
	"r": 38.0
	}],
	"hero": {
	"pos": Vector2(215, 270),
	"r": 36.0
	},
	"hint": "Ab aufs Förderband!",
	"spikes": [{
	"pos": Vector2(271, 516),
	"r": 16.0
	}],
	"stones": [[Vector2(415, 539), Vector2(636, 539), Vector2(636, 565), Vector2(415, 565)], [Vector2(516, 734), Vector2(700, 734), Vector2(700, 760), Vector2(516, 760)]]
	},
	# 547 (Kandidat 248: belt, lift, Roboter Versuch 4)
	{
	"belts": [{
	"a": Vector2(180, 459),
	"b": Vector2(573, 459),
	"speed": 188.0
	}],
	"dough": [Rect2(20, 300, 680, 41), Rect2(20, 610, 680, 45), Rect2(20, 627, 489, 58), Rect2(20, 821, 489, 419), Rect2(20, 657, 335, 192), Rect2(671, 627, 29, 613), Rect2(20, 459, 565, 179), Rect2(20, 313, 130, 174)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(640, 564),
	"r": 27.0
	}, {
	"pos": Vector2(387, 759),
	"r": 28.0
	}, {
	"pos": Vector2(229, 946),
	"r": 35.0
	}, {
	"pos": Vector2(399, 983),
	"r": 43.0
	}],
	"hero": {
	"pos": Vector2(254, 270),
	"r": 36.0
	},
	"hint": "Fahr mit dem Aufzug!",
	"lifts": [{
	"bottom": 1232.0,
	"dir": -1,
	"phase": 1.0,
	"top": 805.0,
	"w": 150.0,
	"x": 590.0
	}],
	"spikes": [{
	"pos": Vector2(123, 861),
	"r": 16.0
	}],
	"stones": [[Vector2(493, 633), Vector2(687, 633), Vector2(687, 655), Vector2(493, 655)], [Vector2(335, 667), Vector2(509, 667), Vector2(509, 685), Vector2(335, 685)], [Vector2(335, 667), Vector2(355, 667), Vector2(355, 835), Vector2(335, 835)], [Vector2(509, 801), Vector2(355, 788), Vector2(355, 810), Vector2(509, 823)], [Vector2(415, 796), Vector2(425, 776), Vector2(435, 796)]]
	},
	# 548 (Kandidat 302: cannon, seesaw, Roboter Versuch 4)
	{
	"cannons": [{
	"angle": -60.0,
	"pos": Vector2(634, 569),
	"power": 866.0
	}],
	"dough": [Rect2(20, 300, 680, 56), Rect2(20, 612, 680, 34), Rect2(20, 914, 680, 326), Rect2(20, 618, 30, 324), Rect2(457, 618, 243, 324), Rect2(20, 328, 124, 312)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(254, 469),
	"r": 29.0
	}, {
	"pos": Vector2(352, 833),
	"r": 27.0
	}, {
	"pos": Vector2(640, 1128),
	"r": 37.0
	}, {
	"pos": Vector2(525, 1172),
	"r": 42.0
	}],
	"hero": {
	"pos": Vector2(125, 270),
	"r": 36.0
	},
	"hint": "Ab in die Kanone!",
	"seesaws": [{
	"angle": 20.0,
	"h": 68.0,
	"len": 297.0,
	"max": 20.0,
	"pos": Vector2(253, 846)
	}],
	"spikes": [{
	"pos": Vector2(396, 1109),
	"r": 16.0
	}],
	"stones": [[Vector2(588, 610), Vector2(680, 610), Vector2(680, 628), Vector2(588, 628)], [Vector2(144, 501), Vector2(294, 511), Vector2(294, 529), Vector2(144, 519)], [Vector2(144, 371), Vector2(294, 371), Vector2(294, 389), Vector2(144, 389)], [Vector2(264, 563), Vector2(594, 610), Vector2(594, 628), Vector2(264, 628)], [Vector2(209, 910), Vector2(297, 910), Vector2(297, 928), Vector2(209, 928)]]
	},
	# 549 (Kandidat 317: belt, seesaw, Roboter Versuch 3)
	{
	"bees": [{
	"pos": Vector2(332, 854),
	"speed": 93.0
	}],
	"belts": [{
	"a": Vector2(204, 472),
	"b": Vector2(550, 472),
	"speed": 165.0
	}],
	"dough": [Rect2(20, 300, 680, 54), Rect2(20, 610, 680, 336), Rect2(20, 918, 59, 344), Rect2(518, 918, 182, 344), Rect2(20, 472, 542, 166), Rect2(672, 472, 28, 166), Rect2(20, 326, 154, 174), Rect2(671, 326, 29, 28), Rect2(672, 326, 28, 174)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(617, 564),
	"r": 23.0
	}, {
	"pos": Vector2(84, 653),
	"r": 30.0
	}, {
	"pos": Vector2(434, 679),
	"r": 30.0
	}, {
	"pos": Vector2(413, 1159),
	"r": 34.0
	}],
	"hero": {
	"pos": Vector2(575, 270),
	"r": 36.0
	},
	"hint": "Hüpf auf die Wippe!",
	"seesaws": [{
	"angle": 20.0,
	"h": 68.0,
	"len": 329.0,
	"max": 20.0,
	"pos": Vector2(299, 1166)
	}],
	"spikes": [{
	"pos": Vector2(102, 805),
	"r": 16.0
	}, {
	"pos": Vector2(265, 705),
	"r": 16.0
	}, {
	"pos": Vector2(605, 872),
	"r": 16.0
	}],
	"stones": [[Vector2(255, 1230), Vector2(343, 1230), Vector2(343, 1248), Vector2(255, 1248)]]
	},
	# 550 (Kandidat 25: belt, Roboter Versuch 4)
	{
	"bees": [{
	"pos": Vector2(359, 1018),
	"speed": 79.0
	}],
	"belts": [{
	"a": Vector2(134, 473),
	"b": Vector2(548, 473),
	"speed": 152.0
	}],
	"dough": [Rect2(20, 300, 680, 55), Rect2(20, 610, 680, 630), Rect2(20, 473, 540, 165), Rect2(670, 473, 30, 165), Rect2(20, 327, 84, 174), Rect2(669, 327, 31, 28), Rect2(670, 327, 30, 174)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(380, 630),
	"r": 25.0
	}, {
	"pos": Vector2(615, 564),
	"r": 27.0
	}, {
	"pos": Vector2(90, 836),
	"r": 30.0
	}, {
	"pos": Vector2(571, 792),
	"r": 33.0
	}, {
	"pos": Vector2(316, 753),
	"r": 42.0
	}],
	"hero": {
	"pos": Vector2(239, 270),
	"r": 36.0
	},
	"hint": "Das Band trägt dich!",
	"stones": [[Vector2(447, 842), Vector2(695, 842), Vector2(695, 868), Vector2(447, 868)]]
	},
	# 551 (Kandidat 26: belt, seesaw, Roboter Versuch 4)
	{
	"bees": [{
	"pos": Vector2(457, 1069),
	"speed": 84.0
	}],
	"belts": [{
	"a": Vector2(157, 476),
	"b": Vector2(557, 476),
	"speed": 185.0
	}],
	"dough": [Rect2(20, 300, 680, 58), Rect2(20, 610, 680, 36), Rect2(20, 914, 680, 326), Rect2(20, 618, 189, 324), Rect2(638, 618, 62, 324), Rect2(20, 476, 549, 162), Rect2(679, 476, 21, 162), Rect2(20, 330, 107, 174), Rect2(679, 330, 21, 174)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(624, 564),
	"r": 24.0
	}, {
	"pos": Vector2(314, 839),
	"r": 26.0
	}, {
	"pos": Vector2(120, 861),
	"r": 34.0
	}, {
	"pos": Vector2(263, 1049),
	"r": 38.0
	}, {
	"pos": Vector2(205, 1134),
	"r": 38.0
	}],
	"hero": {
	"pos": Vector2(321, 270),
	"r": 36.0
	},
	"hint": "Wippe, wippe!",
	"seesaws": [{
	"angle": -20.0,
	"h": 66.0,
	"len": 319.0,
	"max": 20.0,
	"pos": Vector2(423, 848)
	}],
	"stones": [[Vector2(379, 910), Vector2(467, 910), Vector2(467, 928), Vector2(379, 928)]]
	},
	# 552 (Kandidat 65: belt, Roboter Versuch 4)
	{
	"bees": [{
	"pos": Vector2(402, 1096),
	"speed": 95.0
	}],
	"belts": [{
	"a": Vector2(165, 764),
	"b": Vector2(542, 764),
	"speed": 185.0
	}],
	"dough": [Rect2(20, 300, 680, 346), Rect2(20, 910, 680, 330), Rect2(20, 764, 534, 174), Rect2(664, 764, 36, 174), Rect2(20, 618, 115, 174), Rect2(664, 618, 36, 174)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(316, 443),
	"r": 27.0
	}, {
	"pos": Vector2(615, 463),
	"r": 27.0
	}, {
	"pos": Vector2(93, 559),
	"r": 30.0
	}, {
	"pos": Vector2(609, 864),
	"r": 38.0
	}, {
	"pos": Vector2(164, 1139),
	"r": 45.0
	}],
	"hero": {
	"pos": Vector2(156, 270),
	"r": 36.0
	},
	"hint": "Das Band trägt dich!",
	"stones": [[Vector2(530, 513), Vector2(700, 513), Vector2(700, 539), Vector2(530, 539)], [Vector2(177, 493), Vector2(456, 493), Vector2(456, 519), Vector2(177, 519)]]
	},
	# 553 (Kandidat 36: seesaw, belt, Roboter Versuch 4)
	{
	"belts": [{
	"a": Vector2(573, 1060),
	"b": Vector2(167, 1060),
	"speed": 189.0
	}],
	"dough": [Rect2(20, 300, 680, 66), Rect2(20, 614, 680, 328), Rect2(20, 1230, 680, 10), Rect2(20, 1060, 25, 198), Rect2(155, 1060, 545, 198), Rect2(20, 914, 25, 174), Rect2(603, 914, 97, 174), Rect2(20, 338, 160, 304), Rect2(580, 338, 120, 304)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(285, 530),
	"r": 25.0
	}, {
	"pos": Vector2(94, 857),
	"r": 27.0
	}, {
	"pos": Vector2(362, 1184),
	"r": 30.0
	}, {
	"pos": Vector2(100, 1184),
	"r": 33.0
	}],
	"hero": {
	"pos": Vector2(283, 270),
	"r": 36.0
	},
	"hint": "Hüpf auf die Wippe!",
	"seesaws": [{
	"angle": -20.0,
	"h": 70.0,
	"len": 290.0,
	"max": 20.0,
	"pos": Vector2(380, 544)
	}],
	"spikes": [{
	"pos": Vector2(227, 738),
	"r": 16.0
	}, {
	"pos": Vector2(516, 777),
	"r": 16.0
	}],
	"stones": [[Vector2(336, 610), Vector2(424, 610), Vector2(424, 628), Vector2(336, 628)]]
	},
	# 554 (Kandidat 321: lift, Roboter Versuch 4)
	{
	"dough": [Rect2(20, 300, 680, 57), Rect2(20, 920, 680, 320), Rect2(20, 329, 504, 58), Rect2(20, 523, 504, 425), Rect2(20, 359, 360, 192), Rect2(686, 329, 14, 619)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(412, 461),
	"r": 24.0
	}, {
	"pos": Vector2(262, 427),
	"r": 28.0
	}, {
	"pos": Vector2(81, 465),
	"r": 33.0
	}, {
	"pos": Vector2(253, 872),
	"r": 40.0
	}, {
	"pos": Vector2(421, 1095),
	"r": 44.0
	}, {
	"pos": Vector2(274, 1161),
	"r": 47.0
	}],
	"hero": {
	"pos": Vector2(173, 270),
	"r": 36.0
	},
	"hint": "Fahr mit dem Aufzug!",
	"lifts": [{
	"bottom": 912.0,
	"dir": -1,
	"phase": 0.51,
	"top": 507.0,
	"w": 150.0,
	"x": 605.0
	}],
	"spikes": [{
	"pos": Vector2(247, 672),
	"r": 16.0
	}],
	"stones": [[Vector2(508, 335), Vector2(702, 335), Vector2(702, 357), Vector2(508, 357)], [Vector2(360, 369), Vector2(524, 369), Vector2(524, 387), Vector2(360, 387)], [Vector2(360, 369), Vector2(380, 369), Vector2(380, 537), Vector2(360, 537)], [Vector2(524, 503), Vector2(380, 491), Vector2(380, 513), Vector2(524, 525)], [Vector2(440, 499), Vector2(450, 479), Vector2(460, 499)], [Vector2(522, 920), Vector2(688, 920), Vector2(688, 938), Vector2(522, 938)], [Vector2(339, 1145), Vector2(503, 1145), Vector2(503, 1171), Vector2(339, 1171)]]
	},
	# 555 (Kandidat 369: belt, seesaw, Roboter Versuch 4)
	{
	"belts": [{
	"a": Vector2(163, 481),
	"b": Vector2(559, 481),
	"speed": 170.0
	}],
	"dough": [Rect2(20, 300, 680, 63), Rect2(20, 610, 680, 36), Rect2(20, 914, 680, 326), Rect2(20, 618, 69, 324), Rect2(504, 618, 196, 324), Rect2(20, 481, 551, 157), Rect2(681, 481, 19, 157), Rect2(20, 335, 113, 174), Rect2(681, 335, 19, 174)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(626, 564),
	"r": 30.0
	}, {
	"pos": Vector2(194, 839),
	"r": 29.0
	}, {
	"pos": Vector2(426, 1147),
	"r": 34.0
	}, {
	"pos": Vector2(519, 1091),
	"r": 37.0
	}],
	"hero": {
	"pos": Vector2(274, 270),
	"r": 36.0
	},
	"hint": "Hüpf auf die Wippe!",
	"lasers": [{
	"a": Vector2(32, 1006),
	"b": Vector2(688, 1006),
	"off": 1.8,
	"on": 1.9,
	"phase": 0.16
	}],
	"seesaws": [{
	"angle": -20.0,
	"h": 63.0,
	"len": 305.0,
	"max": 20.0,
	"pos": Vector2(296, 851)
	}],
	"spikes": [],
	"stones": [[Vector2(252, 910), Vector2(340, 910), Vector2(340, 928), Vector2(252, 928)]]
	},
	# 556 (Kandidat 271: seesaw, belt, Roboter Versuch 4)
	{
	"belts": [{
	"a": Vector2(493, 1053),
	"b": Vector2(166, 1053),
	"speed": 170.0
	}],
	"dough": [Rect2(20, 300, 680, 66), Rect2(20, 614, 680, 321), Rect2(20, 1230, 680, 10), Rect2(20, 1053, 24, 205), Rect2(154, 1053, 546, 205), Rect2(20, 907, 24, 174), Rect2(523, 907, 177, 174), Rect2(20, 338, 149, 304), Rect2(563, 338, 137, 304)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(274, 527),
	"r": 24.0
	}, {
	"pos": Vector2(300, 740),
	"r": 33.0
	}, {
	"pos": Vector2(334, 826),
	"r": 33.0
	}, {
	"pos": Vector2(99, 1184),
	"r": 38.0
	}, {
	"pos": Vector2(305, 1182),
	"r": 46.0
	}],
	"hero": {
	"pos": Vector2(330, 270),
	"r": 36.0
	},
	"hint": "Hüpf auf die Wippe!",
	"seesaws": [{
	"angle": -20.0,
	"h": 71.0,
	"len": 284.0,
	"max": 20.0,
	"pos": Vector2(366, 543)
	}],
	"spikes": [{
	"pos": Vector2(541, 821),
	"r": 16.0
	}, {
	"pos": Vector2(169, 813),
	"r": 16.0
	}],
	"stones": [[Vector2(322, 610), Vector2(410, 610), Vector2(410, 628), Vector2(322, 628)]]
	},
	# 557 (Kandidat 335: cannon, Roboter Versuch 4)
	{
	"cannons": [{
	"angle": -60.0,
	"pos": Vector2(634, 569),
	"power": 902.0
	}],
	"dough": [Rect2(20, 300, 680, 56), Rect2(20, 612, 680, 628), Rect2(20, 328, 82, 312)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(212, 469),
	"r": 25.0
	}, {
	"pos": Vector2(286, 802),
	"r": 28.0
	}, {
	"pos": Vector2(118, 897),
	"r": 30.0
	}, {
	"pos": Vector2(381, 902),
	"r": 32.0
	}, {
	"pos": Vector2(364, 1055),
	"r": 40.0
	}],
	"hero": {
	"pos": Vector2(312, 270),
	"r": 36.0
	},
	"hint": "Ab in die Kanone!",
	"spikes": [{
	"pos": Vector2(588, 810),
	"r": 16.0
	}, {
	"pos": Vector2(512, 1040),
	"r": 16.0
	}],
	"stones": [[Vector2(588, 610), Vector2(680, 610), Vector2(680, 628), Vector2(588, 628)], [Vector2(102, 501), Vector2(252, 511), Vector2(252, 529), Vector2(102, 519)], [Vector2(102, 371), Vector2(252, 371), Vector2(252, 389), Vector2(102, 389)], [Vector2(222, 568), Vector2(594, 610), Vector2(594, 628), Vector2(222, 628)], [Vector2(278, 1105), Vector2(450, 1105), Vector2(450, 1131), Vector2(278, 1131)]]
	},
	# 558 (Kandidat 71: seesaw, belt, Roboter Versuch 5)
	{
	"belts": [{
	"a": Vector2(167, 1063),
	"b": Vector2(574, 1063),
	"speed": 161.0
	}],
	"dough": [Rect2(20, 300, 680, 66), Rect2(20, 614, 680, 331), Rect2(20, 1230, 680, 10), Rect2(20, 1063, 566, 195), Rect2(20, 917, 117, 174), Rect2(20, 338, 189, 304), Rect2(636, 338, 64, 304)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(314, 536),
	"r": 24.0
	}, {
	"pos": Vector2(450, 830),
	"r": 29.0
	}, {
	"pos": Vector2(570, 749),
	"r": 29.0
	}, {
	"pos": Vector2(641, 1184),
	"r": 34.0
	}],
	"hero": {
	"pos": Vector2(222, 270),
	"r": 36.0
	},
	"hint": "Hüpf auf die Wippe!",
	"seesaws": [{
	"angle": -20.0,
	"h": 68.0,
	"len": 317.0,
	"max": 20.0,
	"pos": Vector2(423, 546)
	}],
	"stones": [[Vector2(379, 610), Vector2(467, 610), Vector2(467, 628), Vector2(379, 628)], [Vector2(363, 880), Vector2(537, 880), Vector2(537, 906), Vector2(363, 906)]]
	},
	# 559 (Kandidat 77: belt, Roboter Versuch 5)
	{
	"belts": [{
	"a": Vector2(134, 1052),
	"b": Vector2(543, 1052),
	"speed": 181.0
	}],
	"dough": [Rect2(20, 300, 680, 634), Rect2(20, 1230, 680, 10), Rect2(20, 1052, 535, 206), Rect2(665, 1052, 35, 206), Rect2(20, 906, 84, 174), Rect2(665, 906, 35, 174)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(615, 466),
	"r": 24.0
	}, {
	"pos": Vector2(588, 754),
	"r": 29.0
	}, {
	"pos": Vector2(102, 684),
	"r": 33.0
	}, {
	"pos": Vector2(610, 1184),
	"r": 39.0
	}],
	"hero": {
	"pos": Vector2(255, 270),
	"r": 36.0
	},
	"hint": "Ab aufs Förderband!",
	"stones": [[Vector2(531, 516), Vector2(700, 516), Vector2(700, 542), Vector2(531, 542)], [Vector2(20, 734), Vector2(184, 734), Vector2(184, 760), Vector2(20, 760)], [Vector2(476, 804), Vector2(700, 804), Vector2(700, 830), Vector2(476, 830)]]
	},
	# 560 (Kandidat 141: lift, Roboter Versuch 4)
	{
	"dough": [Rect2(20, 300, 680, 73), Rect2(20, 920, 680, 320), Rect2(20, 345, 490, 58), Rect2(20, 539, 490, 409), Rect2(20, 375, 342, 192), Rect2(672, 345, 28, 603)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(394, 477),
	"r": 28.0
	}, {
	"pos": Vector2(243, 546),
	"r": 34.0
	}, {
	"pos": Vector2(101, 641),
	"r": 35.0
	}, {
	"pos": Vector2(137, 847),
	"r": 39.0
	}],
	"hero": {
	"pos": Vector2(572, 270),
	"r": 36.0
	},
	"hint": "Fahr mit dem Aufzug!",
	"lifts": [{
	"bottom": 912.0,
	"dir": -1,
	"phase": 0.06,
	"top": 523.0,
	"w": 150.0,
	"x": 591.0
	}],
	"spikes": [{
	"pos": Vector2(562, 1041),
	"r": 16.0
	}, {
	"pos": Vector2(388, 971),
	"r": 16.0
	}, {
	"pos": Vector2(180, 1000),
	"r": 16.0
	}],
	"stones": [[Vector2(494, 351), Vector2(688, 351), Vector2(688, 373), Vector2(494, 373)], [Vector2(342, 385), Vector2(510, 385), Vector2(510, 403), Vector2(342, 403)], [Vector2(342, 385), Vector2(362, 385), Vector2(362, 553), Vector2(342, 553)], [Vector2(510, 519), Vector2(362, 506), Vector2(362, 528), Vector2(510, 541)], [Vector2(422, 514), Vector2(432, 494), Vector2(442, 514)], [Vector2(508, 920), Vector2(674, 920), Vector2(674, 938), Vector2(508, 938)]]
	},
	# 561 (Kandidat 239: lift, Roboter Versuch 4)
	{
	"dough": [Rect2(20, 300, 680, 73), Rect2(20, 920, 680, 320), Rect2(20, 345, 505, 58), Rect2(20, 539, 505, 409), Rect2(20, 375, 365, 192), Rect2(687, 345, 13, 603)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(417, 478),
	"r": 28.0
	}, {
	"pos": Vector2(149, 517),
	"r": 28.0
	}, {
	"pos": Vector2(99, 681),
	"r": 31.0
	}, {
	"pos": Vector2(236, 871),
	"r": 39.0
	}, {
	"pos": Vector2(486, 1005),
	"r": 47.0
	}, {
	"pos": Vector2(164, 1033),
	"r": 49.0
	}],
	"hero": {
	"pos": Vector2(555, 270),
	"r": 36.0
	},
	"hint": "Der Aufzug bringt dich hoch!",
	"lifts": [{
	"bottom": 912.0,
	"dir": -1,
	"phase": 0.54,
	"top": 523.0,
	"w": 150.0,
	"x": 606.0
	}],
	"spikes": [{
	"pos": Vector2(607, 1079),
	"r": 16.0
	}, {
	"pos": Vector2(291, 675),
	"r": 16.0
	}],
	"stones": [[Vector2(509, 351), Vector2(703, 351), Vector2(703, 373), Vector2(509, 373)], [Vector2(365, 385), Vector2(525, 385), Vector2(525, 403), Vector2(365, 403)], [Vector2(365, 385), Vector2(385, 385), Vector2(385, 553), Vector2(365, 553)], [Vector2(525, 519), Vector2(385, 507), Vector2(385, 529), Vector2(525, 541)], [Vector2(445, 515), Vector2(455, 495), Vector2(465, 515)], [Vector2(523, 920), Vector2(689, 920), Vector2(689, 938), Vector2(523, 938)]]
	},
	# 562 (Kandidat 286: belt, Roboter Versuch 5)
	{
	"belts": [{
	"a": Vector2(609, 1051),
	"b": Vector2(183, 1051),
	"speed": 166.0
	}],
	"dough": [Rect2(20, 300, 680, 633), Rect2(20, 1230, 680, 10), Rect2(20, 1051, 41, 207), Rect2(171, 1051, 529, 207), Rect2(20, 905, 41, 174), Rect2(639, 905, 61, 174)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(561, 410),
	"r": 24.0
	}, {
	"pos": Vector2(155, 456),
	"r": 32.0
	}, {
	"pos": Vector2(136, 683),
	"r": 30.0
	}, {
	"pos": Vector2(116, 1184),
	"r": 39.0
	}],
	"hero": {
	"pos": Vector2(283, 270),
	"r": 36.0
	},
	"hint": "Ab aufs Förderband!",
	"spikes": [],
	"stones": [[Vector2(423, 460), Vector2(700, 460), Vector2(700, 486), Vector2(423, 486)], [Vector2(20, 506), Vector2(291, 506), Vector2(291, 532), Vector2(20, 532)], [Vector2(20, 733), Vector2(251, 733), Vector2(251, 759), Vector2(20, 759)]]
	},
	# 563 (Kandidat 361: seesaw, Roboter Versuch 4)
	{
	"dough": [Rect2(20, 300, 680, 66), Rect2(20, 614, 680, 626), Rect2(20, 338, 148, 304), Rect2(597, 338, 103, 304)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(492, 542),
	"r": 25.0
	}, {
	"pos": Vector2(585, 715),
	"r": 28.0
	}, {
	"pos": Vector2(302, 779),
	"r": 36.0
	}, {
	"pos": Vector2(491, 931),
	"r": 42.0
	}, {
	"pos": Vector2(101, 986),
	"r": 38.0
	}, {
	"pos": Vector2(604, 1061),
	"r": 53.0
	}],
	"hero": {
	"pos": Vector2(399, 270),
	"r": 36.0
	},
	"hint": "Hüpf auf die Wippe!",
	"lasers": [{
	"a": Vector2(32, 1138),
	"b": Vector2(688, 1138),
	"off": 1.6,
	"on": 1.5,
	"phase": 0.89
	}],
	"seesaws": [{
	"angle": 20.0,
	"h": 63.0,
	"len": 319.0,
	"max": 20.0,
	"pos": Vector2(383, 551)
	}],
	"spikes": [],
	"stones": [[Vector2(339, 610), Vector2(427, 610), Vector2(427, 628), Vector2(339, 628)], [Vector2(471, 765), Vector2(700, 765), Vector2(700, 791), Vector2(471, 791)], [Vector2(207, 829), Vector2(397, 829), Vector2(397, 855), Vector2(207, 855)]]
	},
	# 564 (Kandidat 396: belt, Roboter Versuch 4)
	{
	"bees": [{
	"pos": Vector2(410, 1004),
	"speed": 82.0
	}],
	"belts": [{
	"a": Vector2(113, 485),
	"b": Vector2(538, 485),
	"speed": 157.0
	}],
	"dough": [Rect2(20, 300, 680, 67), Rect2(20, 610, 680, 630), Rect2(20, 485, 530, 153), Rect2(660, 485, 40, 153), Rect2(20, 339, 63, 174), Rect2(660, 339, 40, 174)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(605, 564),
	"r": 27.0
	}, {
	"pos": Vector2(172, 584),
	"r": 31.0
	}, {
	"pos": Vector2(325, 805),
	"r": 35.0
	}, {
	"pos": Vector2(553, 1168),
	"r": 41.0
	}],
	"hero": {
	"pos": Vector2(213, 270),
	"r": 36.0
	},
	"hint": "Das Band trägt dich!",
	"spikes": [{
	"pos": Vector2(629, 804),
	"r": 16.0
	}, {
	"pos": Vector2(158, 1058),
	"r": 16.0
	}],
	"stones": []
	},
	# 565 (Kandidat 210: seesaw, belt, Roboter Versuch 5)
	{
	"belts": [{
	"a": Vector2(590, 1055),
	"b": Vector2(191, 1055),
	"speed": 157.0
	}],
	"dough": [Rect2(20, 300, 680, 66), Rect2(20, 614, 680, 323), Rect2(20, 1206, 680, 34), Rect2(20, 1055, 49, 179), Rect2(179, 1055, 521, 179), Rect2(20, 909, 49, 174), Rect2(620, 909, 80, 174), Rect2(20, 338, 211, 304), Rect2(674, 338, 26, 304)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(336, 539),
	"r": 25.0
	}, {
	"pos": Vector2(592, 694),
	"r": 31.0
	}, {
	"pos": Vector2(146, 771),
	"r": 35.0
	}, {
	"pos": Vector2(124, 1160),
	"r": 41.0
	}, {
	"pos": Vector2(511, 1175),
	"r": 42.0
	}],
	"hero": {
	"pos": Vector2(306, 270),
	"r": 36.0
	},
	"hint": "Wippe, wippe!",
	"seesaws": [{
	"angle": -20.0,
	"h": 68.0,
	"len": 333.0,
	"max": 20.0,
	"pos": Vector2(453, 546)
	}],
	"spikes": [],
	"stones": [[Vector2(409, 610), Vector2(497, 610), Vector2(497, 628), Vector2(409, 628)], [Vector2(483, 744), Vector2(700, 744), Vector2(700, 770), Vector2(483, 770)]]
	},
	# 566 (Kandidat 24: lift, Roboter Versuch 5)
	{
	"dough": [Rect2(20, 300, 680, 59), Rect2(20, 920, 680, 320), Rect2(20, 331, 497, 58), Rect2(20, 525, 497, 423), Rect2(20, 361, 345, 192), Rect2(679, 331, 21, 617)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(397, 463),
	"r": 24.0
	}, {
	"pos": Vector2(269, 768),
	"r": 27.0
	}, {
	"pos": Vector2(487, 1040),
	"r": 32.0
	}, {
	"pos": Vector2(310, 1028),
	"r": 36.0
	}],
	"hero": {
	"pos": Vector2(174, 270),
	"r": 36.0
	},
	"hint": "Fahr mit dem Aufzug!",
	"lifts": [{
	"bottom": 912.0,
	"dir": -1,
	"phase": 0.19,
	"top": 509.0,
	"w": 150.0,
	"x": 598.0
	}],
	"spikes": [{
	"pos": Vector2(193, 1087),
	"r": 16.0
	}],
	"stones": [[Vector2(501, 337), Vector2(695, 337), Vector2(695, 359), Vector2(501, 359)], [Vector2(345, 371), Vector2(517, 371), Vector2(517, 389), Vector2(345, 389)], [Vector2(345, 371), Vector2(365, 371), Vector2(365, 539), Vector2(345, 539)], [Vector2(517, 505), Vector2(365, 492), Vector2(365, 514), Vector2(517, 527)], [Vector2(425, 500), Vector2(435, 480), Vector2(445, 500)], [Vector2(515, 920), Vector2(681, 920), Vector2(681, 938), Vector2(515, 938)]]
	},
	# 567 (Kandidat 41: seesaw, Roboter Versuch 5)
	{
	"dough": [Rect2(20, 300, 680, 66), Rect2(20, 614, 680, 626), Rect2(20, 338, 49, 304), Rect2(513, 338, 187, 304)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(174, 536),
	"r": 25.0
	}, {
	"pos": Vector2(638, 790),
	"r": 30.0
	}, {
	"pos": Vector2(419, 939),
	"r": 34.0
	}, {
	"pos": Vector2(345, 1124),
	"r": 34.0
	}],
	"hero": {
	"pos": Vector2(454, 270),
	"r": 36.0
	},
	"hint": "Wippe, wippe!",
	"seesaws": [{
	"angle": -20.0,
	"h": 72.0,
	"len": 334.0,
	"max": 20.0,
	"pos": Vector2(291, 542)
	}],
	"spikes": [{
	"pos": Vector2(205, 752),
	"r": 16.0
	}],
	"stones": [[Vector2(247, 610), Vector2(335, 610), Vector2(335, 628), Vector2(247, 628)], [Vector2(222, 1174), Vector2(468, 1174), Vector2(468, 1200), Vector2(222, 1200)]]
	},
	# 568 (Kandidat 96: cannon, belt, Roboter Versuch 5)
	{
	"belts": [{
	"a": Vector2(269, 1041),
	"b": Vector2(573, 1041),
	"speed": 158.0
	}],
	"cannons": [{
	"angle": 60.0,
	"pos": Vector2(86, 569),
	"power": 914.0
	}],
	"dough": [Rect2(20, 300, 680, 56), Rect2(20, 612, 680, 311), Rect2(20, 1215, 680, 25), Rect2(20, 1041, 565, 202), Rect2(20, 895, 219, 174), Rect2(599, 328, 101, 312)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(489, 463),
	"r": 27.0
	}, {
	"pos": Vector2(522, 834),
	"r": 31.0
	}, {
	"pos": Vector2(330, 1138),
	"r": 34.0
	}, {
	"pos": Vector2(640, 1169),
	"r": 38.0
	}],
	"hero": {
	"pos": Vector2(511, 270),
	"r": 36.0
	},
	"hint": "Bumm! Flieg zur Kugel!",
	"spikes": [{
	"pos": Vector2(154, 807),
	"r": 16.0
	}],
	"stones": [[Vector2(40, 610), Vector2(132, 610), Vector2(132, 628), Vector2(40, 628)], [Vector2(599, 495), Vector2(449, 505), Vector2(449, 523), Vector2(599, 513)], [Vector2(449, 365), Vector2(599, 365), Vector2(599, 383), Vector2(449, 383)], [Vector2(479, 555), Vector2(126, 610), Vector2(126, 628), Vector2(479, 628)]]
	},
	# 569 (Kandidat 241: belt, Roboter Versuch 4)
	{
	"belts": [{
	"a": Vector2(200, 473),
	"b": Vector2(540, 473),
	"speed": 183.0
	}],
	"dough": [Rect2(20, 300, 680, 55), Rect2(20, 610, 680, 630), Rect2(20, 473, 532, 165), Rect2(662, 473, 38, 165), Rect2(20, 327, 150, 174), Rect2(663, 327, 37, 174)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(607, 564),
	"r": 27.0
	}, {
	"pos": Vector2(282, 761),
	"r": 28.0
	}, {
	"pos": Vector2(221, 689),
	"r": 32.0
	}, {
	"pos": Vector2(216, 954),
	"r": 33.0
	}],
	"hero": {
	"pos": Vector2(251, 270),
	"r": 36.0
	},
	"hint": "Das Band trägt dich!",
	"spikes": [{
	"pos": Vector2(625, 886),
	"r": 16.0
	}, {
	"pos": Vector2(293, 1164),
	"r": 16.0
	}, {
	"pos": Vector2(450, 717),
	"r": 16.0
	}, {
	"pos": Vector2(613, 1088),
	"r": 16.0
	}],
	"stones": []
	},
	# 570 (Kandidat 277: seesaw, Roboter Versuch 5)
	{
	"dough": [Rect2(20, 300, 680, 346), Rect2(20, 914, 680, 326), Rect2(20, 618, 176, 324), Rect2(641, 618, 59, 324)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(301, 838),
	"r": 24.0
	}, {
	"pos": Vector2(138, 994),
	"r": 30.0
	}, {
	"pos": Vector2(222, 1167),
	"r": 32.0
	}, {
	"pos": Vector2(510, 1056),
	"r": 33.0
	}],
	"hero": {
	"pos": Vector2(419, 270),
	"r": 36.0
	},
	"hint": "Wippe, wippe!",
	"seesaws": [{
	"angle": -20.0,
	"h": 70.0,
	"len": 335.0,
	"max": 20.0,
	"pos": Vector2(419, 844)
	}],
	"spikes": [{
	"pos": Vector2(626, 552),
	"r": 16.0
	}],
	"stones": [[Vector2(375, 910), Vector2(463, 910), Vector2(463, 928), Vector2(375, 928)], [Vector2(423, 1106), Vector2(597, 1106), Vector2(597, 1132), Vector2(423, 1132)]]
	},
	# 571 (Kandidat 394: seesaw, Roboter Versuch 4)
	{
	"dough": [Rect2(20, 300, 680, 66), Rect2(20, 614, 680, 626), Rect2(20, 338, 91, 304), Rect2(529, 338, 171, 304)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(633, 382),
	"r": 25.0
	}, {
	"pos": Vector2(424, 532),
	"r": 28.0
	}, {
	"pos": Vector2(627, 507),
	"r": 35.0
	}, {
	"pos": Vector2(541, 864),
	"r": 35.0
	}, {
	"pos": Vector2(200, 858),
	"r": 43.0
	}, {
	"pos": Vector2(396, 1164),
	"r": 44.0
	}],
	"hero": {
	"pos": Vector2(436, 270),
	"r": 36.0
	},
	"hint": "Hüpf auf die Wippe!",
	"seesaws": [{
	"angle": 20.0,
	"h": 71.0,
	"len": 308.0,
	"max": 20.0,
	"pos": Vector2(320, 543)
	}],
	"spikes": [{
	"pos": Vector2(112, 1031),
	"r": 16.0
	}, {
	"pos": Vector2(498, 998),
	"r": 16.0
	}, {
	"pos": Vector2(252, 992),
	"r": 16.0
	}],
	"stones": [[Vector2(276, 610), Vector2(364, 610), Vector2(364, 628), Vector2(276, 628)]]
	},
	# 572 (Kandidat 254: lift, Roboter Versuch 5)
	{
	"dough": [Rect2(20, 300, 680, 76), Rect2(20, 920, 680, 320), Rect2(20, 348, 493, 58), Rect2(20, 542, 493, 406), Rect2(20, 378, 340, 192), Rect2(675, 348, 25, 600)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(392, 480),
	"r": 24.0
	}, {
	"pos": Vector2(191, 436),
	"r": 28.0
	}, {
	"pos": Vector2(138, 624),
	"r": 30.0
	}, {
	"pos": Vector2(391, 1008),
	"r": 41.0
	}, {
	"pos": Vector2(631, 1035),
	"r": 40.0
	}],
	"hero": {
	"pos": Vector2(413, 270),
	"r": 36.0
	},
	"hint": "Der Aufzug bringt dich hoch!",
	"lifts": [{
	"bottom": 912.0,
	"dir": -1,
	"phase": 0.98,
	"top": 526.0,
	"w": 150.0,
	"x": 594.0
	}],
	"spikes": [{
	"pos": Vector2(327, 803),
	"r": 16.0
	}],
	"stones": [[Vector2(497, 354), Vector2(691, 354), Vector2(691, 376), Vector2(497, 376)], [Vector2(340, 388), Vector2(513, 388), Vector2(513, 406), Vector2(340, 406)], [Vector2(340, 388), Vector2(360, 388), Vector2(360, 556), Vector2(340, 556)], [Vector2(513, 522), Vector2(360, 509), Vector2(360, 531), Vector2(513, 544)], [Vector2(420, 517), Vector2(430, 497), Vector2(440, 517)], [Vector2(511, 920), Vector2(677, 920), Vector2(677, 938), Vector2(511, 938)]]
	},
	# 573 (Kandidat 362: cannon, belt, Roboter Versuch 5)
	{
	"bees": [{
	"pos": Vector2(402, 409),
	"speed": 91.0
	}],
	"belts": [{
	"a": Vector2(121, 1066),
	"b": Vector2(545, 1066),
	"speed": 184.0
	}],
	"cannons": [{
	"angle": 65.0,
	"pos": Vector2(86, 869),
	"power": 1259.0
	}],
	"dough": [Rect2(20, 300, 680, 336), Rect2(20, 912, 680, 36), Rect2(20, 1230, 680, 10), Rect2(20, 1066, 537, 192), Rect2(667, 1066, 33, 192), Rect2(20, 920, 71, 174), Rect2(667, 920, 33, 174), Rect2(544, 608, 156, 332)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(310, 546),
	"r": 29.0
	}, {
	"pos": Vector2(434, 741),
	"r": 28.0
	}, {
	"pos": Vector2(481, 1170),
	"r": 34.0
	}, {
	"pos": Vector2(612, 1184),
	"r": 34.0
	}, {
	"pos": Vector2(215, 1173),
	"r": 44.0
	}],
	"hero": {
	"pos": Vector2(596, 270),
	"r": 36.0
	},
	"hint": "Ab in die Kanone!",
	"spikes": [],
	"stones": [[Vector2(40, 910), Vector2(132, 910), Vector2(132, 928), Vector2(40, 928)], [Vector2(544, 773), Vector2(394, 783), Vector2(394, 801), Vector2(544, 791)], [Vector2(394, 643), Vector2(544, 643), Vector2(544, 661), Vector2(394, 661)], [Vector2(424, 869), Vector2(126, 910), Vector2(126, 928), Vector2(424, 928)]]
	},
	# 574 (Kandidat 18: lift, Roboter Versuch 5)
	{
	"dough": [Rect2(20, 300, 680, 58), Rect2(20, 920, 680, 320), Rect2(20, 330, 15, 618), Rect2(197, 330, 503, 58), Rect2(197, 524, 503, 424), Rect2(345, 360, 355, 192)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(578, 511),
	"r": 29.0
	}, {
	"pos": Vector2(313, 462),
	"r": 27.0
	}, {
	"pos": Vector2(353, 663),
	"r": 30.0
	}, {
	"pos": Vector2(464, 725),
	"r": 40.0
	}, {
	"pos": Vector2(539, 1019),
	"r": 37.0
	}, {
	"pos": Vector2(187, 1052),
	"r": 44.0
	}],
	"hero": {
	"pos": Vector2(407, 270),
	"r": 36.0
	},
	"hint": "Der Aufzug bringt dich hoch!",
	"lifts": [{
	"bottom": 912.0,
	"dir": 1,
	"phase": 0.63,
	"top": 508.0,
	"w": 150.0,
	"x": 116.0
	}],
	"spikes": [{
	"pos": Vector2(326, 1116),
	"r": 16.0
	}],
	"stones": [[Vector2(19, 336), Vector2(213, 336), Vector2(213, 358), Vector2(19, 358)], [Vector2(197, 370), Vector2(365, 370), Vector2(365, 388), Vector2(197, 388)], [Vector2(345, 370), Vector2(365, 370), Vector2(365, 538), Vector2(345, 538)], [Vector2(197, 504), Vector2(345, 491), Vector2(345, 513), Vector2(197, 526)], [Vector2(265, 499), Vector2(275, 479), Vector2(285, 499)], [Vector2(33, 920), Vector2(199, 920), Vector2(199, 938), Vector2(33, 938)]]
	},
	# 575 (Kandidat 91: lift, Roboter Versuch 5)
	{
	"dough": [Rect2(20, 300, 680, 74), Rect2(20, 920, 680, 320), Rect2(20, 346, 25, 602), Rect2(207, 346, 493, 58), Rect2(207, 540, 493, 408), Rect2(350, 376, 350, 192)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(318, 479),
	"r": 24.0
	}, {
	"pos": Vector2(584, 520),
	"r": 31.0
	}, {
	"pos": Vector2(332, 679),
	"r": 38.0
	}, {
	"pos": Vector2(635, 645),
	"r": 42.0
	}, {
	"pos": Vector2(434, 1005),
	"r": 42.0
	}, {
	"pos": Vector2(238, 1183),
	"r": 51.0
	}],
	"hero": {
	"pos": Vector2(250, 270),
	"r": 36.0
	},
	"hint": "Der Aufzug bringt dich hoch!",
	"lifts": [{
	"bottom": 912.0,
	"dir": 1,
	"phase": 0.45,
	"top": 524.0,
	"w": 150.0,
	"x": 126.0
	}],
	"spikes": [{
	"pos": Vector2(419, 1163),
	"r": 16.0
	}],
	"stones": [[Vector2(29, 352), Vector2(223, 352), Vector2(223, 374), Vector2(29, 374)], [Vector2(207, 386), Vector2(370, 386), Vector2(370, 404), Vector2(207, 404)], [Vector2(350, 386), Vector2(370, 386), Vector2(370, 554), Vector2(350, 554)], [Vector2(207, 520), Vector2(350, 508), Vector2(350, 530), Vector2(207, 542)], [Vector2(270, 516), Vector2(280, 496), Vector2(290, 516)], [Vector2(43, 920), Vector2(209, 920), Vector2(209, 938), Vector2(43, 938)]]
	},
	# 576 (Kandidat 273: belt, Roboter Versuch 4)
	{
	"bees": [{
	"pos": Vector2(394, 962),
	"speed": 89.0
	}],
	"belts": [{
	"a": Vector2(181, 482),
	"b": Vector2(541, 482),
	"speed": 159.0
	}],
	"dough": [Rect2(20, 300, 680, 64), Rect2(20, 610, 680, 630), Rect2(20, 482, 533, 156), Rect2(663, 482, 37, 156), Rect2(20, 336, 131, 174), Rect2(663, 336, 37, 174)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(608, 564),
	"r": 28.0
	}, {
	"pos": Vector2(436, 606),
	"r": 34.0
	}, {
	"pos": Vector2(336, 802),
	"r": 38.0
	}, {
	"pos": Vector2(635, 1168),
	"r": 38.0
	}],
	"hero": {
	"pos": Vector2(329, 270),
	"r": 36.0
	},
	"hint": "Das Band trägt dich!",
	"spikes": [{
	"pos": Vector2(252, 666),
	"r": 16.0
	}, {
	"pos": Vector2(183, 793),
	"r": 16.0
	}, {
	"pos": Vector2(149, 994),
	"r": 16.0
	}, {
	"pos": Vector2(546, 1055),
	"r": 16.0
	}],
	"stones": []
	},
	# 577 (Kandidat 227: cannon, seesaw, Roboter Versuch 6)
	{
	"cannons": [{
	"angle": -50.0,
	"pos": Vector2(634, 869),
	"power": 1314.0
	}],
	"dough": [Rect2(20, 300, 680, 56), Rect2(20, 912, 680, 34), Rect2(20, 918, 54, 344), Rect2(522, 918, 178, 344), Rect2(20, 328, 74, 612)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(204, 587),
	"r": 25.0
	}, {
	"pos": Vector2(634, 1110),
	"r": 33.0
	}, {
	"pos": Vector2(179, 1159),
	"r": 32.0
	}],
	"hero": {
	"pos": Vector2(126, 270),
	"r": 36.0
	},
	"hint": "Ab in die Kanone!",
	"seesaws": [{
	"angle": -20.0,
	"h": 69.0,
	"len": 338.0,
	"max": 20.0,
	"pos": Vector2(298, 1165)
	}],
	"spikes": [],
	"stones": [[Vector2(588, 910), Vector2(680, 910), Vector2(680, 928), Vector2(588, 928)], [Vector2(94, 619), Vector2(244, 629), Vector2(244, 647), Vector2(94, 637)], [Vector2(94, 489), Vector2(244, 489), Vector2(244, 507), Vector2(94, 507)], [Vector2(214, 860), Vector2(594, 910), Vector2(594, 928), Vector2(214, 928)], [Vector2(254, 1230), Vector2(342, 1230), Vector2(342, 1248), Vector2(254, 1248)]]
	},
	# 578 (Kandidat 27: cannon, belt, Roboter Versuch 6)
	{
	"belts": [{
	"a": Vector2(243, 1064),
	"b": Vector2(555, 1064),
	"speed": 176.0
	}],
	"cannons": [{
	"angle": 65.0,
	"pos": Vector2(86, 569),
	"power": 1067.0
	}],
	"dough": [Rect2(20, 300, 680, 56), Rect2(20, 612, 680, 334), Rect2(20, 1223, 680, 17), Rect2(20, 1064, 547, 187), Rect2(677, 1064, 23, 187), Rect2(20, 918, 193, 174), Rect2(677, 918, 23, 174), Rect2(558, 328, 142, 312)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(448, 459),
	"r": 29.0
	}, {
	"pos": Vector2(114, 817),
	"r": 29.0
	}, {
	"pos": Vector2(260, 1168),
	"r": 36.0
	}, {
	"pos": Vector2(622, 1177),
	"r": 37.0
	}],
	"hero": {
	"pos": Vector2(371, 270),
	"r": 36.0
	},
	"hint": "Bumm! Flieg zur Kugel!",
	"stones": [[Vector2(40, 610), Vector2(132, 610), Vector2(132, 628), Vector2(40, 628)], [Vector2(558, 491), Vector2(408, 501), Vector2(408, 519), Vector2(558, 509)], [Vector2(408, 361), Vector2(558, 361), Vector2(558, 379), Vector2(408, 379)], [Vector2(438, 555), Vector2(126, 610), Vector2(126, 628), Vector2(438, 628)], [Vector2(20, 867), Vector2(208, 867), Vector2(208, 893), Vector2(20, 893)]]
	},
	# 579 (Kandidat 95: lift, Roboter Versuch 5)
	{
	"dough": [Rect2(20, 300, 680, 330), Rect2(20, 602, 19, 638), Rect2(201, 602, 499, 58), Rect2(201, 796, 499, 444), Rect2(345, 632, 355, 192)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(625, 430),
	"r": 27.0
	}, {
	"pos": Vector2(313, 734),
	"r": 29.0
	}, {
	"pos": Vector2(586, 989),
	"r": 34.0
	}, {
	"pos": Vector2(633, 903),
	"r": 37.0
	}, {
	"pos": Vector2(450, 1080),
	"r": 45.0
	}, {
	"pos": Vector2(560, 1145),
	"r": 46.0
	}],
	"hero": {
	"pos": Vector2(269, 270),
	"r": 36.0
	},
	"hint": "Der Aufzug bringt dich hoch!",
	"lifts": [{
	"bottom": 1232.0,
	"dir": 1,
	"phase": 0.77,
	"top": 780.0,
	"w": 150.0,
	"x": 120.0
	}],
	"spikes": [{
	"pos": Vector2(209, 491),
	"r": 16.0
	}, {
	"pos": Vector2(442, 415),
	"r": 16.0
	}],
	"stones": [[Vector2(23, 608), Vector2(217, 608), Vector2(217, 630), Vector2(23, 630)], [Vector2(201, 642), Vector2(365, 642), Vector2(365, 660), Vector2(201, 660)], [Vector2(345, 642), Vector2(365, 642), Vector2(365, 810), Vector2(345, 810)], [Vector2(201, 776), Vector2(345, 764), Vector2(345, 786), Vector2(201, 798)], [Vector2(265, 772), Vector2(275, 752), Vector2(285, 772)]]
	},
	# 580 (Kandidat 100: seesaw, Roboter Versuch 5)
	{
	"dough": [Rect2(20, 300, 680, 346), Rect2(20, 914, 680, 326), Rect2(20, 618, 141, 324), Rect2(607, 618, 93, 324)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(151, 444),
	"r": 26.0
	}, {
	"pos": Vector2(502, 839),
	"r": 27.0
	}, {
	"pos": Vector2(246, 1039),
	"r": 30.0
	}, {
	"pos": Vector2(410, 1170),
	"r": 34.0
	}, {
	"pos": Vector2(89, 968),
	"r": 36.0
	}, {
	"pos": Vector2(159, 1089),
	"r": 39.0
	}],
	"hero": {
	"pos": Vector2(512, 270),
	"r": 36.0
	},
	"hint": "Wippe, wippe!",
	"seesaws": [{
	"angle": 20.0,
	"h": 69.0,
	"len": 336.0,
	"max": 20.0,
	"pos": Vector2(384, 845)
	}],
	"spikes": [{
	"pos": Vector2(463, 475),
	"r": 16.0
	}, {
	"pos": Vector2(619, 1071),
	"r": 16.0
	}],
	"stones": [[Vector2(340, 910), Vector2(428, 910), Vector2(428, 928), Vector2(340, 928)]]
	},
	# 581 (Kandidat 268: belt, Roboter Versuch 5)
	{
	"belts": [{
	"a": Vector2(186, 765),
	"b": Vector2(573, 765),
	"speed": 151.0
	}],
	"dough": [Rect2(20, 300, 680, 347), Rect2(20, 910, 680, 330), Rect2(20, 765, 565, 173), Rect2(20, 619, 136, 174)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(366, 503),
	"r": 27.0
	}, {
	"pos": Vector2(640, 864),
	"r": 30.0
	}, {
	"pos": Vector2(261, 972),
	"r": 36.0
	}, {
	"pos": Vector2(261, 1135),
	"r": 37.0
	}],
	"hero": {
	"pos": Vector2(182, 270),
	"r": 36.0
	},
	"hint": "Das Band trägt dich!",
	"spikes": [{
	"pos": Vector2(472, 1010),
	"r": 16.0
	}, {
	"pos": Vector2(133, 1083),
	"r": 16.0
	}, {
	"pos": Vector2(536, 506),
	"r": 16.0
	}],
	"stones": [[Vector2(268, 553), Vector2(464, 553), Vector2(464, 579), Vector2(268, 579)]]
	},
	# 582 (Kandidat 291: cannon, Roboter Versuch 6)
	{
	"cannons": [{
	"angle": 40.0,
	"pos": Vector2(86, 869),
	"power": 1224.0
	}],
	"dough": [Rect2(20, 300, 680, 56), Rect2(20, 912, 680, 328), Rect2(673, 328, 27, 612)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(563, 513),
	"r": 26.0
	}, {
	"pos": Vector2(206, 1044),
	"r": 28.0
	}, {
	"pos": Vector2(463, 1058),
	"r": 35.0
	}, {
	"pos": Vector2(386, 1171),
	"r": 36.0
	}],
	"hero": {
	"pos": Vector2(422, 270),
	"r": 36.0
	},
	"hint": "Ab in die Kanone!",
	"spikes": [],
	"stones": [[Vector2(40, 910), Vector2(132, 910), Vector2(132, 928), Vector2(40, 928)], [Vector2(673, 545), Vector2(523, 555), Vector2(523, 573), Vector2(673, 563)], [Vector2(523, 415), Vector2(673, 415), Vector2(673, 433), Vector2(523, 433)], [Vector2(553, 858), Vector2(126, 910), Vector2(126, 928), Vector2(553, 928)], [Vector2(116, 1094), Vector2(296, 1094), Vector2(296, 1120), Vector2(116, 1120)]]
	},
	# 583 (Kandidat 62: lift, Roboter Versuch 6)
	{
	"dough": [Rect2(20, 300, 680, 74), Rect2(20, 920, 680, 320), Rect2(20, 346, 16, 602), Rect2(198, 346, 502, 58), Rect2(198, 540, 502, 408), Rect2(342, 376, 358, 192)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(310, 478),
	"r": 25.0
	}, {
	"pos": Vector2(605, 683),
	"r": 29.0
	}, {
	"pos": Vector2(584, 1085),
	"r": 31.0
	}, {
	"pos": Vector2(349, 1123),
	"r": 40.0
	}],
	"hero": {
	"pos": Vector2(142, 270),
	"r": 36.0
	},
	"hint": "Fahr mit dem Aufzug!",
	"lifts": [{
	"bottom": 912.0,
	"dir": 1,
	"phase": 0.8,
	"top": 524.0,
	"w": 150.0,
	"x": 117.0
	}],
	"spikes": [{
	"pos": Vector2(305, 976),
	"r": 16.0
	}],
	"stones": [[Vector2(20, 352), Vector2(214, 352), Vector2(214, 374), Vector2(20, 374)], [Vector2(198, 386), Vector2(362, 386), Vector2(362, 404), Vector2(198, 404)], [Vector2(342, 386), Vector2(362, 386), Vector2(362, 554), Vector2(342, 554)], [Vector2(198, 520), Vector2(342, 508), Vector2(342, 530), Vector2(198, 542)], [Vector2(262, 516), Vector2(272, 496), Vector2(282, 516)], [Vector2(34, 920), Vector2(200, 920), Vector2(200, 938), Vector2(34, 938)]]
	},
	# 584 (Kandidat 199: belt, Roboter Versuch 5)
	{
	"belts": [{
	"a": Vector2(520, 769),
	"b": Vector2(159, 769),
	"speed": 156.0
	}],
	"dough": [Rect2(20, 300, 680, 351), Rect2(20, 910, 680, 330), Rect2(20, 769, 17, 169), Rect2(147, 769, 553, 169), Rect2(20, 623, 17, 174), Rect2(550, 623, 150, 174)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(218, 533),
	"r": 27.0
	}, {
	"pos": Vector2(474, 958),
	"r": 31.0
	}, {
	"pos": Vector2(113, 1019),
	"r": 32.0
	}, {
	"pos": Vector2(92, 864),
	"r": 40.0
	}],
	"hero": {
	"pos": Vector2(245, 270),
	"r": 36.0
	},
	"hint": "Ab aufs Förderband!",
	"lasers": [{
	"a": Vector2(32, 446),
	"b": Vector2(688, 446),
	"off": 1.4,
	"on": 1.4,
	"phase": 0.59
	}],
	"spikes": [{
	"pos": Vector2(482, 1108),
	"r": 16.0
	}, {
	"pos": Vector2(253, 1169),
	"r": 16.0
	}],
	"stones": [[Vector2(20, 1069), Vector2(206, 1069), Vector2(206, 1095), Vector2(20, 1095)]]
	},
	# 585 (Kandidat 310: seesaw, Roboter Versuch 5)
	{
	"bees": [{
	"pos": Vector2(192, 861),
	"speed": 78.0
	}, {
	"pos": Vector2(122, 387),
	"speed": 86.0
	}, {
	"pos": Vector2(562, 872),
	"speed": 76.0
	}],
	"dough": [Rect2(20, 300, 680, 66), Rect2(20, 614, 680, 626), Rect2(20, 338, 255, 304), Rect2(668, 338, 32, 304)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(380, 530),
	"r": 29.0
	}, {
	"pos": Vector2(129, 575),
	"r": 28.0
	}, {
	"pos": Vector2(356, 964),
	"r": 36.0
	}, {
	"pos": Vector2(404, 1058),
	"r": 43.0
	}],
	"hero": {
	"pos": Vector2(405, 270),
	"r": 36.0
	},
	"hint": "Hüpf auf die Wippe!",
	"seesaws": [{
	"angle": -20.0,
	"h": 68.0,
	"len": 283.0,
	"max": 20.0,
	"pos": Vector2(471, 546)
	}],
	"spikes": [{
	"pos": Vector2(207, 1069),
	"r": 16.0
	}],
	"stones": [[Vector2(427, 610), Vector2(515, 610), Vector2(515, 628), Vector2(427, 628)]]
	},
	# 586 (Kandidat 363: lift, Roboter Versuch 6)
	{
	"dough": [Rect2(20, 300, 680, 353), Rect2(20, 625, 30, 615), Rect2(212, 625, 488, 58), Rect2(212, 819, 488, 421), Rect2(353, 655, 347, 192)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(509, 484),
	"r": 27.0
	}, {
	"pos": Vector2(178, 517),
	"r": 32.0
	}, {
	"pos": Vector2(321, 758),
	"r": 30.0
	}, {
	"pos": Vector2(630, 978),
	"r": 37.0
	}, {
	"pos": Vector2(403, 1003),
	"r": 46.0
	}, {
	"pos": Vector2(447, 1107),
	"r": 44.0
	}],
	"hero": {
	"pos": Vector2(541, 270),
	"r": 36.0
	},
	"hint": "Der Aufzug bringt dich hoch!",
	"lifts": [{
	"bottom": 1232.0,
	"dir": 1,
	"phase": 0.3,
	"top": 803.0,
	"w": 150.0,
	"x": 131.0
	}],
	"spikes": [],
	"stones": [[Vector2(69, 567), Vector2(288, 567), Vector2(288, 593), Vector2(69, 593)], [Vector2(382, 534), Vector2(636, 534), Vector2(636, 560), Vector2(382, 560)], [Vector2(34, 631), Vector2(228, 631), Vector2(228, 653), Vector2(34, 653)], [Vector2(212, 665), Vector2(373, 665), Vector2(373, 683), Vector2(212, 683)], [Vector2(353, 665), Vector2(373, 665), Vector2(373, 833), Vector2(353, 833)], [Vector2(212, 799), Vector2(353, 787), Vector2(353, 809), Vector2(212, 821)], [Vector2(273, 795), Vector2(283, 775), Vector2(293, 795)]]
	},
	# 587 (Kandidat 83: lift, Roboter Versuch 6)
	{
	"dough": [Rect2(20, 300, 680, 70), Rect2(20, 920, 680, 320), Rect2(20, 342, 8, 606), Rect2(190, 342, 510, 58), Rect2(190, 536, 510, 412), Rect2(337, 372, 363, 192)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(305, 474),
	"r": 30.0
	}, {
	"pos": Vector2(554, 477),
	"r": 32.0
	}, {
	"pos": Vector2(329, 838),
	"r": 37.0
	}, {
	"pos": Vector2(359, 703),
	"r": 40.0
	}, {
	"pos": Vector2(515, 969),
	"r": 42.0
	}],
	"hero": {
	"pos": Vector2(122, 270),
	"r": 36.0
	},
	"hint": "Fahr mit dem Aufzug!",
	"lifts": [{
	"bottom": 912.0,
	"dir": 1,
	"phase": 0.07,
	"top": 520.0,
	"w": 150.0,
	"x": 109.0
	}],
	"spikes": [{
	"pos": Vector2(181, 1163),
	"r": 16.0
	}],
	"stones": [[Vector2(12, 348), Vector2(206, 348), Vector2(206, 370), Vector2(12, 370)], [Vector2(190, 382), Vector2(357, 382), Vector2(357, 400), Vector2(190, 400)], [Vector2(337, 382), Vector2(357, 382), Vector2(357, 550), Vector2(337, 550)], [Vector2(190, 516), Vector2(337, 504), Vector2(337, 526), Vector2(190, 538)], [Vector2(257, 511), Vector2(267, 491), Vector2(277, 511)], [Vector2(26, 920), Vector2(192, 920), Vector2(192, 938), Vector2(26, 938)]]
	},
	# 588 (Kandidat 86: seesaw, Roboter Versuch 6)
	{
	"dough": [Rect2(20, 300, 680, 66), Rect2(20, 614, 680, 626), Rect2(20, 338, 47, 304), Rect2(497, 338, 203, 304)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(392, 541),
	"r": 25.0
	}, {
	"pos": Vector2(192, 758),
	"r": 28.0
	}, {
	"pos": Vector2(217, 894),
	"r": 31.0
	}, {
	"pos": Vector2(446, 1131),
	"r": 38.0
	}, {
	"pos": Vector2(125, 1096),
	"r": 46.0
	}],
	"hero": {
	"pos": Vector2(599, 270),
	"r": 36.0
	},
	"hint": "Wippe, wippe!",
	"seesaws": [{
	"angle": 20.0,
	"h": 64.0,
	"len": 320.0,
	"max": 20.0,
	"pos": Vector2(282, 550)
	}],
	"spikes": [{
	"pos": Vector2(322, 808),
	"r": 16.0
	}],
	"stones": [[Vector2(238, 610), Vector2(326, 610), Vector2(326, 628), Vector2(238, 628)]]
	},
	# 589 (Kandidat 234: lift, Roboter Versuch 6)
	{
	"dough": [Rect2(20, 300, 680, 79), Rect2(20, 920, 680, 320), Rect2(20, 351, 505, 58), Rect2(20, 545, 505, 403), Rect2(20, 381, 355, 192), Rect2(687, 351, 13, 597)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(407, 483),
	"r": 25.0
	}, {
	"pos": Vector2(418, 678),
	"r": 32.0
	}, {
	"pos": Vector2(426, 861),
	"r": 31.0
	}, {
	"pos": Vector2(272, 964),
	"r": 35.0
	}, {
	"pos": Vector2(196, 1030),
	"r": 44.0
	}],
	"hero": {
	"pos": Vector2(139, 270),
	"r": 36.0
	},
	"hint": "Fahr mit dem Aufzug!",
	"lifts": [{
	"bottom": 912.0,
	"dir": -1,
	"phase": 0.51,
	"top": 529.0,
	"w": 150.0,
	"x": 606.0
	}],
	"spikes": [{
	"pos": Vector2(453, 1044),
	"r": 16.0
	}],
	"stones": [[Vector2(509, 357), Vector2(703, 357), Vector2(703, 379), Vector2(509, 379)], [Vector2(355, 391), Vector2(525, 391), Vector2(525, 409), Vector2(355, 409)], [Vector2(355, 391), Vector2(375, 391), Vector2(375, 559), Vector2(355, 559)], [Vector2(525, 525), Vector2(375, 512), Vector2(375, 534), Vector2(525, 547)], [Vector2(435, 520), Vector2(445, 500), Vector2(455, 520)], [Vector2(523, 920), Vector2(689, 920), Vector2(689, 938), Vector2(523, 938)]]
	},
	# 590 (Kandidat 220: belt, Roboter Versuch 6)
	{
	"belts": [{
	"a": Vector2(586, 1070),
	"b": Vector2(181, 1070),
	"speed": 175.0
	}],
	"dough": [Rect2(20, 300, 680, 652), Rect2(20, 1230, 680, 10), Rect2(20, 1070, 39, 188), Rect2(169, 1070, 531, 188), Rect2(20, 924, 39, 174), Rect2(616, 924, 84, 174)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(314, 436),
	"r": 27.0
	}, {
	"pos": Vector2(561, 457),
	"r": 32.0
	}, {
	"pos": Vector2(173, 677),
	"r": 37.0
	}, {
	"pos": Vector2(114, 1184),
	"r": 38.0
	}],
	"hero": {
	"pos": Vector2(134, 270),
	"r": 36.0
	},
	"hint": "Das Band trägt dich!",
	"lasers": [{
	"a": Vector2(32, 817),
	"b": Vector2(688, 817),
	"off": 1.6,
	"on": 1.7,
	"phase": 1.18
	}],
	"spikes": [],
	"stones": [[Vector2(423, 507), Vector2(700, 507), Vector2(700, 533), Vector2(423, 533)]]
	},
	# 591 (Kandidat 270: lift, Roboter Versuch 6)
	{
	"dough": [Rect2(20, 300, 680, 75), Rect2(20, 920, 680, 320), Rect2(20, 347, 23, 601), Rect2(205, 347, 495, 58), Rect2(205, 541, 495, 407), Rect2(364, 377, 336, 192)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(332, 478),
	"r": 24.0
	}, {
	"pos": Vector2(566, 724),
	"r": 31.0
	}, {
	"pos": Vector2(481, 657),
	"r": 32.0
	}, {
	"pos": Vector2(435, 868),
	"r": 41.0
	}, {
	"pos": Vector2(562, 881),
	"r": 42.0
	}],
	"hero": {
	"pos": Vector2(383, 270),
	"r": 36.0
	},
	"hint": "Der Aufzug bringt dich hoch!",
	"lifts": [{
	"bottom": 912.0,
	"dir": 1,
	"phase": 0.99,
	"top": 525.0,
	"w": 150.0,
	"x": 124.0
	}],
	"spikes": [{
	"pos": Vector2(546, 519),
	"r": 16.0
	}, {
	"pos": Vector2(156, 1088),
	"r": 16.0
	}],
	"stones": [[Vector2(27, 353), Vector2(221, 353), Vector2(221, 375), Vector2(27, 375)], [Vector2(205, 387), Vector2(384, 387), Vector2(384, 405), Vector2(205, 405)], [Vector2(364, 387), Vector2(384, 387), Vector2(384, 555), Vector2(364, 555)], [Vector2(205, 521), Vector2(364, 507), Vector2(364, 529), Vector2(205, 543)], [Vector2(284, 515), Vector2(294, 495), Vector2(304, 515)], [Vector2(41, 920), Vector2(207, 920), Vector2(207, 938), Vector2(41, 938)]]
	},
	# 592 (Kandidat 20: lift, Roboter Versuch 6)
	{
	"dough": [Rect2(20, 300, 680, 68), Rect2(20, 920, 680, 320), Rect2(20, 340, 22, 608), Rect2(204, 340, 496, 58), Rect2(204, 534, 496, 414), Rect2(340, 370, 360, 192)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(308, 473),
	"r": 26.0
	}, {
	"pos": Vector2(495, 565),
	"r": 30.0
	}, {
	"pos": Vector2(478, 662),
	"r": 33.0
	}, {
	"pos": Vector2(602, 832),
	"r": 33.0
	}, {
	"pos": Vector2(340, 897),
	"r": 39.0
	}, {
	"pos": Vector2(619, 999),
	"r": 43.0
	}],
	"hero": {
	"pos": Vector2(252, 270),
	"r": 36.0
	},
	"hint": "Fahr mit dem Aufzug!",
	"lifts": [{
	"bottom": 912.0,
	"dir": 1,
	"phase": 0.39,
	"top": 518.0,
	"w": 150.0,
	"x": 123.0
	}],
	"spikes": [{
	"pos": Vector2(503, 1163),
	"r": 16.0
	}, {
	"pos": Vector2(287, 1102),
	"r": 16.0
	}],
	"stones": [[Vector2(26, 346), Vector2(220, 346), Vector2(220, 368), Vector2(26, 368)], [Vector2(204, 380), Vector2(360, 380), Vector2(360, 398), Vector2(204, 398)], [Vector2(340, 380), Vector2(360, 380), Vector2(360, 548), Vector2(340, 548)], [Vector2(204, 514), Vector2(340, 502), Vector2(340, 524), Vector2(204, 536)], [Vector2(260, 510), Vector2(270, 490), Vector2(280, 510)], [Vector2(40, 920), Vector2(206, 920), Vector2(206, 938), Vector2(40, 938)]]
	},
	# 593 (Kandidat 69: seesaw, belt, Roboter Versuch 6)
	{
	"belts": [{
	"a": Vector2(562, 1067),
	"b": Vector2(170, 1067),
	"speed": 175.0
	}],
	"dough": [Rect2(20, 300, 680, 66), Rect2(20, 614, 680, 335), Rect2(20, 1230, 680, 10), Rect2(20, 1067, 28, 191), Rect2(158, 1067, 542, 191), Rect2(20, 921, 28, 174), Rect2(592, 921, 108, 174), Rect2(20, 338, 267, 304), Rect2(678, 338, 22, 304)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(392, 536),
	"r": 25.0
	}, {
	"pos": Vector2(117, 854),
	"r": 27.0
	}, {
	"pos": Vector2(571, 801),
	"r": 30.0
	}, {
	"pos": Vector2(103, 1184),
	"r": 32.0
	}, {
	"pos": Vector2(613, 1169),
	"r": 41.0
	}, {
	"pos": Vector2(346, 1170),
	"r": 45.0
	}],
	"hero": {
	"pos": Vector2(447, 270),
	"r": 36.0
	},
	"hint": "Wippe, wippe!",
	"lasers": [{
	"a": Vector2(32, 689),
	"b": Vector2(688, 689),
	"off": 1.5,
	"on": 1.4,
	"phase": 1.87
	}],
	"seesaws": [{
	"angle": -20.0,
	"h": 62.0,
	"len": 281.0,
	"max": 20.0,
	"pos": Vector2(483, 552)
	}],
	"stones": [[Vector2(439, 610), Vector2(527, 610), Vector2(527, 628), Vector2(439, 628)]]
	},
	# 594 (Kandidat 85: lift, Roboter Versuch 6)
	{
	"dough": [Rect2(20, 300, 680, 52), Rect2(20, 920, 680, 320), Rect2(20, 324, 30, 624), Rect2(212, 324, 488, 58), Rect2(212, 518, 488, 430), Rect2(363, 354, 337, 192)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(331, 456),
	"r": 24.0
	}, {
	"pos": Vector2(493, 546),
	"r": 33.0
	}, {
	"pos": Vector2(382, 1115),
	"r": 30.0
	}, {
	"pos": Vector2(620, 1107),
	"r": 39.0
	}],
	"hero": {
	"pos": Vector2(448, 270),
	"r": 36.0
	},
	"hint": "Fahr mit dem Aufzug!",
	"lifts": [{
	"bottom": 912.0,
	"dir": 1,
	"phase": 0.06,
	"top": 502.0,
	"w": 150.0,
	"x": 131.0
	}],
	"spikes": [{
	"pos": Vector2(145, 1167),
	"r": 16.0
	}, {
	"pos": Vector2(365, 970),
	"r": 16.0
	}, {
	"pos": Vector2(504, 1021),
	"r": 16.0
	}],
	"stones": [[Vector2(34, 330), Vector2(228, 330), Vector2(228, 352), Vector2(34, 352)], [Vector2(212, 364), Vector2(383, 364), Vector2(383, 382), Vector2(212, 382)], [Vector2(363, 364), Vector2(383, 364), Vector2(383, 532), Vector2(363, 532)], [Vector2(212, 498), Vector2(363, 485), Vector2(363, 507), Vector2(212, 520)], [Vector2(283, 493), Vector2(293, 473), Vector2(303, 493)], [Vector2(48, 920), Vector2(214, 920), Vector2(214, 938), Vector2(48, 938)]]
	},
	# 595 (Kandidat 90: belt, Roboter Versuch 6)
	{
	"belts": [{
	"a": Vector2(490, 467),
	"b": Vector2(188, 467),
	"speed": 161.0
	}],
	"dough": [Rect2(20, 300, 680, 49), Rect2(20, 610, 680, 630), Rect2(20, 467, 46, 171), Rect2(176, 467, 524, 171), Rect2(20, 321, 46, 174), Rect2(520, 321, 180, 174)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(121, 564),
	"r": 30.0
	}, {
	"pos": Vector2(585, 583),
	"r": 30.0
	}, {
	"pos": Vector2(139, 908),
	"r": 34.0
	}, {
	"pos": Vector2(416, 984),
	"r": 34.0
	}, {
	"pos": Vector2(393, 895),
	"r": 39.0
	}, {
	"pos": Vector2(253, 840),
	"r": 45.0
	}],
	"hero": {
	"pos": Vector2(571, 270),
	"r": 36.0
	},
	"hint": "Ab aufs Förderband!",
	"lasers": [{
	"a": Vector2(32, 691),
	"b": Vector2(688, 691),
	"off": 1.7,
	"on": 1.4,
	"phase": 1.78
	}],
	"stones": []
	},
	# 596 (Kandidat 216: lift, Roboter Versuch 6)
	{
	"dough": [Rect2(20, 300, 680, 331), Rect2(20, 603, 515, 58), Rect2(20, 797, 515, 443), Rect2(20, 633, 368, 192)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(420, 735),
	"r": 24.0
	}, {
	"pos": Vector2(244, 863),
	"r": 28.0
	}, {
	"pos": Vector2(118, 908),
	"r": 36.0
	}, {
	"pos": Vector2(233, 1103),
	"r": 38.0
	}],
	"hero": {
	"pos": Vector2(494, 270),
	"r": 36.0
	},
	"hint": "Fahr mit dem Aufzug!",
	"lifts": [{
	"bottom": 1232.0,
	"dir": -1,
	"phase": 0.72,
	"top": 781.0,
	"w": 150.0,
	"x": 616.0
	}],
	"spikes": [{
	"pos": Vector2(104, 464),
	"r": 16.0
	}, {
	"pos": Vector2(562, 461),
	"r": 16.0
	}, {
	"pos": Vector2(337, 451),
	"r": 16.0
	}],
	"stones": [[Vector2(519, 609), Vector2(713, 609), Vector2(713, 631), Vector2(519, 631)], [Vector2(368, 643), Vector2(535, 643), Vector2(535, 661), Vector2(368, 661)], [Vector2(368, 643), Vector2(388, 643), Vector2(388, 811), Vector2(368, 811)], [Vector2(535, 777), Vector2(388, 764), Vector2(388, 786), Vector2(535, 799)], [Vector2(448, 772), Vector2(458, 752), Vector2(468, 772)]]
	},
	# 597 (Kandidat 158: belt, Roboter Versuch 6)
	{
	"bees": [{
	"pos": Vector2(151, 1026),
	"speed": 76.0
	}],
	"belts": [{
	"a": Vector2(237, 463),
	"b": Vector2(565, 463),
	"speed": 192.0
	}],
	"dough": [Rect2(20, 300, 680, 45), Rect2(20, 610, 680, 630), Rect2(20, 463, 557, 175), Rect2(687, 463, 13, 175), Rect2(20, 317, 187, 174), Rect2(687, 317, 13, 174)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(632, 564),
	"r": 30.0
	}, {
	"pos": Vector2(217, 599),
	"r": 32.0
	}, {
	"pos": Vector2(343, 849),
	"r": 30.0
	}, {
	"pos": Vector2(596, 952),
	"r": 36.0
	}, {
	"pos": Vector2(121, 872),
	"r": 38.0
	}],
	"hero": {
	"pos": Vector2(137, 270),
	"r": 36.0
	},
	"hint": "Ab aufs Förderband!",
	"lasers": [{
	"a": Vector2(32, 741),
	"b": Vector2(688, 741),
	"off": 1.6,
	"on": 1.2,
	"phase": 1.29
	}],
	"spikes": [],
	"stones": []
	},
	# 598 (Kandidat 340: lift, Roboter Versuch 6)
	{
	"dough": [Rect2(20, 300, 680, 62), Rect2(20, 920, 680, 320), Rect2(20, 334, 487, 58), Rect2(20, 528, 487, 420), Rect2(20, 364, 348, 192), Rect2(669, 334, 31, 614)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(400, 467),
	"r": 29.0
	}, {
	"pos": Vector2(223, 442),
	"r": 32.0
	}, {
	"pos": Vector2(135, 869),
	"r": 32.0
	}, {
	"pos": Vector2(628, 1041),
	"r": 33.0
	}, {
	"pos": Vector2(322, 1149),
	"r": 42.0
	}],
	"hero": {
	"pos": Vector2(415, 270),
	"r": 36.0
	},
	"hint": "Der Aufzug bringt dich hoch!",
	"lifts": [{
	"bottom": 912.0,
	"dir": -1,
	"phase": 0.11,
	"top": 512.0,
	"w": 150.0,
	"x": 588.0
	}],
	"spikes": [{
	"pos": Vector2(169, 1095),
	"r": 16.0
	}, {
	"pos": Vector2(314, 975),
	"r": 16.0
	}, {
	"pos": Vector2(186, 719),
	"r": 16.0
	}],
	"stones": [[Vector2(491, 340), Vector2(685, 340), Vector2(685, 362), Vector2(491, 362)], [Vector2(348, 374), Vector2(507, 374), Vector2(507, 392), Vector2(348, 392)], [Vector2(348, 374), Vector2(368, 374), Vector2(368, 542), Vector2(348, 542)], [Vector2(507, 508), Vector2(368, 496), Vector2(368, 518), Vector2(507, 530)], [Vector2(428, 504), Vector2(438, 484), Vector2(448, 504)], [Vector2(505, 920), Vector2(671, 920), Vector2(671, 938), Vector2(505, 938)]]
	},
	# 599 (Kandidat 17: seesaw, Roboter Versuch 6)
	{
	"dough": [Rect2(20, 300, 680, 66), Rect2(20, 614, 680, 626), Rect2(20, 338, 192, 304), Rect2(615, 338, 85, 304)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(510, 537),
	"r": 26.0
	}, {
	"pos": Vector2(320, 786),
	"r": 33.0
	}, {
	"pos": Vector2(522, 830),
	"r": 32.0
	}, {
	"pos": Vector2(503, 1175),
	"r": 38.0
	}],
	"hero": {
	"pos": Vector2(248, 270),
	"r": 36.0
	},
	"hint": "Wippe, wippe!",
	"lasers": [{
	"a": Vector2(32, 711),
	"b": Vector2(688, 711),
	"off": 1.8,
	"on": 1.5,
	"phase": 1.89
	}, {
	"a": Vector2(32, 1069),
	"b": Vector2(688, 1069),
	"off": 1.7,
	"on": 1.9,
	"phase": 0.82
	}],
	"seesaws": [{
	"angle": 20.0,
	"h": 63.0,
	"len": 293.0,
	"max": 20.0,
	"pos": Vector2(413, 551)
	}],
	"stones": [[Vector2(369, 610), Vector2(457, 610), Vector2(457, 628), Vector2(369, 628)]]
	},
	# 600 (Kandidat 348: lift, Roboter Versuch 6)
	{
	"dough": [Rect2(20, 300, 680, 50), Rect2(20, 920, 680, 320), Rect2(20, 322, 24, 626), Rect2(206, 322, 494, 58), Rect2(206, 516, 494, 432), Rect2(342, 352, 358, 192)],
	"dough_color": Color(1, 1, 1, 1),
	"greens": [{
	"pos": Vector2(310, 455),
	"r": 29.0
	}, {
	"pos": Vector2(636, 717),
	"r": 28.0
	}, {
	"pos": Vector2(618, 1065),
	"r": 31.0
	}, {
	"pos": Vector2(315, 1116),
	"r": 40.0
	}, {
	"pos": Vector2(415, 1181),
	"r": 44.0
	}, {
	"pos": Vector2(508, 1131),
	"r": 51.0
	}],
	"hero": {
	"pos": Vector2(336, 270),
	"r": 36.0
	},
	"hint": "Der Aufzug bringt dich hoch!",
	"lifts": [{
	"bottom": 912.0,
	"dir": 1,
	"phase": 0.96,
	"top": 500.0,
	"w": 150.0,
	"x": 125.0
	}],
	"spikes": [{
	"pos": Vector2(472, 999),
	"r": 16.0
	}, {
	"pos": Vector2(156, 1070),
	"r": 16.0
	}, {
	"pos": Vector2(539, 495),
	"r": 16.0
	}],
	"stones": [[Vector2(28, 328), Vector2(222, 328), Vector2(222, 350), Vector2(28, 350)], [Vector2(206, 362), Vector2(362, 362), Vector2(362, 380), Vector2(206, 380)], [Vector2(342, 362), Vector2(362, 362), Vector2(362, 530), Vector2(342, 530)], [Vector2(206, 496), Vector2(342, 484), Vector2(342, 506), Vector2(206, 518)], [Vector2(262, 492), Vector2(272, 472), Vector2(282, 492)], [Vector2(42, 920), Vector2(208, 920), Vector2(208, 938), Vector2(42, 938)]]
	},
]
