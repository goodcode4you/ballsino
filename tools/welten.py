#!/usr/bin/env python3
"""Malt Hintergruende und Erde der Welten 7 bis 14 (alles selbst gezeichnet).

    python3 tools/welten.py                  alles
    python3 tools/welten.py dino keks        nur diese Welten
    python3 tools/welten.py --nur=bg dino    nur Hintergrund (oder --nur=erde)

Hintergruende sind SVG-Bilder: ruhige Silhouetten Ton in Ton, damit sie beim
Spielen nicht ablenken. Gezeichnet werden sie von Chromium (Pfad unten).
Die Erde ist kachelbar (512 x 512) und kommt aus numpy, Verzierungen aus SVG.
Regel fuer gute Sicht: helle Erde vor dunklem Hintergrund oder umgekehrt, und
nie viel Gruen oder Rot, denn so sehen die Kugeln aus.
"""
import math
import os
import random
import subprocess
import sys
import tempfile

import numpy as np
from PIL import Image, ImageFilter

HIER = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
CHROME = os.environ.get("CHROME", "/opt/pw-browsers/chromium")
W, H = 720, 1280


# ---------------------------------------------------------------- SVG-Werkzeug

def svg_bild(inhalt, breite, hoehe, defs="", ueber=2):
    """Zeichnet SVG mit Chromium und gibt ein RGBA-Bild zurueck."""
    svg = (f'<svg xmlns="http://www.w3.org/2000/svg" width="{breite}" height="{hoehe}" '
           f'viewBox="0 0 {breite} {hoehe}"><defs>{defs}</defs>{inhalt}</svg>')
    html = f'<html><body style="margin:0;background:transparent">{svg}</body></html>'
    with tempfile.TemporaryDirectory() as d:
        with open(f"{d}/b.html", "w") as f:
            f.write(html)
        # Chromium im Fenster braucht etwas Platz unter dem Bild
        subprocess.run([CHROME, "--headless", "--no-sandbox", "--disable-gpu", "--hide-scrollbars",
                        "--default-background-color=00000000", f"--force-device-scale-factor={ueber}",
                        f"--window-size={breite},{hoehe + 200}", f"--screenshot={d}/b.png", f"file://{d}/b.html"],
                       check=True, stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)
        im = Image.open(f"{d}/b.png").convert("RGBA").crop((0, 0, breite * ueber, hoehe * ueber))
        return im.resize((breite, hoehe), Image.LANCZOS)


def verlauf(name, farben, x2=0, y2=1):
    """Linearer Verlauf von oben nach unten: [(Stelle, Farbe[, Deckkraft]), ...]"""
    stops = "".join(f'<stop offset="{f[0]}" stop-color="{f[1]}" stop-opacity="{f[2] if len(f) > 2 else 1}"/>' for f in farben)
    return f'<linearGradient id="{name}" x1="0" y1="0" x2="{x2}" y2="{y2}">{stops}</linearGradient>'


def schein(name, farbe, innen=0.9):
    return (f'<radialGradient id="{name}"><stop offset="0" stop-color="{farbe}" stop-opacity="{innen}"/>'
            f'<stop offset="1" stop-color="{farbe}" stop-opacity="0"/></radialGradient>')


def huegel(y, hoehe, farbe, wellen=2.0, phase=0.0, deck=1.0):
    """Sanfter Huegelzug ueber die ganze Breite."""
    pts = []
    for i in range(0, 37):
        x = i * 20
        yy = y - hoehe * (0.5 + 0.5 * math.sin(x / W * wellen * 2 * math.pi + phase)) - hoehe * 0.25 * math.sin(x / W * wellen * 4.6 + phase * 2.1)
        pts.append(f"{x},{yy:.1f}")
    return f'<path d="M0,{H} L{" L".join(pts)} L{W},{H} Z" fill="{farbe}" opacity="{deck}"/>'


def wolke(x, y, s, farbe="#fff", deck=0.5):
    kreise = [(0, 0, 46), (44, -26, 40), (88, -6, 44), (130, 8, 32), (-40, 12, 30)]
    c = "".join(f'<circle cx="{x + a * s:.1f}" cy="{y + b * s:.1f}" r="{r * s:.1f}"/>' for a, b, r in kreise)
    c += f'<rect x="{x - 66 * s:.1f}" y="{y + 6 * s:.1f}" width="{226 * s:.1f}" height="{36 * s:.1f}" rx="{18 * s:.1f}"/>'
    return f'<g fill="{farbe}" opacity="{deck}">{c}</g>'


def punkte(n, x0, y0, x1, y1, r0, r1, farbe, deck, samen):
    rng = random.Random(samen)
    s = ""
    for _ in range(n):
        s += (f'<circle cx="{rng.uniform(x0, x1):.1f}" cy="{rng.uniform(y0, y1):.1f}" '
              f'r="{rng.uniform(r0, r1):.1f}" opacity="{rng.uniform(deck * 0.4, deck):.2f}"/>')
    return f'<g fill="{farbe}">{s}</g>'


def himmel(farben):
    return verlauf("himmel", farben), f'<rect width="{W}" height="{H}" fill="url(#himmel)"/>'


# ---------------------------------------------------------------- Hintergruende

def bg_regenbogen():
    d, s = himmel([(0, "#6b74d0"), (0.45, "#857fd9"), (1, "#9a88d8")])
    s += punkte(30, 0, 110, W, 640, 1.4, 3.4, "#ffffff", 0.75, 3)
    farben = ["#e79ab4", "#eeb596", "#ecd798", "#a3d6b8", "#96c2ea", "#b6a2ea"]
    for i, f in enumerate(farben):
        r = 606 - i * 27
        s += f'<path d="M{360 - r},800 A{r},{r} 0 0 1 {360 + r},800" fill="none" stroke="{f}" stroke-width="28" opacity="0.72"/>'
    s += wolke(40, 190, 0.8, "#9c97e2", 0.9) + wolke(560, 262, 0.7, "#a29de5", 0.9)
    s += wolke(-20, 660, 1.5, "#a19be4", 1) + wolke(480, 700, 1.7, "#a7a1e6", 1)
    s += wolke(150, 830, 1.5, "#aca6e8", 1)
    s += wolke(-60, 960, 2.3, "#b2abe9", 1) + wolke(400, 1000, 2.4, "#b7b0eb", 1)
    s += wolke(-80, 1200, 3.0, "#bdb5ed", 1) + wolke(300, 1230, 3.2, "#c3bbef", 1)
    return d, s


def _saurier(x, y, s, farbe, deck=1.0, spiegeln=1):
    """Langhals von der Seite; (x, y) ist der Boden unter dem Bauch."""
    koerper = ("M-190,-58 C-160,-60 -130,-84 -96,-112 C-50,-146 20,-146 62,-122 "
               "C92,-140 116,-196 130,-262 C140,-312 150,-346 178,-358 C206,-368 236,-356 246,-340 "
               "C254,-328 246,-318 230,-316 C212,-314 196,-312 190,-296 C180,-262 176,-196 150,-140 "
               "C136,-108 118,-84 96,-72 L98,0 L64,0 L58,-52 C20,-44 -20,-44 -52,-52 L-56,0 L-90,0 L-92,-70 "
               "C-120,-58 -156,-44 -190,-46 C-200,-48 -200,-56 -190,-58 Z")
    return (f'<g transform="translate({x},{y}) scale({s * spiegeln},{s})" fill="{farbe}" opacity="{deck}"><path d="{koerper}"/></g>')


def _flugsaurier(x, y, s, farbe, deck=1.0):
    p = ("M0,0 C-26,-30 -70,-40 -118,-22 C-90,-20 -72,-10 -62,4 C-46,-4 -28,2 -16,14 L-6,30 L4,14 "
         "C18,0 36,-6 52,0 C60,-14 80,-24 108,-28 C62,-44 22,-30 0,0 Z M4,2 L30,-16 L46,-14 L20,6 Z")
    return f'<path transform="translate({x},{y}) scale({s})" d="{p}" fill="{farbe}" opacity="{deck}"/>'


def _farn(x, y, s, farbe, deck=1.0, neigung=0):
    teile = ""
    for a in (-62, -36, -12, 14, 38, 64):
        blatt = "M0,0 C10,-40 8,-90 0,-150 C-8,-90 -10,-40 0,0 Z"
        teile += f'<path transform="rotate({a + neigung})" d="{blatt}"/>'
    return f'<g transform="translate({x},{y}) scale({s})" fill="{farbe}" opacity="{deck}">{teile}</g>'


def bg_dino():
    d, s = himmel([(0, "#a9d9d2"), (0.22, "#f6e6bd"), (0.6, "#fcdcae"), (1, "#f8cba0")])
    d += schein("sonne", "#fff6d8")
    s += '<circle cx="545" cy="250" r="230" fill="url(#sonne)"/><circle cx="545" cy="250" r="78" fill="#fff3cc" opacity="0.85"/>'
    s += _flugsaurier(190, 205, 0.72, "#d9b48e", 0.8) + _flugsaurier(385, 168, 0.42, "#d9b48e", 0.65)
    # ferner Vulkan mit Rauch
    s += '<path d="M-60,760 L150,470 C170,452 214,452 232,470 L470,760 Z" fill="#f4cda3"/>'
    s += wolke(170, 420, 0.75, "#fff1d6", 0.55) + wolke(240, 370, 0.5, "#fff1d6", 0.45)
    s += huegel(760, 60, "#f2c89c", 1.3, 0.8)
    s += _saurier(480, 800, 0.82, "#e2ad84")
    s += huegel(830, 40, "#edbd90", 1.7, 2.4)
    s += _saurier(130, 1010, 0.62, "#d8a07a", 1.0, 1)
    s += huegel(1020, 60, "#e6b185", 1.2, 4.0)
    s += _farn(640, 1060, 1.3, "#d89f76") + _farn(40, 1130, 1.5, "#d3986f", 1, 8)
    s += huegel(1180, 50, "#dea679", 1.6, 1.0)
    s += _farn(430, 1230, 1.4, "#cf9268", 1, -6)
    return d, s


def _haus(x, y, s, farbe, guss, licht):
    """Lebkuchenhaus; (x, y) ist unten in der Mitte."""
    return (f'<g transform="translate({x},{y}) scale({s})">'
            f'<rect x="-74" y="-130" width="148" height="130" rx="8" fill="{farbe}"/>'
            f'<rect x="34" y="-236" width="28" height="70" rx="5" fill="{farbe}"/>'
            f'<path d="M-104,-122 L0,-236 L104,-122 Q92,-104 80,-118 Q68,-102 54,-118 Q40,-102 26,-118 Q13,-102 0,-118 '
            f'Q-13,-102 -26,-118 Q-40,-102 -54,-118 Q-68,-102 -80,-118 Q-92,-104 -104,-122 Z" fill="{guss}"/>'
            f'<path d="M-22,0 L-22,-50 Q0,-76 22,-50 L22,0 Z" fill="{licht}"/>'
            f'<rect x="-60" y="-84" width="28" height="30" rx="6" fill="{licht}"/><rect x="34" y="-84" width="28" height="30" rx="6" fill="{licht}"/>'
            f'<circle cx="0" cy="-160" r="13" fill="{licht}"/></g>')


def _zuckerstange(x, y, s, hell, dunkel, spiegeln=1):
    return (f'<g transform="translate({x},{y}) scale({s * spiegeln},{s})" fill="none" stroke-linecap="round">'
            f'<path d="M0,0 L0,-150 C0,-200 66,-200 66,-150" stroke="{hell}" stroke-width="24"/>'
            f'<path d="M0,0 L0,-150 C0,-200 66,-200 66,-150" stroke="{dunkel}" stroke-width="24" stroke-dasharray="16 26" stroke-linecap="butt"/></g>')


def bg_keks():
    d, s = himmel([(0, "#2f2039"), (0.5, "#432943"), (1, "#54334a")])
    d += schein("mond", "#f3d7ae", 0.35) + schein("fenster", "#ffd58a", 0.55)
    s += punkte(60, 0, 110, W, 900, 1.5, 3.6, "#f7e3ee", 0.6, 8)
    # der Mond ist ein Keks
    s += '<circle cx="560" cy="222" r="170" fill="url(#mond)"/><circle cx="560" cy="222" r="74" fill="#b98d74"/>'
    for a, b, r in [(-26, -30, 10), (22, -34, 8), (38, 4, 11), (-40, 12, 8), (-4, 8, 10), (16, 42, 9), (-24, 46, 7)]:
        s += f'<circle cx="{560 + a}" cy="{222 + b}" r="{r}" fill="#6d4a50"/>'
    s += huegel(690, 70, "#4b2d47", 1.4, 1.1)
    s += '<circle cx="170" cy="640" r="170" fill="url(#fenster)"/>'
    s += _haus(170, 730, 1.05, "#66424c", "#93707f", "#d3a06d")
    s += _haus(560, 790, 0.82, "#5f3d4e", "#8a6878", "#c59268")
    s += huegel(860, 60, "#55334c", 1.2, 3.6)
    s += _zuckerstange(340, 900, 0.8, "#957082", "#76465d")
    s += huegel(1010, 60, "#5e3a52", 1.6, 0.4)
    s += _zuckerstange(620, 1080, 1.0, "#9c7788", "#7d4c62", -1)
    s += _haus(250, 1090, 0.7, "#6f4850", "#9a7685", "#d3a06d")
    s += huegel(1160, 50, "#684158", 1.3, 2.2)
    return d, s


def _kristalle(x, y, s, farben, samen, deck=1.0, winkel=0):
    rng = random.Random(samen)
    g = ""
    for i, a in enumerate((-40, 34, -20, 18, 0)):
        h = rng.uniform(90, 130) + (4 - abs(a) / 10) * 22
        b = rng.uniform(17, 25)
        f1, f2 = farben
        k = f'<path d="M{-b},0 L{-b},{-h} L0,{-h - b * 1.7} L0,0 Z" fill="{f1}"/><path d="M0,0 L0,{-h - b * 1.7} L{b},{-h} L{b},0 Z" fill="{f2}"/>'
        g += f'<g transform="rotate({a + rng.uniform(-4, 4):.1f})">{k}</g>'
    return f'<g transform="translate({x},{y}) rotate({winkel}) scale({s})" opacity="{deck}">{g}</g>'


def bg_kristall():
    d, s = himmel([(0, "#102b3c"), (0.5, "#163d50"), (1, "#1d5063")])
    d += schein("licht", "#7fe3ee", 0.32) + schein("lila", "#b58cf0", 0.3)
    s += '<circle cx="150" cy="700" r="330" fill="url(#licht)"/><circle cx="600" cy="500" r="300" fill="url(#lila)"/>'
    s += '<circle cx="520" cy="1080" r="340" fill="url(#licht)"/>'
    # Tropfsteine von oben
    for x, b, h, f in [(40, 60, 300, "#0d2432"), (140, 40, 210, "#0f2938"), (250, 34, 170, "#0d2432"), (420, 44, 230, "#0f2938"),
                       (520, 36, 180, "#0d2432"), (640, 70, 330, "#0d2432"), (700, 40, 240, "#0f2938")]:
        s += f'<path d="M{x - b},0 C{x - b * 0.5},{h * 0.5} {x - b * 0.2},{h * 0.8} {x},{h} C{x + b * 0.2},{h * 0.8} {x + b * 0.5},{h * 0.5} {x + b},0 Z" fill="{f}"/>'
    s += huegel(800, 80, "#174256", 1.3, 0.3)
    s += _kristalle(150, 790, 1.15, ("#3f8a9e", "#33758b"), 4, 0.7) + _kristalle(590, 770, 0.95, ("#6d62ab", "#5a4f98"), 9, 0.7)
    s += huegel(960, 70, "#1b4c61", 1.5, 2.6)
    s += _kristalle(400, 1000, 0.9, ("#4594a7", "#387f95"), 2, 0.7)
    s += huegel(1120, 60, "#20586d", 1.2, 4.4)
    s += _kristalle(90, 1180, 1.2, ("#7569b0", "#6156a0"), 7, 0.75) + _kristalle(620, 1190, 1.35, ("#4a9aad", "#3c869b"), 5, 0.75)
    s += huegel(1240, 30, "#256479", 1.7, 1.2)
    s += punkte(40, 0, 130, W, 1200, 1.4, 3.2, "#c9f6ff", 0.7, 12)
    return d, s


def bg_vulkan():
    d, s = himmel([(0, "#ffe6b0"), (0.4, "#ffd596"), (1, "#fbc394")])
    d += schein("glut", "#fff4cf", 0.95) + verlauf("lava", [(0, "#ffb45c"), (1, "#f58f4f")])
    s += '<circle cx="380" cy="330" r="330" fill="url(#glut)"/>'
    # Rauch
    for x, y, r, o in [(380, 300, 60, 0.5), (430, 240, 74, 0.42), (350, 210, 62, 0.4), (480, 180, 84, 0.34), (400, 150, 70, 0.3), (560, 150, 66, 0.26)]:
        s += f'<circle cx="{x}" cy="{y}" r="{r}" fill="#fff3e0" opacity="{o}"/>'
    # grosser Vulkan
    s += '<path d="M-40,860 C120,800 240,560 300,392 C316,376 446,376 462,392 C520,560 640,800 780,860 L780,1280 L-40,1280 Z" fill="#efb491"/>'
    s += '<path d="M300,392 C316,376 446,376 462,392 C470,414 480,440 486,460 C470,478 462,440 446,446 C432,452 436,520 418,522 C402,522 408,452 390,450 C372,450 376,492 360,490 C346,488 346,440 330,440 C312,440 300,470 280,452 C288,432 294,412 300,392 Z" fill="url(#lava)" opacity="0.9"/>'
    s += '<path d="M-80,980 L80,760 C94,746 130,746 144,760 L330,980 Z" fill="#eaaa87"/>'
    s += '<path d="M430,1010 L600,800 C612,788 646,788 660,800 L820,1010 Z" fill="#e8a683"/>'
    s += huegel(990, 50, "#e6a27f", 1.5, 0.9)
    s += huegel(1110, 50, "#de9776", 1.2, 3.1)
    s += huegel(1220, 40, "#d58c6d", 1.7, 5.0)
    s += punkte(34, 0, 130, W, 860, 2, 4.5, "#ff9a52", 0.6, 21)
    return d, s


def _baum(x, y, s, farbe, deck=1.0):
    """Knorriger Baum mit runder Krone."""
    return (f'<g transform="translate({x},{y}) scale({s})" fill="{farbe}" opacity="{deck}">'
            '<path d="M-26,0 C-14,-60 -16,-130 -12,-220 L12,-220 C16,-130 14,-60 30,0 Z"/>'
            '<path d="M-8,-150 C-40,-170 -56,-190 -66,-220 L-56,-222 C-40,-196 -22,-184 -4,-176 Z"/>'
            '<circle cx="0" cy="-300" r="92"/><circle cx="-74" cy="-262" r="62"/><circle cx="76" cy="-258" r="64"/><circle cx="-34" cy="-356" r="58"/><circle cx="44" cy="-352" r="56"/></g>')


def _pilz(x, y, s, kappe, stiel, punkt, deck=1.0):
    return (f'<g transform="translate({x},{y}) scale({s})" opacity="{deck}"><path d="M-14,0 C-8,-24 -10,-44 -8,-60 L8,-60 C10,-44 8,-24 14,0 Z" fill="{stiel}"/>'
            f'<path d="M-48,-54 C-48,-104 48,-104 48,-54 C30,-46 -30,-46 -48,-54 Z" fill="{kappe}"/>'
            f'<circle cx="-18" cy="-74" r="7" fill="{punkt}"/><circle cx="12" cy="-82" r="6" fill="{punkt}"/><circle cx="26" cy="-64" r="5" fill="{punkt}"/></g>')


def bg_wald():
    d, s = himmel([(0, "#b9dbe4"), (0.45, "#b3d8e1"), (1, "#a5cfda")])
    d += schein("mond", "#f7fbe8", 0.9) + schein("funke", "#fff7b8", 0.95)
    s += '<circle cx="520" cy="235" r="230" fill="url(#mond)"/><circle cx="520" cy="235" r="66" fill="#fbfdf0" opacity="0.9"/>'
    for x, y, g in [(60, 760, 1.25), (230, 740, 1.0), (400, 750, 1.15), (580, 745, 1.05), (700, 770, 1.3)]:
        s += _baum(x, y, g, "#a5cfda")
    s += huegel(780, 40, "#a2ccd8", 1.4, 0.4)
    for x, y, g in [(-10, 960, 1.35), (170, 930, 1.05), (610, 950, 1.35)]:
        s += _baum(x, y, g, "#93c0ce")
    s += huegel(960, 50, "#90bdcc", 1.2, 2.8)
    s += _pilz(400, 965, 1.25, "#9fcad6", "#b6d9e1", "#cfe7ec") + _pilz(470, 975, 0.8, "#9fcad6", "#b6d9e1", "#cfe7ec")
    s += _baum(330, 1190, 1.15, "#80b1c2") + _baum(720, 1200, 1.4, "#80b1c2")
    s += huegel(1160, 50, "#7cadbf", 1.5, 5.2)
    s += _pilz(110, 1165, 1.6, "#8bb9c8", "#a5cdd8", "#c3e0e6")
    rng = random.Random(5)
    for _ in range(16):
        x, y, r = rng.uniform(20, 700), rng.uniform(150, 1150), rng.uniform(9, 18)
        s += f'<circle cx="{x:.0f}" cy="{y:.0f}" r="{r:.0f}" fill="url(#funke)"/>'
    return d, s


def _palme(x, y, s, farbe, spiegeln=1):
    blaetter = ""
    for a in (-100, -62, -24, 20, 60, 98):
        blaetter += f'<path transform="translate(44,-250) rotate({a})" d="M0,0 C30,-40 34,-100 8,-150 C-10,-110 -22,-50 0,0 Z"/>'
    return (f'<g transform="translate({x},{y}) scale({s * spiegeln},{s})" fill="{farbe}">'
            f'<path d="M-14,0 C-10,-90 8,-180 36,-254 L52,-248 C32,-176 18,-90 18,0 Z"/>{blaetter}'
            '<circle cx="36" cy="-240" r="13"/><circle cx="56" cy="-238" r="12"/></g>')


def _schiff(x, y, s, rumpf, segel, deck=1.0):
    return (f'<g transform="translate({x},{y}) scale({s})" opacity="{deck}">'
            f'<path d="M-120,-40 L-104,16 C-60,30 60,30 96,16 L134,-56 L96,-46 L96,-30 L-92,-30 L-92,-44 Z" fill="{rumpf}"/>'
            f'<rect x="-44" y="-214" width="8" height="190" fill="{rumpf}"/><rect x="38" y="-184" width="8" height="160" fill="{rumpf}"/>'
            f'<path d="M-92,-190 C-60,-178 -20,-178 12,-190 C24,-150 24,-110 12,-70 C-20,-60 -60,-60 -92,-70 C-80,-110 -80,-150 -92,-190 Z" fill="{segel}"/>'
            f'<path d="M12,-164 C34,-154 52,-154 78,-164 C88,-130 88,-100 78,-66 C54,-58 34,-58 16,-66 C26,-100 26,-130 12,-164 Z" fill="{segel}"/>'
            f'<path d="M-36,-214 L-2,-204 L-36,-192 Z" fill="{rumpf}"/></g>')


def bg_insel():
    d, s = himmel([(0, "#4fb7d3"), (0.36, "#86d9df"), (0.37, "#3aa3c4"), (1, "#15638f")])
    d += schein("sonne", "#fdf7cf", 0.75)
    s += '<circle cx="150" cy="230" r="210" fill="url(#sonne)"/><circle cx="150" cy="230" r="58" fill="#fbf3c4" opacity="0.9"/>'
    s += wolke(430, 190, 0.8, "#ffffff", 0.35) + wolke(590, 290, 0.6, "#ffffff", 0.28)
    s += '<path d="M430,474 C470,430 560,408 640,420 C690,428 730,450 760,474 Z" fill="#3b93b0"/>'
    s += _palme(560, 430, 0.5, "#3589a7") + _palme(640, 432, 0.38, "#3589a7", -1)
    s += _schiff(215, 560, 0.95, "#2a7fa3", "#9fdce4", 0.9)
    wellen = [(560, "#3399bd"), (660, "#2b8db4"), (780, "#2580a9"), (910, "#1f739d"), (1050, "#1a6791"), (1180, "#155b84")]
    for i, (y, f) in enumerate(wellen):
        p = f"M-40,{y}"
        for k in range(7):
            p += f" q30,-26 60,-6 t60,6"
        s += f'<path d="{p} L760,{H} L-40,{H} Z" fill="{f}"/>'
    s += '<path d="M470,1280 C520,1150 640,1090 760,1080 L760,1280 Z" fill="#124f74"/>' + _palme(610, 1130, 0.9, "#0f4566", -1)
    return d, s


def _kran(x, y, s, farbe, deck=1.0, spiegeln=1):
    gitter = "".join(f'<path d="M-14,{-i * 46} L14,{-i * 46 - 46} M14,{-i * 46} L-14,{-i * 46 - 46}"/>' for i in range(10))
    arm = "".join(f'<path d="M{i * 38},-520 L{i * 38 + 19},-548 L{i * 38 + 38},-520"/>' for i in range(8))
    return (f'<g transform="translate({x},{y}) scale({s * spiegeln},{s})" stroke="{farbe}" fill="none" stroke-width="7" opacity="{deck}">'
            f'<path d="M-14,0 L-14,-500 M14,0 L14,-500" stroke-width="9"/>{gitter}'
            f'<path d="M-130,-520 L320,-520 M0,-548 L304,-548" stroke-width="9"/>{arm}'
            f'<path d="M0,-600 L-120,-522 M0,-600 L230,-548 M0,-600 L0,-500" stroke-width="6"/>'
            f'<rect x="-140" y="-520" width="60" height="46" fill="{farbe}"/><rect x="-24" y="-510" width="48" height="40" fill="{farbe}"/>'
            f'<path d="M250,-520 L250,-380" stroke-width="5"/><path d="M250,-380 q-16,14 0,28 q18,-2 14,-16" stroke-width="8"/></g>')


def _bagger(x, y, s, farbe, fenster, deck=1.0, spiegeln=1):
    return (f'<g transform="translate({x},{y}) scale({s * spiegeln},{s})" fill="{farbe}" opacity="{deck}">'
            '<rect x="-110" y="-46" width="220" height="46" rx="23"/>'
            '<path d="M-100,-62 L-100,-126 L-6,-134 L-6,-196 C-6,-206 2,-210 10,-210 L70,-210 C82,-210 90,-196 92,-184 L100,-62 Z"/>'
            f'<path d="M10,-192 L66,-192 L76,-136 L10,-136 Z" fill="{fenster}"/>'
            '<path d="M84,-124 L176,-268 C184,-278 200,-276 204,-264 L262,-128 L240,-118 L186,-228 L112,-96 Z"/>'
            '<path d="M222,-140 L276,-130 C286,-104 276,-74 250,-62 L204,-60 C196,-84 200,-116 222,-140 Z"/></g>')


def bg_baustelle():
    d, s = himmel([(0, "#fdf3d6"), (0.5, "#fdeecb"), (1, "#fae3b6")])
    d += schein("sonne", "#ffffff", 0.9)
    s += '<circle cx="130" cy="240" r="200" fill="url(#sonne)"/>'
    s += wolke(80, 210, 0.7, "#ffffff", 0.6) + wolke(330, 300, 0.55, "#ffffff", 0.5)
    s += _kran(470, 770, 1.12, "#f0d29c", 1.0, -1)
    # Rohbau
    for r in range(4):
        for c in range(3):
            s += f'<rect x="{18 + c * 74}" y="{540 + r * 74}" width="54" height="54" fill="none" stroke="#f4dcae" stroke-width="14"/>'
    s += huegel(850, 50, "#f5dba8", 1.3, 0.5)
    s += _bagger(500, 905, 1.0, "#e9c284", "#f8e6c2", 1.0, -1)
    s += huegel(960, 50, "#f1d39d", 1.6, 3.3)
    s += '<path d="M60,1120 L190,960 C200,950 220,950 230,960 L380,1120 Z" fill="#ecca90"/>'
    s += huegel(1130, 40, "#ebc88d", 1.2, 1.9)
    s += _bagger(180, 1190, 0.7, "#dfb57a", "#f1d6a4")
    s += huegel(1220, 40, "#e5bf82", 1.5, 4.4)
    return d, s


# ---------------------------------------------------------------- Erde (kachelbar)

N = 512


def farbe(h):
    return np.array([int(h[i:i + 2], 16) for i in (1, 3, 5)], np.float32) / 255.0


def rauschen(felder, samen, oktaven=3):
    """Weiches, kachelbares Rauschen von 0 bis 1; felder = Flecken pro Kachel."""
    rng = np.random.default_rng(samen)
    summe, staerke, gesamt = np.zeros((N, N), np.float32), 1.0, 0.0
    fx = np.fft.fftfreq(N) * N
    r2 = fx[:, None] ** 2 + fx[None, :] ** 2
    for o in range(oktaven):
        f0 = felder * 2 ** o
        f = np.fft.fft2(rng.standard_normal((N, N))) * np.exp(-((np.sqrt(r2) - f0) / (0.6 * f0)) ** 2)
        x = np.real(np.fft.ifft2(f))
        summe += staerke * (x / x.std()).astype(np.float32)
        gesamt += staerke ** 2
        staerke *= 0.5
    return np.clip(summe / math.sqrt(gesamt) * 0.2 + 0.5, 0, 1)


def mischen(a, b, t):
    return a + (b - a) * np.asarray(t, np.float32)[..., None]


def stufe(a, b, x):
    t = np.clip((x - a) / (b - a), 0, 1)
    return t * t * (3 - 2 * t)


def licht(hoehe, staerke):
    """Schattierung aus einem Hoehenbild, Licht von oben links. 1 = neutral."""
    gx = (np.roll(hoehe, -1, 1) - np.roll(hoehe, 1, 1)) * 0.5
    gy = (np.roll(hoehe, -1, 0) - np.roll(hoehe, 1, 0)) * 0.5
    return 1.0 + staerke * np.clip(gx * 0.6 + gy * 0.8, -1, 1)


def weich(x, sigma):
    from scipy.ndimage import gaussian_filter
    return gaussian_filter(x, sigma, mode="wrap")


def zellen(anzahl, samen, verzerren=0.0, felder=5):
    """Kachelbare Zellen: (Abstand zur Kante in Pixel, Nummer der Zelle)."""
    from scipy.spatial import cKDTree
    rng = np.random.default_rng(samen)
    p = rng.random((anzahl, 2)) * N
    y, x = np.mgrid[0:N, 0:N].astype(np.float32)
    versatz = np.array([(a, b) for a in (-N, 0, N) for b in (-N, 0, N)], np.float32)
    grob = np.stack([x[::8, ::8].ravel(), y[::8, ::8].ravel()], 1)
    for _ in range(3):  # gleichmaessiger verteilen
        nr = cKDTree((p[None] + versatz[:, None]).reshape(-1, 2)).query(grob)[1]
        summe, zahl = np.zeros((anzahl, 2)), np.zeros(anzahl)
        mitte = p[nr % anzahl] + versatz[nr // anzahl]
        np.add.at(summe, nr % anzahl, grob - mitte)
        np.add.at(zahl, nr % anzahl, 1)
        p = (p + summe / np.maximum(zahl, 1)[:, None]) % N
    if verzerren:
        x = x + (rauschen(felder, samen + 50) - 0.5) * 2 * verzerren
        y = y + (rauschen(felder, samen + 51) - 0.5) * 2 * verzerren
    alle = (p[None] + versatz[:, None]).reshape(-1, 2)
    d, nr = cKDTree(alle).query(np.stack([x.ravel(), y.ravel()], 1), k=2)
    a, b = alle[nr[:, 0]], alle[nr[:, 1]]
    kante = (d[:, 1] ** 2 - d[:, 0] ** 2) / (2 * np.maximum(np.linalg.norm(a - b, axis=1), 1e-3))
    return kante.reshape(N, N).astype(np.float32), (nr[:, 0] % anzahl).reshape(N, N)


def streuen(anzahl, abstand, samen):
    """Zufaellige Orte mit Mindestabstand, ueber den Kachelrand hinweg."""
    rng = random.Random(samen)
    orte = []
    for _ in range(6000):
        if len(orte) == anzahl:
            break
        p = (rng.uniform(0, N), rng.uniform(0, N))
        if all(math.hypot(min(abs(p[0] - q[0]), N - abs(p[0] - q[0])), min(abs(p[1] - q[1]), N - abs(p[1] - q[1]))) > abstand for q in orte):
            orte.append(p)
    return orte


def verzieren(bild, teile, defs="", rand=90):
    """Legt SVG-Teile [(x, y, svg)] auf die Erde, am Rand umlaufend."""
    s = ""
    for x, y, t in teile:
        for dx in (-N, 0, N):
            for dy in (-N, 0, N):
                if -rand < x + dx < N + rand and -rand < y + dy < N + rand:
                    s += f'<g transform="translate({x + dx:.1f},{y + dy:.1f})">{t}</g>'
    o = np.asarray(svg_bild(s, N, N, defs), np.float32) / 255.0
    return bild * (1 - o[..., 3:]) + o[..., :3] * o[..., 3:]


def erde_regenbogen():
    y, x = np.mgrid[0:N, 0:N].astype(np.float32) / N
    f = [farbe(c) for c in ("#ffc9dc", "#ffdcc2", "#fff1bd", "#cbf0d6", "#c6e4fd", "#dfd0fc")]
    v = (y + 0.055 * np.sin(2 * np.pi * x) + 0.02 * np.sin(4 * np.pi * x + 1.3) + (rauschen(3, 4) - 0.5) * 0.05) % 1.0
    v6 = v * 6
    i = np.floor(v6).astype(int) % 6
    t = stufe(0.78, 1.0, v6 - np.floor(v6))
    pal = np.stack(f)
    b = mischen(pal[i], pal[(i + 1) % 6], t)
    b *= (licht(stufe(0, 1, 0.5 - 0.5 * np.cos(2 * np.pi * (v6 % 1.0))) * 6, 0.10) * (0.985 + 0.03 * rauschen(9, 6)))[..., None]
    stern = "M0,-1 L0.27,-0.36 L0.95,-0.31 L0.43,0.14 L0.59,0.81 L0,0.45 L-0.59,0.81 L-0.43,0.14 L-0.95,-0.31 L-0.27,-0.36 Z"
    herz = "M0,0.9 C-1.3,0 -0.9,-0.95 -0.35,-0.85 C-0.1,-0.8 0,-0.55 0,-0.42 C0,-0.55 0.1,-0.8 0.35,-0.85 C0.9,-0.95 1.3,0 0,0.9 Z"
    rng = random.Random(3)
    teile = []
    for k, (px, py) in enumerate(streuen(26, 74, 8)):
        g = rng.uniform(7, 14)
        teile.append((px, py, f'<path transform="rotate({rng.uniform(-25, 25):.0f}) scale({g:.1f})" d="{herz if k % 4 == 0 else stern}" fill="#ffffff" opacity="0.75"/>'))
    return verzieren(b, teile)


def erde_dino():
    y, x = np.mgrid[0:N, 0:N].astype(np.float32) / N
    n1, n2 = rauschen(3, 11), rauschen(10, 12)
    v = (y + 0.03 * np.sin(2 * np.pi * x) + (n1 - 0.5) * 0.10) * 9
    i = np.floor(v).astype(int) % 9
    rest = v - np.floor(v)
    ton = np.array([0.0, 0.55, 0.2, 0.75, 0.35, 0.9, 0.1, 0.6, 0.4], np.float32)[i]
    b = mischen(farbe("#627b8b"), farbe("#738d9c"), ton)
    b *= (1.0 - 0.16 * (1 - stufe(0.0, 0.10, rest)) + 0.07 * (1 - stufe(0.0, 0.14, 1 - rest)))[..., None]
    b *= licht(rauschen(14, 13, 2) * 9, 0.16)[..., None] * (0.97 + 0.06 * n2)[..., None]
    hell, schatten = "#b9c6c8", "#47606f"
    spirale = "M" + " L".join(f"{(5 + 2.05 * a) * math.cos(a):.1f},{(5 + 2.05 * a) * math.sin(a):.1f}" for a in [k * 0.22 for k in range(74)])
    rippen = "".join(f'<path d="M{(3 + 1.75 * a) * math.cos(a):.1f},{(3 + 1.75 * a) * math.sin(a):.1f} L{(8 + 2.15 * a) * math.cos(a):.1f},{(8 + 2.15 * a) * math.sin(a):.1f}"/>' for a in [6.3 + k * 0.32 for k in range(31)])
    ammonit = f'<g fill="none" stroke="F" stroke-linecap="round"><path d="{spirale}" stroke-width="5"/><g stroke-width="3">{rippen}</g></g>'
    knochen = '<path d="M-34,-6 C-48,-22 -30,-30 -26,-14 L26,-14 C30,-30 48,-22 34,-6 C48,10 30,18 26,2 L-26,2 C-30,18 -48,10 -34,-6 Z" fill="F"/>'
    zeh = '<path d="M-8,-4 C-11,-18 -9,-32 -4,-38 L0,-50 L4,-38 C9,-32 11,-18 8,-4 Z"/>'
    fuss = f'<g fill="F"><ellipse cx="0" cy="8" rx="14" ry="12"/>{zeh}<g transform="translate(-6,4) rotate(-52) scale(0.92)">{zeh}</g><g transform="translate(6,4) rotate(52) scale(0.92)">{zeh}</g></g>'
    blatt = '<g fill="none" stroke="F" stroke-width="4" stroke-linecap="round"><path d="M0,40 C4,10 2,-20 0,-44"/>' + "".join(
        f'<path d="M1,{k} q{12 + (k + 40) * 0.12:.0f},-4 {16 + (k + 40) * 0.2:.0f},-16 M1,{k} q-{12 + (k + 40) * 0.12:.0f},-4 -{16 + (k + 40) * 0.2:.0f},-16"/>' for k in range(-32, 34, 11)) + "</g>"
    fisch = ('<g fill="none" stroke="F" stroke-width="4" stroke-linecap="round"><path d="M-34,0 L30,0"/>' + "".join(
        f'<path d="M{k},-{h} L{k + 5},0 L{k},{h}"/>' for k, h in ((-24, 7), (-14, 11), (-4, 14), (6, 15), (16, 13))) + '</g><path d="M26,-13 C44,-14 52,-4 54,2 C50,10 42,14 26,13 Z M-34,0 L-52,-15 L-46,0 L-52,15 Z" fill="F"/>')
    arten = [ammonit, knochen, fuss, blatt, ammonit, fisch, knochen, fuss, blatt, fuss]
    rng = random.Random(6)
    teile = []
    for k, (px, py) in enumerate(streuen(11, 118, 24)):
        g, w = rng.uniform(0.72, 1.0), rng.uniform(-60, 60)
        form = arten[k % len(arten)]
        teile.append((px, py, f'<g transform="rotate({w:.0f}) scale({g:.2f})"><g transform="translate(1.5,2.5)" opacity="0.55">{form.replace("F", schatten)}</g><g opacity="0.72">{form.replace("F", hell)}</g></g>'))
    return verzieren(b, teile)


def erde_keks():
    n1, n2 = rauschen(4, 21), rauschen(26, 22, 3)
    b = mischen(farbe("#dba569"), farbe("#e9bd85"), stufe(0.25, 0.75, n1))
    b *= licht(n2 * 7 + rauschen(60, 23, 2) * 2.0, 0.145)[..., None]
    b *= (1.0 - 0.10 * stufe(0.62, 0.78, rauschen(18, 25, 2)))[..., None]
    rng = random.Random(9)
    teile = []
    for k, (px, py) in enumerate(streuen(24, 78, 5)):
        r = rng.uniform(15, 25) if k < 17 else rng.uniform(7, 10)
        ecken = [(r * rng.uniform(0.82, 1.12), a + rng.uniform(-0.25, 0.25)) for a in [i * 2 * math.pi / 6 for i in range(6)]]
        pts = [(q * math.cos(a), q * math.sin(a)) for q, a in ecken]
        weg = ""
        for i in range(6):  # runde Ecken
            p0, p1, p2 = pts[i], pts[(i + 1) % 6], pts[(i + 2) % 6]
            m1, m2 = ((p0[0] + p1[0]) / 2, (p0[1] + p1[1]) / 2), ((p1[0] + p2[0]) / 2, (p1[1] + p2[1]) / 2)
            weg += (f"M{m1[0]:.1f},{m1[1]:.1f} " if i == 0 else "") + f"Q{p1[0]:.1f},{p1[1]:.1f} {m2[0]:.1f},{m2[1]:.1f} "
        teile.append((px, py, f'<path d="{weg}Z" transform="translate(-1,-1.5) scale(1.16)" fill="#b98350" opacity="0.55"/><path d="{weg}Z" transform="translate(1.5,2.5) scale(1.06)" fill="#f3d3a4" opacity="0.7"/>'
                              f'<path d="{weg}Z" fill="url(#schoko)"/><ellipse cx="{-r * 0.28:.1f}" cy="{-r * 0.34:.1f}" rx="{r * 0.3:.1f}" ry="{r * 0.16:.1f}" transform="rotate(-28)" fill="#b98a6c" opacity="0.65"/>'))
    d = '<linearGradient id="schoko" x1="0.1" y1="0" x2="0.8" y2="1"><stop offset="0" stop-color="#84583e"/><stop offset="1" stop-color="#5a3626"/></linearGradient>'
    return verzieren(b, teile, d)


def erde_kristall():
    from PIL import ImageDraw
    from scipy.spatial import Delaunay
    p = np.array(streuen(46, 50, 14))
    alle = np.concatenate([p + (a, b) for a in (-N, 0, N) for b in (-N, 0, N)])
    q = 3
    im = Image.new("RGB", (N * q, N * q))
    linien = Image.new("L", (N * q, N * q), 0)
    z, zl = ImageDraw.Draw(im), ImageDraw.Draw(linien)
    for dreieck in Delaunay(alle).simplices:
        e = alle[dreieck]
        m = e.mean(0)
        if not (-80 < m[0] < N + 80 and -80 < m[1] < N + 80):
            continue
        kern = (m % N).round(1)
        rng = random.Random(f"{kern[0] % N:.0f},{kern[1] % N:.0f}")
        t = rng.random()
        c = farbe("#8468cc") * (1 - t) + farbe("#bda8f2") * t
        if rng.random() < 0.16:
            c = c * 0.45 + farbe("#ecaae0") * 0.55  # einzelne rosa Flaechen
        z.polygon([tuple(v * q) for v in e], fill=tuple(int(v * 255) for v in c))
        zl.line([tuple(v * q) for v in (*e, e[0])], fill=255, width=4)
    b = np.asarray(im.resize((N, N), Image.LANCZOS), np.float32) / 255.0
    li = np.asarray(linien.resize((N, N), Image.LANCZOS), np.float32) / 255.0
    y, x = np.mgrid[0:N, 0:N].astype(np.float32)
    b *= (0.96 + 0.08 * rauschen(3, 15))[..., None]
    b = mischen(b, farbe("#efe6ff"), li * 0.42)
    rng = random.Random(2)
    funkeln = "M0,-1 Q0.08,-0.08 1,0 Q0.08,0.08 0,1 Q-0.08,0.08 -1,0 Q-0.08,-0.08 0,-1 Z"
    teile = [(px, py, f'<path transform="scale({rng.uniform(9, 17):.1f})" d="{funkeln}" fill="#ffffff" opacity="0.8"/>') for px, py in streuen(12, 110, 31)]
    return verzieren(b, teile)


def erde_vulkan():
    kante, nr = zellen(24, 7, 13, 6)
    rng = np.random.default_rng(5)
    ton = rng.random(24)[nr]
    b = mischen(farbe("#4a424d"), farbe("#5b525e"), ton)
    hoch = stufe(0, 16, kante) * 10 + rauschen(22, 8, 2) * 5
    b *= licht(hoch, 0.30)[..., None] * (0.94 + 0.12 * rauschen(9, 9))[..., None]
    glut = stufe(0.46, 0.66, weich(rauschen(3, 10, 2), 6))
    b = mischen(b, farbe("#241d28"), 1 - stufe(1.5, 6, kante))
    b = mischen(b, farbe("#e2622c"), glut * 0.55 * np.exp(-np.maximum(kante - 2, 0) / 6.5))
    b = mischen(b, farbe("#f98a35"), glut * (1 - stufe(2.6, 5.0, kante)))
    b = mischen(b, farbe("#ffc765"), glut * (1 - stufe(0.6, 2.8, kante)))
    return b


def erde_wald():
    n1, n2 = rauschen(4, 41), rauschen(30, 42, 3)
    b = mischen(farbe("#1f4b58"), farbe("#2d6570"), stufe(0.25, 0.75, n1))
    b *= licht(n2 * 9, 0.15)[..., None]
    rng = random.Random(4)
    teile = []
    for px, py in streuen(30, 66, 17):  # Moosbueschel und Blaettchen
        a = rng.uniform(0, 360)
        f = rng.choice(["#3a7a82", "#2a5f6c", "#458a8e"])
        teile.append((px, py, f'<g transform="rotate({a:.0f})" fill="{f}" opacity="0.7"><path d="M0,0 C9,-8 9,-22 0,-30 C-9,-22 -9,-8 0,0 Z"/><path d="M0,0 C9,-8 9,-22 0,-30 C-9,-22 -9,-8 0,0 Z" transform="rotate(66) scale(0.8)"/><path d="M0,0 C9,-8 9,-22 0,-30 C-9,-22 -9,-8 0,0 Z" transform="rotate(-66) scale(0.8)"/></g>'))
    farben = [("#8fe0e6", "#5fb8c6"), ("#f3dd8e", "#d9b860"), ("#c5b4f3", "#9d89d6")]
    for k, (px, py) in enumerate(streuen(9, 140, 23)):  # Leuchtpilze
        kappe, rand = farben[k % 3]
        g = rng.uniform(0.62, 0.95)
        teile.append((px, py, f'<circle r="{46 * g:.0f}" fill="{kappe}" opacity="0.13"/><circle r="{30 * g:.0f}" fill="{kappe}" opacity="0.14"/><g transform="rotate({rng.uniform(-22, 22):.0f}) scale({g:.2f})">'
                              f'<path d="M-6,26 C-3,14 -4,6 -4,-2 L4,-2 C4,6 3,14 6,26 Z" fill="#cfe3e2"/><path d="M-22,0 C-22,-26 22,-26 22,0 C12,5 -12,5 -22,0 Z" fill="{kappe}"/>'
                              f'<path d="M-22,0 C-12,5 12,5 22,0 C14,-3 -14,-3 -22,0 Z" fill="{rand}"/><circle cx="-8" cy="-10" r="3.4" fill="#fff" opacity="0.8"/><circle cx="6" cy="-13" r="3" fill="#fff" opacity="0.8"/></g>'))
    return verzieren(b, teile)


def erde_insel():
    y, x = np.mgrid[0:N, 0:N].astype(np.float32) / N
    welle = np.sin(2 * np.pi * (11 * y + 1.0 * np.sin(2 * np.pi * x) * 0.6 + (rauschen(3, 51) - 0.5) * 3.4))
    b = mischen(farbe("#eed5a0"), farbe("#f6e6bf"), 0.5 + 0.5 * welle * (0.35 + 0.65 * rauschen(4, 52)))
    b *= (1 + 0.035 * (np.random.default_rng(3).random((N, N)) - 0.5) + 0.03 * (rauschen(40, 53, 2) - 0.5))[..., None]
    muschel = ('<path d="M0,20 C-30,14 -30,-18 -14,-22 C-8,-28 8,-28 14,-22 C30,-18 30,14 0,20 Z" fill="#fbf1de" stroke="#d6b283" stroke-width="2.5"/>'
               '<g stroke="#dcbb90" stroke-width="2.5" stroke-linecap="round"><path d="M0,15 L-17,-12 M0,15 L-7,-19 M0,15 L7,-19 M0,15 L17,-12"/></g><rect x="-7" y="15" width="14" height="8" rx="3" fill="#f3dfc0" stroke="#d6b283" stroke-width="2"/>')
    arme = []
    for k in range(10):
        r, a = (27 if k % 2 == 0 else 11.5), -math.pi / 2 + k * math.pi / 5
        arme.append((r * math.cos(a), r * math.sin(a)))
    seestern = (f'<path d="M{" L".join(f"{u:.1f},{v:.1f}" for u, v in arme)} Z" fill="#efb48a" stroke="#efb48a" stroke-width="9" stroke-linejoin="round"/>'
                + "".join(f'<circle cx="{math.cos(-math.pi / 2 + k * 2 * math.pi / 5) * q:.1f}" cy="{math.sin(-math.pi / 2 + k * 2 * math.pi / 5) * q:.1f}" r="2.3" fill="#fbdcbf"/>' for k in range(5) for q in (8, 17)))
    # keine Muenzen oder Schaetze: die saehen aus, als koennte man sie einsammeln
    kiesel = '<ellipse rx="15" ry="11" fill="#e0c79a"/><ellipse cx="-4" cy="-4" rx="6" ry="3" fill="#ffffff" opacity="0.45"/>'
    schnecke = '<path d="M-26,8 C-14,-4 -4,-14 14,-16 C28,-16 30,2 18,10 C6,18 -14,16 -26,8 Z" fill="#f8e7cd" stroke="#d6b283" stroke-width="2.5"/><path d="M-8,-5 C-4,2 -4,8 -8,13 M4,-12 C10,-4 10,6 4,14 M14,-15 C22,-8 22,2 16,10" fill="none" stroke="#dcbb90" stroke-width="2.5"/>'
    arten = [muschel, seestern, kiesel, schnecke, muschel, kiesel, seestern, schnecke, kiesel]
    rng = random.Random(12)
    teile = []
    for k, (px, py) in enumerate(streuen(13, 108, 27)):
        teile.append((px, py, f'<g transform="rotate({rng.uniform(-50, 50):.0f}) scale({rng.uniform(0.62, 0.92):.2f})"><ellipse cx="3" cy="5" rx="27" ry="21" fill="#c99f63" opacity="0.28"/>{arten[k % len(arten)]}</g>'))
    return verzieren(b, teile)


def erde_baustelle():
    y, x = np.mgrid[0:N, 0:N].astype(np.float32) / N
    v = (y + 0.035 * np.sin(2 * np.pi * x + 0.7) + (rauschen(3, 61) - 0.5) * 0.09) * 5
    i = np.floor(v).astype(int) % 5
    rest = v - np.floor(v)
    pal = np.stack([farbe(c) for c in ("#b07a45", "#c08b54", "#a8723f", "#b98450", "#c69560")])
    b = mischen(pal[(i - 1) % 5], pal[i], stufe(0.0, 0.05, rest))
    b *= (1.0 - 0.10 * (1 - stufe(0.0, 0.12, rest)))[..., None]
    b *= licht(rauschen(30, 62, 3) * 8, 0.18)[..., None]
    rng = random.Random(15)
    teile = []
    for k, (px, py) in enumerate(streuen(42, 52, 33)):
        r = rng.uniform(6, 17)
        f = rng.choice(["#d9c4a2", "#c9ab84", "#a58c78", "#e2d3b6", "#93796a"])
        b2 = r * rng.uniform(0.66, 0.9)
        teile.append((px, py, f'<g transform="rotate({rng.uniform(0, 180):.0f})"><ellipse cx="1.5" cy="2.5" rx="{r * 1.08:.1f}" ry="{b2 * 1.08:.1f}" fill="#7d5230" opacity="0.5"/><ellipse rx="{r:.1f}" ry="{b2:.1f}" fill="{f}"/></g>'
                              f'<ellipse cx="{-r * 0.22:.1f}" cy="{-b2 * 0.32:.1f}" rx="{r * 0.4:.1f}" ry="{b2 * 0.26:.1f}" fill="#ffffff" opacity="0.28"/>'))
    return verzieren(b, teile)


ERDEN = {
    "regenbogen": erde_regenbogen, "dino": erde_dino, "keks": erde_keks, "kristall": erde_kristall,
    "vulkan": erde_vulkan, "wald": erde_wald, "insel": erde_insel, "baustelle": erde_baustelle,
}
WELTEN = {
    "regenbogen": bg_regenbogen, "dino": bg_dino, "keks": bg_keks, "kristall": bg_kristall,
    "vulkan": bg_vulkan, "wald": bg_wald, "insel": bg_insel, "baustelle": bg_baustelle,
}


def hintergrund(name):
    defs, inhalt = WELTEN[name]()
    im = svg_bild(inhalt, W, H, defs).convert("RGB")
    # wie die ersten sechs Welten leicht weich; kein Korn, das macht die APK gross
    return im.filter(ImageFilter.GaussianBlur(0.8))


def main():
    nur = ""
    namen = []
    for a in sys.argv[1:]:
        if a.startswith("--nur="):
            nur = a[6:]
        elif a.startswith("--ziel="):
            pass
        else:
            namen.append(a)
    for n in namen or list(WELTEN):
        if nur in ("", "bg"):
            hintergrund(n).save(f"{HIER}/assets/sprites/bg_{n}.jpg", quality=90)
            print("bg", n)
        if nur in ("", "erde"):
            a = np.clip(ERDEN[n]() * 255 + 0.5, 0, 255).astype(np.uint8)
            Image.fromarray(a).save(f"{HIER}/assets/textures/{n}.png")
            print("erde", n)


if __name__ == "__main__":
    main()
