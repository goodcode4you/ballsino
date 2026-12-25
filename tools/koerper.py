"""Macht aus den gemalten Kugeln (tools/quelle/kullis.png) Körper ohne Gesicht
(assets/sprites/kulli_<farbe>_koerper.png, 128 x 128) und für die Riesenkugel
die rote noch einmal grösser (riese_koerper.png, 400 x 400). Augen, Mund und Backen
zeichnet das Spiel selbst (scripts/gesicht.gd), damit die Kugeln schauen,
blinzeln, staunen, Angst haben und mampfen können.

Aufruf:  python3 tools/koerper.py   (braucht numpy, pillow, scipy, scikit-image)
"""
import numpy as np
from PIL import Image
from scipy import ndimage
from skimage.restoration import inpaint_biharmonic

SRC = 'tools/quelle/kullis.png'
OUT = 'assets/sprites'
SIZE = 128
GIANT = 400


def balls():
    im = Image.open(SRC).convert('RGBA')
    a = np.asarray(im)[..., 3] > 24
    lab, n = ndimage.label(a)
    boxes = []
    for sl in ndimage.find_objects(lab):
        h = sl[0].stop - sl[0].start
        w = sl[1].stop - sl[1].start
        if w * h >= 20000:
            boxes.append((sl[0].start, sl[1].start, sl[0].stop, sl[1].stop))
    boxes.sort(key=lambda b: (round(b[0] / 400), b[1]))
    for name, (y0, x0, y1, x1) in zip(['yellow', 'blue', 'red', 'green'], boxes):
        crop = im.crop((x0, y0, x1, y1))
        s = max(crop.size)
        sq = Image.new('RGBA', (s, s), (0, 0, 0, 0))
        sq.paste(crop, ((s - crop.width) // 2, (s - crop.height) // 2))
        yield name, sq


def face_mask(rgb, alpha):
    """Augen, Mund und Backen: grosszuegige Bereiche, dann nach Farbe verfeinert."""
    h, w = alpha.shape
    yy, xx = np.mgrid[0:h, 0:w]
    cx, cy, R = w / 2, h / 2, w / 2
    u = (xx - cx) / R
    v = (yy - cy) / R
    m = np.zeros_like(alpha, bool)
    for sx in (-1, 1):
        m |= (u - sx * 0.39) ** 2 + (v + 0.16) ** 2 < 0.27 ** 2        # Augen
        m |= ((u - sx * 0.59) / 0.19) ** 2 + ((v - 0.18) / 0.14) ** 2 < 1   # Backen
    m |= ((u / 0.27) ** 2 + ((v - 0.2) / 0.13) ** 2) < 1                # Mund
    return ndimage.binary_dilation(m, iterations=3) & (alpha > 0.5)


for name, sq in balls():
    if name not in ('red', 'green'):
        continue  # gelb und blau kommen im Spiel nicht vor
    arr = np.asarray(sq).astype(np.float64) / 255.0
    rgb, alpha = arr[..., :3], arr[..., 3]
    mask = face_mask(rgb, alpha)
    # Klein gerechnet geht es schneller; ersetzt wird nur die Maske
    for size, work, path in [(SIZE, SIZE * 2, f'kulli_{name}_koerper')] + ([(GIANT, 600, 'riese_koerper')] if name == 'red' else []):
        small = Image.fromarray((arr * 255).astype(np.uint8)).resize((work, work), Image.LANCZOS)
        sarr = np.asarray(small).astype(np.float64) / 255.0
        smask = np.asarray(Image.fromarray(mask.astype(np.uint8) * 255).resize((work, work), Image.NEAREST)) > 127
        # Die Flaeche unter dem Gesicht aus dem Rand ergaenzen, dafuer reicht klein
        w2 = SIZE * 2
        lo = np.asarray(small.resize((w2, w2), Image.LANCZOS)).astype(np.float64) / 255.0
        lomask = np.asarray(Image.fromarray(smask.astype(np.uint8) * 255).resize((w2, w2), Image.NEAREST)) > 127
        filled = inpaint_biharmonic(lo[..., :3], lomask, channel_axis=-1)
        if work != w2:
            filled = np.stack([ndimage.zoom(filled[..., c], work / w2, order=3) for c in range(3)], axis=-1)
            soft = ndimage.gaussian_filter(ndimage.binary_dilation(smask, iterations=3).astype(float), 3)[..., None]
        else:
            soft = smask[..., None].astype(float)
        out = sarr.copy()
        out[..., :3] = filled * soft + sarr[..., :3] * (1 - soft)
        img = Image.fromarray((np.clip(out, 0, 1) * 255).astype(np.uint8)).resize((size, size), Image.LANCZOS)
        img.save(f'{OUT}/{path}.png')
        print(path, 'ok')
