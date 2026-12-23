#!/usr/bin/env python3
"""Erzeugt die Hintergrundmusik (eine Schleife pro Welt) und neue Soundeffekte.

Alles wird synthetisch erzeugt, damit keine fremden Rechte im Spiel stecken.
Aufruf: python3 tools/musik.py  (braucht numpy und ffmpeg mit libvorbis)
Ergebnis: assets/music/welt1.ogg ... welt6.ogg und assets/sounds/*.wav
"""
import os
import subprocess
import wave

import numpy as np

SR = 32000
ROOT = os.path.join(os.path.dirname(__file__), "..")


def note_hz(n):
    """MIDI-Nummer in Hertz."""
    return 440.0 * 2 ** ((n - 69) / 12.0)


def env(n, a=0.005, d=0.1, s=0.6, r=0.1, length=None):
    """Einfache ADSR-Huellkurve mit n Samples Haltedauer."""
    a, d, r = int(a * SR), int(d * SR), int(r * SR)
    hold = max(n - a - d, 0)
    e = np.concatenate([
        np.linspace(0, 1, a, endpoint=False),
        np.linspace(1, s, d, endpoint=False),
        np.full(hold, s),
        np.linspace(s, 0, r),
    ])
    return e


def fit(e, n):
    """Huellkurve auf genau n Samples bringen (abschneiden oder mit Stille fuellen)."""
    return e[:n] if len(e) >= n else np.pad(e, (0, n - len(e)))


def osc(kind, hz, n, vib=0.0, vib_hz=5.0):
    t = np.arange(n) / SR
    ph = 2 * np.pi * hz * t
    if vib:
        ph += vib * np.sin(2 * np.pi * vib_hz * t) * hz / vib_hz * 0.01
    if kind == "sine":
        return np.sin(ph)
    if kind == "tri":
        return 2 / np.pi * np.arcsin(np.sin(ph))
    if kind == "square":
        # weich: nur die ersten Obertoene
        return np.sin(ph) + np.sin(3 * ph) / 3 + np.sin(5 * ph) / 6
    if kind == "saw":
        return np.sin(ph) + np.sin(2 * ph) / 2.5 + np.sin(3 * ph) / 4 + np.sin(4 * ph) / 7
    if kind == "bell":
        return np.sin(ph) + 0.5 * np.sin(2.76 * ph) * np.exp(-t * 6) + 0.25 * np.sin(5.4 * ph) * np.exp(-t * 9)
    if kind == "pluck":
        return (np.sin(ph) + 0.4 * np.sin(2 * ph) + 0.2 * np.sin(3 * ph)) * np.exp(-t * 7)
    raise ValueError(kind)


def lowpass(x, alpha):
    y = np.empty_like(x)
    acc = 0.0
    for i in range(len(x)):
        acc += alpha * (x[i] - acc)
        y[i] = acc
    return y


def add(buf, pos, sig):
    """Signal an Position einmischen; Ueberlauf am Ende wandert an den Anfang (nahtlose Schleife)."""
    n = len(buf)
    end = pos + len(sig)
    if end <= n:
        buf[pos:end] += sig
    else:
        k = n - pos
        buf[pos:] += sig[:k]
        rest = sig[k:]
        buf[: len(rest)] += rest


THEMES = [
    # Gartenerde: froehlich, Marimba-artig
    dict(bpm=112, key=60, prog=[0, 5, 9, 7], minor=False, lead="pluck", pad="tri", seed=1, swing=0.0, hat=0.5),
    # Schneeland: Glockenspiel, ruhig
    dict(bpm=96, key=65, prog=[0, 9, 5, 7], minor=False, lead="bell", pad="sine", seed=2, swing=0.0, hat=0.25),
    # Zuckerwatte: huepfend
    dict(bpm=120, key=67, prog=[0, 7, 9, 5], minor=False, lead="square", pad="tri", seed=3, swing=0.12, hat=0.6),
    # Weltall: vertraeumt
    dict(bpm=88, key=57, prog=[0, 8, 3, 10], minor=True, lead="bell", pad="saw", seed=4, swing=0.0, hat=0.2),
    # Unterwasser: blubbernd
    dict(bpm=100, key=62, prog=[0, 10, 5, 3], minor=True, lead="sine", pad="tri", seed=5, swing=0.08, hat=0.3),
    # Bienenstock: summend, mit Swing
    dict(bpm=116, key=58, prog=[0, 5, 7, 5], minor=False, lead="saw", pad="tri", seed=6, swing=0.18, hat=0.55),
]


def chord(root, minor_key, degree_semi):
    """Dreiklang auf einer Stufe der Tonart (in Halbtoenen ueber dem Grundton)."""
    major_scale = [0, 2, 4, 5, 7, 9, 11]
    minor_scale = [0, 2, 3, 5, 7, 8, 10]
    scale = minor_scale if minor_key else major_scale
    # naechste Tonleiterstufe zum Halbtonabstand finden
    idx = min(range(7), key=lambda i: abs(scale[i] - degree_semi % 12))
    notes = [scale[(idx + k) % 7] + 12 * ((idx + k) // 7) for k in (0, 2, 4)]
    return [root + n for n in notes]


def make_theme(th):
    rng = np.random.default_rng(th["seed"])
    beat = 60.0 / th["bpm"]
    bars = 16
    n = int(round(bars * 4 * beat * SR))
    buf = np.zeros(n)
    eighth = beat / 2

    def at(bar, step8):
        t = (bar * 8 + step8) * eighth
        if step8 % 2 == 1:
            t += th["swing"] * eighth
        return int(t * SR) % n

    # Melodie fuer 8 Takte erfinden und zweimal spielen (Wiedererkennung)
    melody = []
    for bar in range(8):
        ch = chord(th["key"] + 12, th["minor"], th["prog"][(bar // 2) % 4])
        pool = ch + [c + 12 for c in ch]
        prev = None
        for step in range(8):
            if rng.random() < (0.55 if step % 2 == 0 else 0.3):
                if prev is not None and rng.random() < 0.6:
                    cand = sorted(pool, key=lambda p: abs(p - prev))[: 3]
                    p = int(rng.choice(cand))
                else:
                    p = int(rng.choice(pool))
                length = int(rng.choice([1, 1, 2, 2, 3]))
                melody.append((bar, step, p, length))
                prev = p
    for rep in range(2):
        for bar, step, p, length in melody:
            if rep == 1 and bar == 7 and step >= 4:
                continue  # Luft am Ende der Schleife
            k = int(length * eighth * SR)
            sig = osc(th["lead"], note_hz(p), k + int(0.25 * SR), vib=0.6 if th["lead"] == "sine" else 0.0)
            sig *= fit(env(k, 0.004, 0.08, 0.5, 0.2), len(sig))
            add(buf, at(bar + rep * 8, step), sig * 0.22)

    # Begleitung: Akkord als sanfte Flaeche, Bass auf 1 und 3
    for bar in range(bars):
        ch = chord(th["key"], th["minor"], th["prog"][(bar // 2) % 4])
        k = int(4 * beat * SR)
        pad = sum(osc(th["pad"], note_hz(p), k) for p in ch) / 3
        pad *= fit(env(k - int(0.3 * SR), 0.25, 0.3, 0.7, 0.3), k)
        add(buf, at(bar, 0), pad * 0.09)
        for step in (0, 4):
            kb = int(1.6 * beat * SR)
            b = osc("tri", note_hz(ch[0] - 12), kb) * fit(env(kb - int(0.1 * SR), 0.005, 0.15, 0.6, 0.1), kb)
            add(buf, at(bar, step), b * 0.28)
        # kleines Arpeggio auf den Achteln
        for step in range(8):
            if rng.random() < 0.35:
                p = ch[step % 3] + 12
                ka = int(0.18 * SR)
                a = osc("pluck", note_hz(p), ka) * np.linspace(1, 0, ka)
                add(buf, at(bar, step), a * 0.07)

    # Schlagzeug, leise
    def kick():
        k = int(0.18 * SR)
        t = np.arange(k) / SR
        return np.sin(2 * np.pi * (50 + 90 * np.exp(-t * 30)) * t) * np.exp(-t * 18)

    def hat():
        k = int(0.04 * SR)
        x = rng.standard_normal(k)
        x = x - lowpass(x, 0.5)
        return x * np.exp(-np.arange(k) / SR * 90)

    def snare():
        k = int(0.14 * SR)
        x = lowpass(rng.standard_normal(k), 0.4)
        return x * np.exp(-np.arange(k) / SR * 30)

    kk, sn = kick(), snare()
    for bar in range(bars):
        for step in range(8):
            if step in (0, 4):
                add(buf, at(bar, step), kk * 0.35)
            if step in (2, 6):
                add(buf, at(bar, step), sn * 0.12)
            if th["hat"] > 0:
                add(buf, at(bar, step), hat() * 0.05 * th["hat"] * (1.0 if step % 2 == 0 else 0.6))

    buf /= max(1e-6, np.max(np.abs(buf)))
    return buf * 0.8


def write_wav(path, x):
    x = np.clip(x, -1, 1)
    data = (x * 32767).astype(np.int16).tobytes()
    with wave.open(path, "wb") as w:
        w.setnchannels(1)
        w.setsampwidth(2)
        w.setframerate(SR)
        w.writeframes(data)


def write_ogg(path, x):
    tmp = path + ".tmp.wav"
    write_wav(tmp, x)
    subprocess.run(["ffmpeg", "-y", "-loglevel", "error", "-i", tmp, "-c:a", "libvorbis", "-q:a", "2", path], check=True)
    os.remove(tmp)


# ------------------------------------------------------------------ Soundeffekte

def sfx_zap():
    k = int(0.35 * SR)
    t = np.arange(k) / SR
    hz = 1400 * np.exp(-t * 7) + 200
    ph = 2 * np.pi * np.cumsum(hz) / SR
    x = np.sign(np.sin(ph)) * 0.5 + np.random.default_rng(1).standard_normal(k) * 0.25
    return lowpass(x, 0.35) * np.exp(-t * 6)


def sfx_boom():
    k = int(0.9 * SR)
    t = np.arange(k) / SR
    noise = lowpass(np.random.default_rng(2).standard_normal(k), 0.08) * 3
    thump = np.sin(2 * np.pi * (40 + 60 * np.exp(-t * 12)) * t)
    return (noise * np.exp(-t * 5) + thump * np.exp(-t * 6)) * 0.8


def sfx_whoosh():
    k = int(0.45 * SR)
    t = np.arange(k) / SR
    x = np.random.default_rng(3).standard_normal(k)
    out = np.zeros(k)
    acc = 0.0
    for i in range(k):
        a = 0.02 + 0.4 * (i / k)
        acc += a * (x[i] - acc)
        out[i] = acc
    sparkle = np.sin(2 * np.pi * (600 + 1600 * t / t[-1]) * t) * 0.3
    return (out * 2 + sparkle) * np.sin(np.pi * t / t[-1])


def sfx_boing():
    k = int(0.5 * SR)
    t = np.arange(k) / SR
    hz = 180 + 260 * t / t[-1] + 40 * np.sin(2 * np.pi * 14 * t) * np.exp(-t * 4)
    ph = 2 * np.pi * np.cumsum(hz) / SR
    return np.sin(ph) * np.exp(-t * 5)


def sfx_bubble():
    k = int(0.16 * SR)
    t = np.arange(k) / SR
    hz = 400 + 1400 * (t / t[-1]) ** 2
    ph = 2 * np.pi * np.cumsum(hz) / SR
    return np.sin(ph) * np.sin(np.pi * t / t[-1])


def sfx_lose():
    out = []
    for i, n in enumerate([62, 61, 60, 59]):
        k = int((0.22 if i < 3 else 0.6) * SR)
        t = np.arange(k) / SR
        x = osc("saw", note_hz(n - 12), k, vib=1.5 if i == 3 else 0.0, vib_hz=6)
        x = lowpass(x, 0.15) * np.minimum(1, t * 40) * np.exp(-t * (3 if i == 3 else 6))
        out.append(x)
    return np.concatenate(out) * 0.9


def main():
    music_dir = os.path.join(ROOT, "assets", "music")
    snd_dir = os.path.join(ROOT, "assets", "sounds")
    os.makedirs(music_dir, exist_ok=True)
    for i, th in enumerate(THEMES):
        x = make_theme(th)
        path = os.path.join(music_dir, "welt%d.ogg" % (i + 1))
        write_ogg(path, x)
        print(path, len(x) / SR, "s")
    for name, fn in [("zap", sfx_zap), ("boom", sfx_boom), ("whoosh", sfx_whoosh),
                     ("boing", sfx_boing), ("bubble", sfx_bubble), ("lose", sfx_lose)]:
        x = fn()
        x = x / max(1e-6, np.max(np.abs(x))) * 0.85
        write_wav(os.path.join(snd_dir, name + ".wav"), x)
        print(name)


if __name__ == "__main__":
    main()
