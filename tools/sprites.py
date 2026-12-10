"""Schneidet die gemalten Quellbilder (tools/quelle) in Spiel-Grafiken (assets/sprites)."""
import os
import numpy as np
from PIL import Image
from scipy import ndimage

SRC = 'tools/quelle'
OUT = 'assets/sprites'
os.makedirs(OUT, exist_ok=True)


def parts(path, min_area=20000):
    im = Image.open(path).convert('RGBA')
    a = np.asarray(im)[..., 3] > 24
    lab, n = ndimage.label(a)
    boxes = []
    for sl in ndimage.find_objects(lab):
        h = sl[0].stop - sl[0].start
        w = sl[1].stop - sl[1].start
        if w * h >= min_area:
            boxes.append((sl[0].start, sl[1].start, sl[0].stop, sl[1].stop))
    return im, boxes


# Kullis: 2x2, Reihenfolge oben links, oben rechts, unten links, unten rechts
im, boxes = parts(f'{SRC}/kullis.png')
boxes.sort(key=lambda b: (round(b[0] / 400), b[1]))
for name, (y0, x0, y1, x1) in zip(['yellow', 'blue', 'red', 'green'], boxes):
    crop = im.crop((x0, y0, x1, y1))
    s = max(crop.size)
    sq = Image.new('RGBA', (s, s), (0, 0, 0, 0))
    sq.paste(crop, ((s - crop.width) // 2, (s - crop.height) // 2))
    sq.resize((128, 128), Image.LANCZOS).save(f'{OUT}/kulli_{name}.png')
    print('kulli', name, crop.size)

# Mampf: drei Zustaende nebeneinander, gleiche Leinwand, unten mittig ausgerichtet
im, boxes = parts(f'{SRC}/mampf.png')
boxes.sort(key=lambda b: b[1])
W = max(b[3] - b[1] for b in boxes)
H = max(b[2] - b[0] for b in boxes)
for name, (y0, x0, y1, x1) in zip(['closed', 'open', 'happy'], boxes):
    crop = im.crop((x0, y0, x1, y1))
    can = Image.new('RGBA', (W, H), (0, 0, 0, 0))
    can.paste(crop, ((W - crop.width) // 2, H - crop.height))
    out_h = 320
    can.resize((round(W * out_h / H), out_h), Image.LANCZOS).save(f'{OUT}/mampf_{name}.png')
    print('mampf', name, crop.size)

# Hintergrund: senkrechter Ausschnitt 9:16 aus der Mitte, 720 x 1280
bg = Image.open(f'{SRC}/garten.png').convert('RGB')
w = round(bg.height * 9 / 16)
x0 = (bg.width - w) // 2
bg.crop((x0, 0, x0 + w, bg.height)).resize((720, 1280), Image.LANCZOS).save(f'{OUT}/garten.jpg', quality=88)
print('garten ok')
