"""Erzeugt einfache, freundliche Spielgeraeusche (assets/sounds/*.wav)."""
import os
import wave
import numpy as np

OUT = 'assets/sounds'
os.makedirs(OUT, exist_ok=True)
SR = 44100
rng = np.random.default_rng(3)


def save(name, x):
    x = x / max(1e-9, np.max(np.abs(x))) * 0.8
    data = (x * 32767).astype(np.int16)
    with wave.open(f'{OUT}/{name}.wav', 'wb') as w:
        w.setnchannels(1)
        w.setsampwidth(2)
        w.setframerate(SR)
        w.writeframes(data.tobytes())


def t(sec):
    return np.arange(int(SR * sec)) / SR


def env(n, attack=0.005, release=None):
    e = np.ones(n)
    a = max(1, int(SR * attack))
    e[:a] = np.linspace(0, 1, a)
    r = n - a if release is None else int(SR * release)
    e[-r:] *= np.linspace(1, 0, r) ** 2
    return e


def lowpass(x, alpha):
    y = np.zeros_like(x)
    acc = 0.0
    for i, v in enumerate(x):
        acc += alpha * (v - acc)
        y[i] = acc
    return y


# Wischen: weiches, kurzes Rascheln (gefiltertes Rauschen)
n = int(SR * 0.12)
noise = rng.standard_normal(n)
dig = lowpass(noise, 0.25) - lowpass(noise, 0.03)
save('dig', dig * env(n, 0.01))

# Plopp: Kugel landet (Sinus mit fallender Tonhoehe)
tt = t(0.12)
f = 260 * np.exp(-tt * 18) + 90
plop = np.sin(2 * np.pi * np.cumsum(f) / SR)
save('plop', plop * env(len(tt), 0.002))

# Mampfen: zwei weiche Happs
parts = []
for f0 in (180, 150):
    tt = t(0.11)
    f = f0 * np.exp(-tt * 10) + 60
    s = np.sin(2 * np.pi * np.cumsum(f) / SR) + 0.3 * lowpass(rng.standard_normal(len(tt)), 0.1)
    parts.append(s * env(len(tt), 0.003))
    parts.append(np.zeros(int(SR * 0.05)))
save('chomp', np.concatenate(parts))

# Jubel: aufsteigendes Glockenspiel (C-E-G-C)
out = np.zeros(int(SR * 1.1))
for i, f0 in enumerate([523.25, 659.25, 783.99, 1046.5]):
    start = int(SR * 0.11 * i)
    tt = t(0.7)
    s = (np.sin(2 * np.pi * f0 * tt) + 0.35 * np.sin(2 * np.pi * f0 * 2 * tt) + 0.12 * np.sin(2 * np.pi * f0 * 3 * tt))
    s *= np.exp(-tt * 5)
    out[start:start + len(tt)] += s
save('yay', out)

# Knopf: kurzes helles Bloop
tt = t(0.08)
f = 600 + 500 * tt / 0.08
save('tap', np.sin(2 * np.pi * np.cumsum(f) / SR) * env(len(tt), 0.002))
print('ok')
