"""Baut die 28 Riesen-Levels (Endgegner am Ende jeder Welt) von Hand.

Aufruf:  python3 tools/riesen.py      schreibt scripts/levels_riesen.gd
Prüfen:  --solve=10:600:628:45 (Lösbarkeits-Roboter, siehe scripts/loeser.gd)

Regeln: Der Riese schrumpft mit jeder kleinen Kugel, die die grüne frisst. Sind
alle weg, ist er kleiner als sie (scripts/riese.gd). Ein Level pro Welt in der
Reihenfolge der Welten (scripts/welten.gd, ORDER). Elemente kommen erst vor,
wenn das Kind sie aus früheren Welten kennt.
"""

OUT = 'scripts/levels_riesen.gd'
HERO_R = 36.0
GROWTH = 0.45


class V(tuple):
    def __new__(cls, x, y):
        return super().__new__(cls, (x, y))


class Rect(tuple):
    def __new__(cls, x, y, w, h):
        return super().__new__(cls, (x, y, w, h))


def num(x):
    return repr(round(float(x), 2))


def gd(v):
    if isinstance(v, V):
        return f'Vector2({num(v[0])}, {num(v[1])})'
    if isinstance(v, Rect):
        return f'Rect2({", ".join(num(c) for c in v)})'
    if isinstance(v, dict):
        return '{' + ', '.join(f'"{k}": {gd(w)}' for k, w in v.items()) + '}'
    if isinstance(v, (list, tuple)):
        return '[' + ', '.join(gd(w) for w in v) + ']'
    if isinstance(v, str):
        return '"' + v.replace('\n', '\\n') + '"'
    return str(v) if isinstance(v, int) else num(v)


def slab(x0, y0, x1, y1):
    return [V(x0, y0), V(x1, y0), V(x1, y1), V(x0, y1)]


def ramp(x0, y0, x1, y1, thick=26):
    """Schräges Brett von links (x0, y0) nach rechts (x1, y1)."""
    return [V(x0, y0), V(x1, y1), V(x1, y1 + thick), V(x0, y0 + thick)]


def level(hint, hero_x, reds, giants, stones=(), **more):
    lv = {'hint': hint, 'dough': [Rect(20, 300, 680, 940)], 'stones': list(stones),
          'hero': {'pos': V(hero_x, 270), 'r': HERO_R},
          'greens': [{'pos': V(x, y), 'r': float(r)} for x, y, r in reds],
          'giants': [{'pos': V(x, y), 'r': float(r)} for x, y, r in giants]}
    lv.update(more)
    return lv


def spikes(*ps):
    return [{'pos': V(x, y), 'r': 20.0} for x, y in ps]


def bees(*ps, speed=80.0):
    return [{'pos': V(x, y), 'speed': speed} for x, y in ps]


def laser(ax, ay, bx, by, on=0.0, off=0.0, phase=0.0):
    la = {'a': V(ax, ay), 'b': V(bx, by)}
    if on:
        la.update(on=float(on), off=float(off), phase=float(phase))
    return la


LEVELS = [
    # 1 Gartenerde: nur Erde, der Riese schläft unten
    level('Friss zuerst die Kleinen!', 360,
          [(130, 500, 28), (590, 540, 30), (150, 770, 32)],
          [(400, 1108, 130)]),
    # 2 Regenbogenland: Der Riese passt nicht durch den Spalt unter der Mauer
    level('Wer schnarcht denn da?', 200,
          [(590, 470, 28), (120, 640, 30), (560, 740, 32), (150, 960, 30)],
          [(560, 1113, 125)],
          [slab(392, 860, 420, 1118)]),
    # 3 Schneeland: Der Riese steckt wie ein Stöpsel im Loch
    level('Der Riese als Stöpsel', 360,
          [(110, 470, 28), (610, 500, 30), (110, 1000, 30), (600, 1190, 33)],
          [(360, 655, 122)],
          [slab(140, 752, 285, 780), slab(435, 752, 580, 780)]),
    # 4 Pirateninsel: Das Portal führt in die Schatzkammer des Riesen
    level('Ab in die Schatzkammer!', 330,
          [(110, 500, 28), (600, 470, 30), (300, 620, 30), (120, 800, 33)],
          [(530, 1118, 120)],
          [slab(20, 880, 700, 908)],
          portals=[{'a': V(600, 780), 'b': V(110, 1000)}]),
    # 5 Zuckerwatte: Der Riese thront oben, nachher muss er herunter
    level('Hol ihn vom Thron!', 110,
          [(110, 600, 28), (610, 640, 30), (130, 1000, 30), (590, 1010, 33), (360, 1190, 34)],
          [(360, 512, 115)],
          [ramp(220, 610, 360, 636), ramp(360, 636, 500, 610)]),
    # 6 Dinoland: Er liegt am Hang und rollt los, wenn die Erde fehlt
    level('Gleich rollt er los!', 560,
          [(610, 520, 28), (440, 640, 30), (620, 900, 32), (110, 900, 33), (330, 1190, 35)],
          [(140, 455, 110)],
          [ramp(20, 540, 330, 640)]),
    # 7 Unterwasser: Eine Bombe öffnet die Mauer und lässt ihm Luft ab
    level('Die Bombe weckt ihn auf', 360,
          [(110, 480, 28), (610, 480, 30), (120, 760, 33), (600, 760, 34)],
          [(360, 1110, 128)],
          bricks=[Rect(20, 900, 680, 28)],
          bombs=[{'pos': V(360, 560)}]),
    # 8 Baustelle: Das Karussell dreht sich über dem Riesen
    level('Karussell überm Riesen', 360,
          [(280, 560, 28), (440, 720, 30), (110, 900, 32), (620, 900, 33)],
          [(360, 1112, 125)],
          carousels=[{'pos': V(360, 640), 'r': 170.0, 'speed': 22.0, 'spokes': 4}]),
    # 9 Bienenstock: Er hängt mitten in der Wabe, eine Biene bewacht ihn
    level('Die Biene bewacht ihn', 360,
          [(110, 480, 28), (610, 480, 30), (100, 830, 32), (110, 1190, 34), (420, 1195, 34)],
          [(360, 770, 130)],
          bees=bees((630, 860))),
    # 10 Zauberwald: Blinkende Strahlen über dem Riesen
    level('Achtung, Laser!', 360,
          [(130, 480, 28), (590, 520, 30), (110, 830, 32), (610, 860, 34), (110, 1190, 34)],
          [(450, 1112, 125)],
          lasers=[laser(700, 700, 20, 700, 1.6, 2.4), laser(20, 960, 700, 960, 1.4, 2.6, 1.0)]),
    # 11 Weltall: Der Riese liegt oben, gleich nebenan
    level('Psst! Er liegt nebenan', 590,
          [(600, 520, 28), (590, 780, 30), (120, 800, 32), (580, 1040, 34), (130, 1180, 35)],
          [(160, 410, 120)],
          [slab(20, 545, 230, 573), slab(330, 420, 358, 760)],
          spikes=spikes((420, 1000), (440, 640))),
    # 12 Keksland: Riese im Keksschrank hinter der Ziegelmauer
    level('Der Riese im Keksschrank', 200,
          [(110, 520, 28), (110, 820, 30), (330, 900, 32), (130, 1190, 34), (600, 1190, 34)],
          [(575, 560, 118)],
          [slab(440, 690, 700, 718)],
          bricks=[Rect(412, 420, 28, 298)],
          bombs=[{'pos': V(320, 440)}], spikes=spikes((420, 1060))),
    # 13 Kristallhöhle: Drei Böden mit immer kleineren Löchern
    level('Immer eine Etage tiefer', 110,
          [(110, 500, 28), (610, 690, 30), (110, 890, 32), (610, 1080, 34), (120, 1190, 35)],
          [(400, 470, 122)],
          [slab(180, 580, 285, 606), slab(515, 580, 610, 606),
           slab(20, 770, 270, 796), slab(460, 770, 570, 796),
           slab(150, 970, 285, 996), slab(435, 970, 700, 996)]),
    # 14 Vulkan: Stacheln und ein Strahl, und unten schnarcht es
    level('Heisser Weg zum Riesen', 360,
          [(360, 480, 28), (110, 620, 30), (610, 620, 32), (110, 940, 34), (610, 940, 35)],
          [(360, 1108, 130)],
          lasers=[laser(20, 780, 700, 780, 1.2, 3.2)],
          spikes=spikes((360, 660))),
    # 15 Herbstgarten: Zwillinge
    level('Zwei Riesen!', 360,
          [(110, 500, 28), (610, 520, 30), (360, 640, 32), (110, 820, 33), (610, 840, 34)],
          [(140, 1135, 102), (580, 1135, 102)]),
    # 16 Regenbogennacht: Spalt links, Spalt rechts, Strahl darüber
    level('Er passt nicht durch', 120,
          [(120, 560, 28), (600, 480, 30), (360, 660, 32), (610, 700, 34), (110, 1190, 35)],
          [(360, 1115, 122)],
          [slab(205, 880, 233, 1112), slab(487, 880, 515, 1112)],
          lasers=[laser(20, 800, 700, 800, 1.2, 3.2)], spikes=spikes((610, 1100))),
    # 17 Abendschnee: hoher Thron, darunter Stacheln
    level('Kipp ihn vom Thron!', 600,
          [(610, 560, 28), (110, 540, 30), (110, 820, 32), (610, 860, 34), (190, 1190, 35), (550, 1190, 36)],
          [(360, 520, 118)],
          [ramp(215, 622, 360, 646), ramp(360, 646, 505, 622)],
          spikes=spikes((300, 780), (420, 860))),
    # 18 Insel am Abend: Ein Portal führt im Kreis, eines in die Kammer
    level('Welches Portal ist es?', 360,
          [(110, 480, 28), (610, 500, 30), (360, 580, 32), (620, 860, 34), (430, 1190, 35), (230, 1190, 36)],
          [(280, 884, 114)],
          [slab(150, 700, 570, 726), slab(150, 726, 176, 1000), slab(544, 726, 570, 1000), slab(150, 1000, 570, 1026)],
          portals=[{'a': V(62, 1195), 'b': V(480, 800)}, {'a': V(80, 880), 'b': V(240, 420)}]),
    # 19 Lila Zuckerwatte: Rutschbahn aus Eis
    level('Riese auf der Rutschbahn', 580,
          [(610, 500, 28), (430, 520, 30), (110, 860, 32), (600, 960, 34), (120, 1190, 35), (400, 1190, 36)],
          [(135, 470, 112)],
          ice=[ramp(20, 560, 330, 690, 24), ramp(390, 820, 700, 700, 24)],
          spikes=spikes((330, 960))),
    # 20 Dinodschungel: Der Riese hüpft auf dem Trampolin
    level('Der Riese hüpft!', 110,
          [(110, 500, 28), (610, 480, 30), (360, 620, 32), (100, 860, 34), (620, 860, 35), (100, 1190, 36)],
          [(360, 1060, 118)],
          dough=[Rect(20, 300, 680, 440), Rect(20, 700, 170, 540), Rect(530, 700, 170, 540)],
          springs=[{'pos': V(360, 1240), 'angle': 0.0, 'power': 560.0}],
          spikes=spikes((620, 1180))),
    # 21 Tiefsee: Schalter und Tür
    level('Drück den Schalter!', 360,
          [(110, 500, 28), (610, 480, 30), (360, 640, 32), (600, 820, 34), (110, 860, 35)],
          [(150, 1115, 122)],
          [slab(20, 940, 300, 968)],
          switches=[{'pos': V(600, 1234), 'door': Rect(300, 940, 26, 300)}],
          spikes=spikes((420, 800), (230, 760))),
    # 22 Nachtbaustelle: Der Riese sitzt auf der Wippe
    level('Der Riese auf der Wippe', 560,
          [(610, 480, 28), (110, 500, 30), (360, 620, 32), (610, 720, 34), (90, 760, 35), (600, 930, 36)],
          [(265, 1010, 112)],
          [slab(20, 1130, 126, 1240), slab(594, 1130, 700, 1240)],
          seesaws=[{'pos': V(360, 1150), 'len': 440.0, 'max': 11.0, 'angle': -11.0, 'h': 90.0}],
          spikes=spikes((480, 560))),
    # 23 Honigland: Der Riese joggt auf dem Laufband. Unter der Schranke passt
    # er erst durch, wenn er ganz dünn ist, dann trägt ihn das Band hinaus.
    level('Der Riese joggt!', 110,
          [(110, 560, 28), (620, 480, 30), (100, 900, 32), (330, 960, 34), (200, 1190, 35), (540, 1190, 36)],
          [(365, 664, 115)],
          [slab(214, 690, 238, 812), slab(482, 540, 506, 670)],
          belts=[{'a': V(258, 794), 'b': V(510, 794), 'speed': 170.0}],
          bees=bees((620, 1000))),
    # 24 Herbstwald: Die Kanone schiesst dich zum Riesen hinauf
    level('Kanone zum Riesen', 300,
          [(90, 420, 28), (210, 480, 30), (330, 420, 32), (90, 745, 34), (330, 1200, 35), (540, 1200, 36)],
          [(582, 638, 116)],
          [ramp(440, 752, 700, 760), slab(440, 704, 462, 752), slab(20, 790, 150, 814)],
          dough=[Rect(20, 300, 680, 255)],
          cannons=[{'pos': V(82, 1197), 'angle': 25.0, 'power': 1360.0}],
          bees=bees((640, 1000), speed=45.0)),
    # 25 Mars: Mit dem Aufzug zum Thron
    level('Im Aufzug zum Riesen', 330,
          [(330, 560, 28), (560, 860, 30), (330, 860, 32), (600, 1190, 34), (360, 1190, 35)],
          [(560, 540, 118)],
          [slab(420, 670, 700, 696)],
          lifts=[{'x': 110.0, 'top': 420.0, 'bottom': 1200.0, 'w': 150.0, 'dir': 1, 'phase': 0.0}],
          spikes=spikes((450, 1020))),
    # 26 Schokoland: Böden mit kleiner werdenden Löchern, dazu Stacheln
    level('Immer dünner und tiefer', 610,
          [(610, 500, 28), (110, 690, 30), (610, 890, 32), (110, 1080, 34), (600, 1190, 35), (110, 480, 28)],
          [(330, 470, 122)],
          [slab(110, 580, 215, 606), slab(445, 580, 540, 606),
           slab(150, 770, 260, 796), slab(450, 770, 700, 796),
           slab(20, 970, 285, 996), slab(435, 970, 570, 996)],
          spikes=spikes((650, 690))),
    # 27 Bernsteinhöhle: Zwei Riesen, zwei Bomben
    level('Bomben für zwei Riesen', 360,
          [(360, 480, 28), (230, 600, 30), (490, 600, 32), (360, 720, 34), (240, 800, 35)],
          [(150, 1130, 105), (570, 1130, 105)],
          [slab(346, 900, 374, 1088)],
          bricks=[Rect(20, 900, 326, 28), Rect(374, 900, 326, 28)],
          bombs=[{'pos': V(65, 520)}, {'pos': V(655, 520)}]),
    # 28 Eisvulkan: die ganze Riesenfamilie
    level('Die ganze Riesenfamilie!', 360,
          [(110, 480, 28), (610, 480, 30), (360, 560, 32), (110, 800, 34), (610, 800, 35), (360, 860, 36)],
          [(135, 1125, 112), (400, 1140, 96), (600, 1165, 72)],
          lasers=[laser(20, 960, 700, 960, 1.2, 3.0)]),
]


def final_radius(lv):
    r2 = HERO_R ** 2
    for g in lv['greens']:
        assert g['r'] < r2 ** 0.5, 'zu gross zum Fressen'
        r2 += GROWTH * g['r'] ** 2
    return r2 ** 0.5


def main():
    assert len(LEVELS) == 28
    out = ['extends RefCounted',
           '## Riesen-Levels: ein Endgegner pro Welt, in der Reihenfolge der Welten.',
           '## Gebaut mit tools/riesen.py (dort ändern) und vom Lösbarkeits-Roboter geprüft.',
           '## giants: [{pos, r}], siehe riese.gd', '', 'const ALL := [']
    for i, lv in enumerate(LEVELS):
        out.append(f'\t# Riese {i + 1}, die grüne Kugel wird {final_radius(lv):.0f} gross')
        out.append('\t{')
        for k, v in lv.items():
            out.append(f'\t\t"{k}": {gd(v)},')
            if k == 'hint':
                out.append('\t\t"dough_color": Color(1, 1, 1, 1),')
        out.append('\t},')
    out.append(']\n')
    open(OUT, 'w').write('\n'.join(out))


if __name__ == '__main__':
    main()
