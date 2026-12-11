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
base = 0.78 + 0.22 * (tile_noise(6) - 0.5)
grain = rng.random((N, N))
sand = base + 0.22 * (grain - 0.5)
speck = rng.random((N, N))
sand[speck > 0.97] -= 0.2
sand[speck < 0.012] += 0.25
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


# --- Welt-Materialien (farbig, kachelbar) -----------------------------------

def save_rgb(arr, name):
    img = Image.fromarray((np.clip(arr, 0, 1) * 255).astype(np.uint8), 'RGB')
    img.save(f'{OUT}/{name}.png')


def blob_layer(count, rmin, rmax, seed):
    """Kachelbare runde Flecken: liefert Hoehe (0..1) und Fleck-Index."""
    r = np.random.default_rng(seed)
    yy, xx = np.mgrid[0:N, 0:N].astype(float)
    h = np.zeros((N, N))
    for _ in range(count):
        cx, cy = r.random(2) * N
        rad = r.uniform(rmin, rmax)
        sx = r.uniform(0.7, 1.3)
        for ox in (-N, 0, N):
            for oy in (-N, 0, N):
                d = np.hypot((xx - cx - ox) / sx, yy - cy - oy) / rad
                h = np.maximum(h, np.sqrt(np.clip(1 - d * d, 0, 1)))
    return h


# Erde: dunkelbraun, krumelig, mit Kieselsteinchen
n1 = tile_noise(5)
n2 = tile_noise(18)
grain = rng.random((N, N))
earth = np.stack([0.42, 0.27, 0.15], 0)[:, None, None] * (0.75 + 0.35 * n1 + 0.25 * (n2 - 0.5) + 0.12 * (grain - 0.5))
earth = earth.transpose(1, 2, 0)
peb = blob_layer(14, 3.0, 7.0, 7)
gy, gx = np.gradient(peb)
shade = np.clip(0.85 - (gx + gy) * 2.5, 0.5, 1.3)
peb_col = np.array([0.62, 0.55, 0.47])[None, None, :] * shade[..., None]
earth = np.where(peb[..., None] > 0.05, peb_col, earth)
dark = rng.random((N, N)) > 0.985
earth[dark] *= 0.6
save_rgb(earth, 'earth')

# Schnee: weiss mit zart blauen Schatten und Glitzer
n1 = tile_noise(4)
n2 = tile_noise(14)
snow = np.stack([
    0.86 + 0.10 * n1 + 0.04 * n2,
    0.91 + 0.07 * n1 + 0.03 * n2,
    0.98 + 0.02 * n1,
], -1)
snow -= 0.04 * (rng.random((N, N, 1)) - 0.5)
sp = rng.random((N, N))
snow[sp > 0.996] = [1.0, 1.0, 1.0]
snow[sp < 0.004] = [0.75, 0.84, 1.0]
save_rgb(snow, 'snow')

# Zuckerwatte: rosa, flauschig, mit feinen Fasern und ein paar Streuseln
n1 = tile_noise(3)
n2 = tile_noise(10)
fib = np.array(tiled_blur(Image.fromarray((rng.random((N, N)) * 255).astype(np.uint8)), 1.2)).astype(float) / 255
fluff = 0.6 * n1 + 0.3 * n2 + 0.25 * (fib - 0.5)
candy = np.stack([
    0.97 + 0.03 * fluff,
    0.66 + 0.2 * fluff,
    0.84 + 0.12 * fluff,
], -1)
r2 = np.random.default_rng(11)
cols_s = [[1.0, 0.95, 0.5], [0.55, 0.85, 1.0], [0.7, 1.0, 0.7], [1.0, 1.0, 1.0]]
yy, xx = np.mgrid[0:N, 0:N].astype(float)
for i in range(16):
    cx, cy = r2.random(2) * N
    ang = r2.random() * np.pi
    c = cols_s[i % 4]
    for t in np.linspace(-4, 4, 17):
        px = int(cx + np.cos(ang) * t) % N
        py = int(cy + np.sin(ang) * t) % N
        for dx in (-1, 0, 1):
            for dy in (-1, 0, 1):
                if abs(dx) + abs(dy) < 2:
                    candy[(py + dy) % N, (px + dx) % N] = c
save_rgb(candy, 'candy')
print('welten ok')


# --- Welten 4-6 ----------------------------------------------------------------

def crater_layer(count, rmin, rmax, seed):
    r = np.random.default_rng(seed)
    yy, xx = np.mgrid[0:N, 0:N].astype(float)
    h = np.zeros((N, N))
    for _ in range(count):
        cx, cy = r.random(2) * N
        rad = r.uniform(rmin, rmax)
        for ox in (-N, 0, N):
            for oy in (-N, 0, N):
                d = np.hypot(xx - cx - ox, yy - cy - oy) / rad
                bowl = np.where(d < 1, -(1 - d * d), 0) + np.where((d >= 0.85) & (d < 1.25), 0.35 * (1 - np.abs(d - 1.05) / 0.2).clip(0), 0)
                h += bowl
    return h


# Mondgestein: grau-lila mit Kratern
n1 = tile_noise(5)
cr = crater_layer(12, 8, 22, 21)
gy, gx = np.gradient(cr)
light = np.clip(1.0 - (gx + gy) * 1.6, 0.6, 1.35)
base = np.stack([0.66, 0.64, 0.74])[None, None, :] * (0.85 + 0.25 * n1[..., None] + 0.08 * (rng.random((N, N, 1)) - 0.5))
moon = base * light[..., None]
save_rgb(moon, 'moon')

# Meerschwamm: gelb mit runden Poren
n1 = tile_noise(4)
pores = blob_layer(40, 3.0, 9.0, 33)
sponge = np.stack([0.98, 0.84, 0.32])[None, None, :] * (0.9 + 0.15 * n1[..., None])
hole = np.array([0.72, 0.48, 0.1])
sponge = sponge * (1 - 0.6 * pores[..., None]) + hole * 0.6 * pores[..., None] * 0.7
save_rgb(sponge, 'sponge')

# Honigwachs: Waben (Voronoi auf einem leicht gestauchten Sechseck-Gitter, kachelbar)
yy, xx = np.mgrid[0:N, 0:N].astype(float)
w_, rows_ = N / 8, 10
h_ = N / rows_
centers = [((ix + (iy % 2) * 0.5) * w_, iy * h_) for ix in range(8) for iy in range(rows_)]
d1 = np.full((N, N), 1e9)
d2 = np.full((N, N), 1e9)
for cx, cy in centers:
    for ox in (-N, 0, N):
        for oy in (-N, 0, N):
            d = np.hypot(xx - cx - ox, (yy - cy - oy) * 1.1)
            closer = d < d1
            d2 = np.where(closer, d1, np.minimum(d2, d))
            d1 = np.where(closer, d, d1)
edge = np.clip((d2 - d1) / 5.0, 0, 1)  # 0 an der Wabenwand
n1 = tile_noise(4)
inner = np.clip(d1 / (w_ * 0.55), 0, 1)
wax = np.stack([1.0, 0.68, 0.12])[None, None, :] * (0.95 + 0.12 * n1[..., None]) * (1.05 - 0.25 * inner[..., None])
wall = np.array([1.0, 0.88, 0.5])
wax = wax * edge[..., None] + wall * (1 - edge[..., None])
save_rgb(wax, 'wax')
print('welten 4-6 ok')
