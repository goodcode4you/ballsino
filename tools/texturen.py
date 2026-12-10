"""Erzeugt kachelbare Texturen fuer Knete (Sand) und Stein: assets/textures/*.png"""
import os
import numpy as np
from PIL import Image, ImageFilter

OUT = 'assets/textures'
os.makedirs(OUT, exist_ok=True)
rng = np.random.default_rng(42)
N = 256


def tiled_blur(img, r):
    """Weichzeichnen ohne Naht: 3x3 kacheln, blurren, Mitte ausschneiden."""
    w, h = img.size
    big = Image.new(img.mode, (w * 3, h * 3))
    for i in range(3):
        for j in range(3):
            big.paste(img, (i * w, j * h))
    return big.filter(ImageFilter.GaussianBlur(r)).crop((w, h, 2 * w, 2 * h))


def tile_noise(scale, octaves=4):
    """Periodisches Rauschen (kachelbar) aus Fourier-gefiltertem Weissrauschen."""
    out = np.zeros((N, N))
    amp = 1.0
    for o in range(octaves):
        f = np.fft.fft2(rng.standard_normal((N, N)))
        ky = np.fft.fftfreq(N)[:, None]
        kx = np.fft.fftfreq(N)[None, :]
        k = np.sqrt(kx * kx + ky * ky)
        band = np.exp(-((k * N / (scale * 2 ** o)) - 1) ** 2 * 2)
        out += amp * np.real(np.fft.ifft2(f * band))
        amp *= 0.5
    out -= out.min()
    return out / out.max()


# --- Sand: helle Basis, Koernung, ein paar Glitzerpunkte (Graustufen, im Spiel eingefaerbt)
base = 0.82 + 0.10 * (tile_noise(6) - 0.5)
grain = rng.random((N, N))
sand = base + 0.10 * (grain - 0.5)
speck = rng.random((N, N))
sand[speck > 0.985] -= 0.12
sand[speck < 0.006] += 0.18
sand = np.clip(sand, 0, 1)
img = Image.fromarray((sand * 255).astype(np.uint8), 'L').convert('RGB')
img.save(f'{OUT}/sand.png')

# --- Stein: abgerundete Kiesel (Voronoi, kachelbar) mit Licht oben links
pts = rng.random((26, 2)) * N
yy, xx = np.mgrid[0:N, 0:N].astype(float)
d1 = np.full((N, N), 1e9)
d2 = np.full((N, N), 1e9)
idx = np.zeros((N, N), int)
for i, (px, py) in enumerate(pts):
    for ox in (-N, 0, N):
        for oy in (-N, 0, N):
            d = np.hypot(xx - px - ox, yy - py - oy)
            closer = d < d1
            d2 = np.where(closer, d1, np.minimum(d2, d))
            idx = np.where(closer, i, idx)
            d1 = np.where(closer, d, d1)
edge = np.clip((d2 - d1) / 22.0, 0, 1)  # 0 an Fugen, 1 in der Mitte
height = np.sqrt(1 - (1 - edge) ** 2)
height = np.array(tiled_blur(Image.fromarray((height * 255).astype(np.uint8)), 2.5)) / 255.0
gy, gx = np.gradient(height)
light = np.clip(0.9 - (gx + gy) * 9.0, 0.55, 1.25)
tone = 0.85 + 0.15 * (rng.random(len(pts))[idx] - 0.5)
stone = np.stack([
    0.70 * tone * light,
    0.67 * tone * light,
    0.80 * tone * light,
], -1)
stone = stone * (0.45 + 0.55 * height[..., None])
stone += 0.04 * (rng.random((N, N, 1)) - 0.5)
img = Image.fromarray((np.clip(stone, 0, 1) * 255).astype(np.uint8), 'RGB')
img = tiled_blur(img, 0.6)
img.save(f'{OUT}/stone.png')
print('ok')
