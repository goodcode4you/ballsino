"""Ruhige Hintergruende pro Welt: weicher Verlauf und ein paar sehr zarte Formen.
Sie sollen klar im Kontrast zum Grabmaterial stehen, damit man sofort sieht,
wo man graben kann."""
import numpy as np
from PIL import Image, ImageDraw, ImageFilter

W, H = 720, 1280
rng = np.random.default_rng(5)


def hexc(h):
    return np.array([int(h[i:i + 2], 16) for i in (1, 3, 5)], float) / 255


def make(name, top, bottom, deco, deco_col, alpha):
    t = np.linspace(0, 1, H)[:, None, None]
    img = hexc(top) * (1 - t) + hexc(bottom) * t
    img = np.repeat(img, W, axis=1)
    base = Image.fromarray((img * 255).astype(np.uint8), 'RGB').convert('RGBA')
    c = tuple(int(v * 255) for v in hexc(deco_col))
    layer = Image.new('RGBA', (W, H), c + (0,))  # Farbe ueberall, nur Alpha wird geblurrt
    d = ImageDraw.Draw(layer)
    if deco == 'clouds':
        for _ in range(7):
            x, y = rng.uniform(-50, W + 50), rng.uniform(80, H - 100)
            for k in range(5):
                r = rng.uniform(40, 80)
                d.ellipse([x + k * 45 - r, y - r * 0.6, x + k * 45 + r, y + r * 0.6], fill=c + (alpha,))
        layer = layer.filter(ImageFilter.GaussianBlur(18))
    elif deco == 'stars':
        for _ in range(140):
            x, y = rng.uniform(0, W), rng.uniform(0, H)
            r = rng.uniform(1.0, 2.6)
            d.ellipse([x - r, y - r, x + r, y + r], fill=c + (int(alpha * rng.uniform(0.4, 1.0)),))
        layer = layer.filter(ImageFilter.GaussianBlur(0.8))
    elif deco == 'bubbles':
        for _ in range(26):
            x, y = rng.uniform(0, W), rng.uniform(0, H)
            r = rng.uniform(14, 60)
            d.ellipse([x - r, y - r, x + r, y + r], outline=c + (alpha,), width=4)
        layer = layer.filter(ImageFilter.GaussianBlur(2.5))
    elif deco == 'hex':
        s = 70
        for row in range(-1, H // s + 2):
            for col in range(-1, W // s + 2):
                cx = col * s * 1.5
                cy = row * s * 1.732 + (col % 2) * s * 0.866
                pts = [(cx + s * np.cos(a), cy + s * np.sin(a)) for a in np.linspace(0, 2 * np.pi, 7)]
                d.line(pts, fill=c + (alpha,), width=4)
        layer = layer.filter(ImageFilter.GaussianBlur(3))
    out = Image.alpha_composite(base, layer).convert('RGB')
    out.save(f'assets/sprites/{name}.jpg', quality=90)


make('bg_erde', '#a9dcff', '#e6f6ff', 'clouds', '#ffffff', 90)
make('bg_schnee', '#203a78', '#3b5fa8', 'stars', '#ffffff', 200)
make('bg_watte', '#6fd3c8', '#bff2e9', 'bubbles', '#ffffff', 70)
make('bg_weltall', '#0b0b26', '#241a4a', 'stars', '#ffffff', 230)
make('bg_bienen', '#fff3c4', '#ffe08a', 'hex', '#f0b030', 60)
make('bg_meer', '#1f8fc0', '#0a3f78', 'bubbles', '#bfefff', 80)
make('bg_vulkan', '#2a1010', '#4a1a12', 'stars', '#ff9a40', 150)
print('ok')
