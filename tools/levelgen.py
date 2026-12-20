"""Erzeugt die schwierigeren Levels 67-132 (Welten 4-6) als GDScript-Text.
Jedes Level wird geprueft: Wachstum in richtiger Reihenfolge moeglich, nichts
ueberlappt, alles im Spielfeld. Ausgabe: scripts/levels_hard.gd
Hinweis: Seit Dezember 2026 sind alle Kugeln 1,5-mal so gross. Das macht
tools/ballscale.py nachtraeglich in levels.gd und levels_hard.gd. Wer hier neu
erzeugt, muss danach ballscale.py und wachstum.py laufen lassen (Wachstum
jetzt 0.45 statt 0.7)."""
import math, random

G = 0.7
X0, X1, Y0, Y1 = 20, 700, 300, 1240


def grow(r, g):
    return math.sqrt(r * r + G * g * g)


def sizes(n, tight, rnd, start=24.0):
    """n aufsteigende Radien: jeder etwas kleiner als die Kugel zu dem Zeitpunkt."""
    r = start
    out = []
    for _ in range(n):
        f = rnd.uniform(tight - 0.05, tight)
        g = round(r * f)
        g = min(g, math.floor(r - 1))
        g = max(g, 10)
        out.append(g)
        r = grow(r, g)
    return out


def V(p):
    return f"Vector2({int(round(p[0]))}, {int(round(p[1]))})"


def rect(x0, y0, x1, y1):
    return [(x0, y0), (x1, y0), (x1, y1), (x0, y1)]


class L:
    def __init__(self, hint, hero=(360, 270)):
        self.hint = hint
        self.hero = hero
        self.balls = []
        self.stones = []
        self.extra = {}
        self.dough = "FULL"

    def add(self, key, item):
        self.extra.setdefault(key, []).append(item)

    def clamp(self):
        self.balls = [((min(max(p[0], X0 + r + 1), X1 - r - 1), min(p[1], Y1 - r)), r) for p, r in self.balls]

    # --- Pruefung
    def check(self, name):
        self.clamp()
        r = 24.0
        for g in sorted(b[1] for b in self.balls):
            assert g < r - 0.5, (name, 'Wachstum', g, r)
            r = grow(r, g)
        allc = [(self.hero, 24)] + self.balls
        for p, rr in allc:
            assert X0 + rr - 1 <= p[0] <= X1 - rr + 1, (name, 'x', p, rr)
            assert p[1] <= Y1 - rr + 1, (name, 'y', p, rr)
        for i in range(len(allc)):
            for j in range(i + 1, len(allc)):
                (p, a), (q, b) = allc[i], allc[j]
                assert math.dist(p, q) > a + b + 8, (name, 'ueberlappt', p, q)
        for st in self.stones:
            xs = [v[0] for v in st]; ys = [v[1] for v in st]
            for p, rr in allc:
                if min(xs) - rr - 2 < p[0] < max(xs) + rr + 2 and min(ys) - rr - 2 < p[1] < max(ys) + rr + 2:
                    # erlaubt nur, wenn die Kugel oben auf dem Stein liegt
                    assert p[1] <= min(ys) - rr + 3, (name, 'im Stein', p, rr, st)
        for la in self.extra.get('lasers', []):
            for p, rr in allc:
                d = seg_dist(p, la['a'], la['b'])
                assert d > rr + 12, (name, 'Laser trifft Start', p)
        for th in self.extra.get('thorns', []):
            for p, rr in allc:
                assert seg_dist(p, th['a'], th['b']) > rr + 16, (name, 'Dornen am Start', p)
        for sk in self.extra.get('spikes', []):
            for p, rr in allc:
                assert math.dist(p, sk['pos']) > rr + sk['r'] + 30, (name, 'Stachel am Start', p)
        for be in self.extra.get('bees', []):
            for p, rr in allc:
                assert math.dist(p, be['pos']) > rr + 70, (name, 'Biene am Start', p)
        return r

    def gd(self, num):
        st = "".join(f"\n\t\t\t[{', '.join(V(v) for v in s)}]," for s in self.stones)
        b = "".join(f'\n\t\t\t{{"pos": {V(p)}, "r": {float(r)}}},' for p, r in self.balls)
        ex = ""
        for k, items in self.extra.items():
            ex += f'\n\t\t"{k}": [' + "".join(f"\n\t\t\t{fmt(it)}," for it in items) + "\n\t\t],"
        return f'''	# {num}
	{{
		"hint": "{self.hint}",
		"dough_color": Color(1, 1, 1),
		"dough": {self.dough},
		"stones": [{st}
		],
		"hero": {{"pos": {V(self.hero)}, "r": 24.0}},
		"greens": [{b}
		],{ex}
	}},
'''


def fmt(d):
    parts = []
    for k, v in d.items():
        if isinstance(v, tuple):
            parts.append(f'"{k}": {V(v)}')
        else:
            parts.append(f'"{k}": {float(v)}')
    return "{" + ", ".join(parts) + "}"


def seg_dist(p, a, b):
    ax, ay = a; bx, by = b; px, py = p
    dx, dy = bx - ax, by - ay
    t = max(0, min(1, ((px - ax) * dx + (py - ay) * dy) / (dx * dx + dy * dy)))
    return math.dist(p, (ax + t * dx, ay + t * dy))


def laser(a, b, on=0, off=0, ph=0):
    return {'a': a, 'b': b, 'on': on, 'off': off, 'phase': ph}


# --- Vorlagen -----------------------------------------------------------------

def t_zigzag(d, rnd):
    """Kugeln im Zickzack, Groesse waechst nach unten; spaeter mit Falle oben."""
    lv = L("Die Reihenfolge zählt!")
    n = 5 + int(d * 3)
    s = sizes(n, 0.82 + 0.13 * d, rnd)
    ys = [440 + i * (760 / (n - 1)) for i in range(n)]
    for i, (g, y) in enumerate(zip(s, ys)):
        x = 140 if i % 2 == 0 else 580
        y = min(y, Y1 - g)
        lv.balls.append(((x, y), g))
    if d > 0.4:
        # die zweitgroesste liegt weit oben in der Mitte: nicht zu frueh hin!
        p, g = lv.balls[-2]
        lv.balls[-2] = ((360, 600), g)
        lv.hint = "Die Grosse oben kommt später!"
    return lv


def t_gap(d, rnd):
    """Zuerst durch die Enge; Kleine oben dürfen erst nachher hinterher."""
    lv = L("Erst durch die Enge!")
    gx = rnd.choice([200, 360, 520])
    w = 54
    y = 560 + int(d * 80)
    lv.stones += [rect(20, y, gx - w // 2, y + 40), rect(gx + w // 2, y, 700, y + 40)]
    lv.hero = (gx, 270)
    s = sizes(5 + int(d * 2), 0.84 + 0.1 * d, rnd)
    up = [((140 if gx > 300 else 580, 420), s[0]), ((140 if gx > 300 else 580, y - s[1] - 4), s[1])]
    if gx == 360:
        up = [((150, 430), s[0]), ((570, y - s[1] - 4), s[1])]
    lv.balls += up
    below = s[2:]
    xs = [150, 570, 360, 150, 570]
    for i, g in enumerate(below):
        yy = min(y + 200 + i * (Y1 - y - 220) / max(1, len(below) - 1), Y1 - g)
        lv.balls.append(((xs[i % 5], yy), g))
    return lv


def t_laser_boulder(d, rnd):
    lv = L("Lass den Felsen in den Laser fallen!")
    left = rnd.random() < 0.5
    y = 760 + int(d * 120)
    if left:  # Kanone rechts, Felsen links? Kanone schiesst nach links, Fels rechts
        lv.add('lasers', laser((688, y), (32, y)))
        lv.stones.append(rect(470, y + 42, 700, y + 72))
        lv.add('boulders', {'pos': (585, y - 200), 'r': 42})
        lv.hero = (150, 270)
        sx = 150
    else:
        lv.add('lasers', laser((32, y), (688, y)))
        lv.stones.append(rect(20, y + 42, 250, y + 72))
        lv.add('boulders', {'pos': (135, y - 200), 'r': 42})
        lv.hero = (570, 270)
        sx = 570
    s = sizes(4 + int(d * 2), 0.85 + 0.1 * d, rnd)
    above = s[:2]
    lv.balls.append(((sx, 460), above[0]))
    lv.balls.append(((360, y - 120), above[1]))
    rest = s[2:]
    for i, g in enumerate(rest):
        yy = min(y + 150 + i * 130, Y1 - g)
        lv.balls.append(((150 if i % 2 == 0 else 560, yy), g))
    if d > 0.5:
        lv.add('lasers', laser((32, 560), (688, 560), 1.6, 1.6, rnd.random() * 3))
        lv.hint = "Zwei Laser! Einer blinkt."
    return lv


def t_blink(d, rnd):
    lv = L("Warte auf die Lücke!")
    k = 2 + int(d * 2)
    ys = [520 + i * (600 / k) for i in range(k)]
    on = 1.8 - 0.6 * d
    for i, y in enumerate(ys):
        lv.add('lasers', laser((32, y), (688, y), on, 1.6, i * 0.9))
    s = sizes(k + 2, 0.85 + 0.1 * d, rnd)
    yb = [430] + [y + 75 for y in ys] + [Y1]
    for i, g in enumerate(s):
        yy = min(yb[min(i, len(yb) - 1)], Y1 - g)
        if i == len(s) - 1:
            yy = Y1 - g
        lv.balls.append(((150 if i % 2 == 0 else 570, yy), g))
    return lv


def t_bees(d, rnd):
    lv = L("Die Biene! Grab nicht zu früh zu ihr.")
    nb = 1 + (1 if d > 0.5 else 0)
    lv.add('bees', {'pos': (590, 430), 'speed': 75 + 25 * d})
    if nb > 1:
        lv.add('bees', {'pos': (130, 1000), 'speed': 75 + 25 * d})
        lv.hint = "Zwei Bienen! Sie stechen auch die Roten."
    s = sizes(5 + int(d * 2), 0.84 + 0.1 * d, rnd)
    spots = [(150, 480), (360, 640), (580, 760), (150, 860), (420, 980), (590, 1120), (250, 1200)]
    for g, p in zip(s, spots):
        lv.balls.append(((p[0], min(p[1], Y1 - g)), g))
    lv.hero = (200, 270)
    return lv


def t_fans(d, rnd):
    lv = L("Lass dich hochpusten!")
    lv.dough = "[Rect2(20, 300, 680, 200)]"
    lv.add('fans', {'pos': (360, 1240), 'angle': 0, 'length': 620, 'strength': 1900})
    lv.stones += [rect(20, 640, 190, 670), rect(530, 640, 700, 670), rect(20, 900, 150, 930), rect(570, 900, 700, 930)]
    s = sizes(6, 0.84 + 0.1 * d, rnd)
    # Reihenfolge raeumlich gemischt: links oben klein, rechts unten gross ...
    spots = [(90, 640), (620, 900), (610, 640), (85, 900), (110, 1240), (620, 1240)]
    for g, p in zip(s, spots):
        lv.balls.append(((p[0], p[1] - g - 1), g))
    if d > 0.5:
        lv.add('spikes', {'pos': (360, 360), 'r': 16})
        lv.hint = "Pass auf die Stachelkugel auf!"
    return lv


def t_springs(d, rnd):
    lv = L("Hüpf von Trampolin zu Trampolin!")
    lv.dough = "[Rect2(20, 300, 680, 220)]"
    lv.add('springs', {'pos': (200, 1240), 'angle': 10})
    lv.add('springs', {'pos': (520, 1240), 'angle': -10})
    lv.stones += [rect(20, 720, 160, 750), rect(560, 720, 700, 750), rect(290, 560, 430, 590)]
    s = sizes(5, 0.84 + 0.1 * d, rnd)
    spots = [(90, 720), (630, 720), (360, 560), (60, 1240), (660, 1240)]
    for g, p in zip(s, spots):
        lv.balls.append(((p[0], p[1] - g - 1), g))
    lv.hero = (360, 270)
    if d > 0.5:
        lv.add('thorns', {'a': (300, 1240), 'b': (420, 1240)})
        lv.hint = "Nicht in die Dornen fallen!"
    return lv


def t_portals(d, rnd):
    lv = L("Welches Portal führt wohin?")
    lv.stones += [rect(240, 300, 260, 1240), rect(460, 300, 480, 1240)]
    lv.hero = (360, 270)
    s = sizes(6, 0.84 + 0.1 * d, rnd)
    # Mitte -> rechts oben, rechts unten -> links oben
    lv.add('portals', {'a': (360, 1190), 'b': (590, 400)})
    lv.add('portals', {'a': (590, 1190), 'b': (130, 400)})
    spots = [(360, 700), (590, 560), (590, 900), (130, 600), (130, 900), (130, 1240)]
    for g, p in zip(s, spots):
        lv.balls.append(((p[0], min(p[1], Y1 - g) if p[1] < 1240 else Y1 - g), g))
    if d > 0.5:
        lv.add('lasers', laser((484, 780), (688, 780), 1.5, 1.5))
    return lv


def t_thorns(d, rnd):
    lv = L("Dornen überall! Vorsichtig graben.")
    lv.stones += [rect(20, 640, 300, 670), rect(420, 900, 700, 930)]
    lv.add('thorns', {'a': (24, 640), 'b': (296, 640)})
    lv.add('thorns', {'a': (424, 900), 'b': (696, 900)})
    lv.add('thorns', {'a': (20, 1240), 'b': (300, 1240)})
    s = sizes(5 + int(d * 2), 0.84 + 0.1 * d, rnd)
    spots = [(560, 470), (400, 720), (150, 820), (560, 1060), (440, 1240), (620, 1240), (200, 1060)]
    for g, p in zip(s, spots):
        lv.balls.append(((p[0], p[1] if p[1] < 1240 else Y1 - g), g))
    lv.hero = (560, 270)
    return lv


def t_spikerain(d, rnd):
    lv = L("Stacheln fallen, wenn du gräbst!")
    for x in [150, 360, 570][: 2 + int(d * 1.5)]:
        lv.add('spikes', {'pos': (x, 360), 'r': 16 + 4 * d})
    s = sizes(5 + int(d * 2), 0.84 + 0.1 * d, rnd)
    spots = [(260, 560), (470, 680), (150, 820), (580, 900), (360, 1040), (150, 1190), (580, 1190)]
    for g, p in zip(s, spots):
        lv.balls.append(((p[0], min(p[1], Y1 - g)), g))
    lv.hero = (250, 300 + 0)
    lv.hero = (360, 470)
    return lv


def t_stairs(d, rnd):
    lv = L("Die Treppe runter, aber in welcher Reihenfolge?")
    lv.stones += [rect(20, 520, 230, 560), rect(245, 720, 475, 760), rect(490, 920, 700, 960)]
    lv.hero = (60, 496)
    s = sizes(6, 0.86 + 0.09 * d, rnd)
    spots = [(170, 520), (430, 720), (300, 720), (640, 920), (540, 920), (200, 1240)]
    # spaeter: die groesseren liegen vorne auf der Stufe
    if d > 0.5:
        spots = [(170, 520), (300, 720), (430, 720), (540, 920), (640, 920), (200, 1240)]
        lv.hint = "Der Grosse steht im Weg! Kipp das Handy."
    for g, p in zip(s, spots):
        lv.balls.append(((p[0], p[1] - g - 1), g))
    return lv


def t_mix(d, rnd):
    lv = L("Alles auf einmal!")
    lv.stones += [rect(20, 760, 250, 790)]
    lv.add('lasers', laser((688, 720), (32, 720)))
    lv.add('boulders', {'pos': (560, 520), 'r': 40})
    lv.stones.append(rect(470, 762, 700, 792))
    lv.add('bees', {'pos': (590, 1100), 'speed': 80})
    lv.add('thorns', {'a': (24, 760), 'b': (246, 760)})
    s = sizes(5 + int(d * 2), 0.85 + 0.1 * d, rnd)
    spots = [(150, 460), (360, 560), (150, 640), (360, 900), (150, 1100), (360, 1240), (150, 1240)]
    for g, p in zip(s, spots):
        lv.balls.append(((p[0], p[1] if p[1] < 1240 else Y1 - g), g))
    lv.hero = (150, 280)
    return lv


TEMPLATES = [t_zigzag, t_gap, t_blink, t_bees, t_laser_boulder, t_fans, t_stairs,
             t_springs, t_thorns, t_portals, t_spikerain, t_mix]


def main():
    rnd = random.Random(2026)
    out = []
    names = []
    num = 67
    for i in range(66):
        d = i / 65
        t = TEMPLATES[i % len(TEMPLATES)]
        for attempt in range(200):
            lv = t(d, rnd)
            try:
                lv.check(f"{num} {t.__name__}")
                break
            except AssertionError as e:
                err = e
        else:
            raise SystemExit(f"Level {num} ({t.__name__}) geht nicht: {err}")
        out.append(lv.gd(f"{num} {t.__name__[2:]}"))
        names.append(t.__name__)
        num += 1
    with open('scripts/levels_hard.gd', 'w') as f:
        f.write('extends RefCounted\n## Automatisch erzeugt von tools/levelgen.py: Level 67-132 (schwieriger).\n\n')
        f.write('const FULL := [Rect2(20, 300, 680, 940)]\n\nconst ALL := [\n' + "".join(out) + ']\n')
    print('ok', len(out))


main()
