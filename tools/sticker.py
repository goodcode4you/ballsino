"""Baut die Sticker fuers Sticker-Album (assets/stickers/*.png).

Die Bilder sind die 3D-Emoji aus Microsofts "Fluent Emoji" (MIT-Lizenz,
siehe assets/LIZENZEN.txt), bezogen ueber das npm-Paket
@lobehub/fluent-emoji-3d 1.1.0 (ebenfalls MIT). Jedes Bild bekommt einen
weissen Rand wie ein ausgestanzter Sticker.

Paket holen und auspacken (in einen leeren Ordner):
    curl -sSL -o pkg.tgz https://registry.npmjs.org/@lobehub/fluent-emoji-3d/-/fluent-emoji-3d-1.1.0.tgz
    tar -xzf pkg.tgz
Aufruf:  python3 tools/sticker.py <ordner>/package/assets
Die Reihenfolge und Seiten stehen in scripts/sticker.gd; die Namen hier
muessen dazu passen.
"""
import os
import sys

import numpy as np
from PIL import Image, ImageFilter
from scipy import ndimage

STICKERS = {
    # Bauernhof
    'kuh': '1f42e', 'schwein': '1f437', 'huhn': '1f414', 'pferd': '1f434', 'schaf': '1f411',
    'hund': '1f436', 'katze': '1f431', 'hase': '1f430', 'ente': '1f986',
    # Obst
    'apfel': '1f34e', 'banane': '1f34c', 'erdbeere': '1f353', 'kirschen': '1f352', 'trauben': '1f347',
    'melone': '1f349', 'birne': '1f350', 'mandarine': '1f34a', 'ananas': '1f34d',
    # Meer
    'fisch': '1f420', 'krake': '1f419', 'krebs': '1f980', 'wal': '1f433', 'delfin': '1f42c',
    'schildkroete': '1f422', 'muschel': '1f41a', 'kugelfisch': '1f421', 'robbe': '1f9ad',
    # Zoo
    'loewe': '1f981', 'elefant': '1f418', 'giraffe': '1f992', 'affe': '1f412', 'zebra': '1f993',
    'tiger': '1f42f', 'baer': '1f43b', 'panda': '1f43c', 'pinguin': '1f427',
    # Garten
    'marienkaefer': '1f41e', 'biene': '1f41d', 'schmetterling': '1f98b', 'schnecke': '1f40c',
    'sonnenblume': '1f33b', 'tulpe': '1f337', 'pilz': '1f344', 'igel': '1f994', 'frosch': '1f438',
    # Fahrzeuge
    'auto': '1f697', 'lok': '1f682', 'flugzeug': '2708', 'rakete': '1f680', 'traktor': '1f69c',
    'feuerwehr': '1f692', 'segelboot': '26f5', 'helikopter': '1f681', 'bus': '1f68c',
    # Suesses
    'glace': '1f366', 'donut': '1f369', 'lolli': '1f36d', 'cupcake': '1f9c1', 'guetzli': '1f36a',
    'torte': '1f382', 'schokolade': '1f36b', 'bonbon': '1f36c', 'pfannkuchen': '1f95e',
    # Fest und Himmel
    'sonne': '2600', 'mond': '1f319', 'stern': '2b50', 'regenbogen': '1f308', 'ballon': '1f388',
    'geschenk': '1f381', 'christbaum': '1f384', 'schneemann': '26c4', 'konfetti': '1f389',
}

SIZE = 200   # Bildgroesse
INNER = 164  # groesste Seite des Emoji darin
BORDER = 10  # weisser Rand


def disc(r):
    y, x = np.ogrid[-r:r + 1, -r:r + 1]
    return x * x + y * y <= r * r


def make(src, dst):
    im = Image.open(src).convert('RGBA')
    im = im.crop(im.getchannel('A').point(lambda a: 255 if a > 8 else 0).getbbox())
    s = INNER / max(im.size)
    im = im.resize((max(1, round(im.width * s)), max(1, round(im.height * s))), Image.LANCZOS)
    emoji = Image.new('RGBA', (SIZE, SIZE), (0, 0, 0, 0))
    emoji.alpha_composite(im, ((SIZE - im.width) // 2, (SIZE - im.height) // 2))
    a = np.array(emoji.getchannel('A')) > 60
    a = ndimage.binary_fill_holes(a)
    white = ndimage.binary_dilation(a, structure=disc(BORDER))
    edge = ndimage.binary_dilation(white, structure=disc(2))
    def soft(mask):
        return Image.fromarray((mask * 255).astype(np.uint8)).filter(ImageFilter.GaussianBlur(0.9))
    out = Image.new('RGBA', (SIZE, SIZE), (0, 0, 0, 0))
    out.paste(Image.new('RGBA', (SIZE, SIZE), (205, 200, 215, 255)), (0, 0), soft(edge))
    out.paste(Image.new('RGBA', (SIZE, SIZE), (255, 255, 255, 255)), (0, 0), soft(white))
    out.alpha_composite(emoji)
    out.save(dst)


def main():
    src_dir = sys.argv[1]
    dst_dir = os.path.join(os.path.dirname(__file__), '..', 'assets', 'stickers')
    os.makedirs(dst_dir, exist_ok=True)
    for name, cp in STICKERS.items():
        for f in (cp + '.webp', cp + '-fe0f.webp'):
            p = os.path.join(src_dir, f)
            if os.path.exists(p):
                make(p, os.path.join(dst_dir, name + '.png'))
                break
        else:
            raise SystemExit('fehlt: %s (%s)' % (name, cp))
    print(len(STICKERS), 'Sticker geschrieben')


if __name__ == '__main__':
    main()
