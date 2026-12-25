"""Erzeugt die Soundeffekte (assets/sounds/*.wav) selbst.

Teils werden kurze Tonfolgen mit echten Instrumentenklängen gespielt
(Klangsatz FluidR3_GM, MIT-Lizenz, siehe assets/LIZENZEN.txt), teils
werden die Geräusche hier aus Rauschen und Schwingungen berechnet.

Aufruf:  python3 tools/klang.py
Braucht: pip install mido numpy; apt install fluidsynth fluid-soundfont-gm.
"""
import os
import subprocess
import tempfile
import wave

import mido
import numpy as np

SF2 = '/usr/share/sounds/sf2/FluidR3_GM.sf2'
OUT = 'assets/sounds'
SR = 44100
rng = np.random.default_rng(7)


# ------------------------------------------------------------ Werkzeuge

def t(sec):
    return np.arange(int(SR * sec)) / SR


def sweep(f0, f1, sec, curve=1.0):
    """Sinus mit gleitender Tonhöhe (f0 -> f1)."""
    x = t(sec)
    k = (x / sec) ** curve
    f = f0 + (f1 - f0) * k
    return np.sin(2 * np.pi * np.cumsum(f) / SR)


def env_exp(sec, decay, attack=0.004):
    x = t(sec)
    e = np.exp(-x / decay)
    a = int(attack * SR)
    if a > 0:
        e[:a] *= np.linspace(0, 1, a)
    return e


def bandpass(x, lo, hi):
    X = np.fft.rfft(x)
    f = np.fft.rfftfreq(len(x), 1 / SR)
    w = np.exp(-0.5 * ((np.log(f + 1) - np.log((lo * hi) ** 0.5)) / (np.log(hi / lo) / 2)) ** 2)
    return np.fft.irfft(X * w, len(x))


def lowpass(x, cutoff):
    X = np.fft.rfft(x)
    f = np.fft.rfftfreq(len(x), 1 / SR)
    return np.fft.irfft(X / (1 + (f / cutoff) ** 4), len(x))


def room(x, size=0.25, amount=0.18):
    """Kleiner, weicher Raumhall."""
    n = int(size * SR)
    ir = rng.standard_normal(n) * np.exp(-np.arange(n) / (n / 5))
    ir = lowpass(ir, 5000)
    ir /= np.sqrt(np.sum(ir ** 2))
    wet = np.convolve(x, ir)
    dry = np.concatenate([x, np.zeros(len(wet) - len(x))])
    return dry * (1 - amount) + wet * amount


def pad(x, sec):
    return np.concatenate([x, np.zeros(int(sec * SR))])


def mix(*parts):
    n = max(len(p) + int(off * SR) for p, off in parts)
    out = np.zeros(n)
    for p, off in parts:
        o = int(off * SR)
        out[o:o + len(p)] += p[:n - o]
    return out


def instrument(notes, tempo=120, tail=1.0):
    """notes: [(start_s, dauer_s, programm, ton, lautstärke, kanal)]; 9 = Schlagzeug."""
    mid = mido.MidiFile(ticks_per_beat=480)
    tr = mido.MidiTrack()
    mid.tracks.append(tr)
    tr.append(mido.MetaMessage('set_tempo', tempo=mido.bpm2tempo(tempo)))
    progs = {}
    ev = []
    for (st, du, prog, pitch, vel, ch) in notes:
        if ch != 9 and progs.get(ch) != prog:
            progs[ch] = prog
            tr.append(mido.Message('program_change', channel=ch, program=prog))
        tick = lambda s: int(s * tempo / 60 * 480)
        ev.append((tick(st), 1, ch, pitch, vel))
        ev.append((tick(st + du), 0, ch, pitch, 0))
    for ch in set(n[5] for n in notes):
        tr.append(mido.Message('control_change', channel=ch, control=91, value=30))
    ev.sort(key=lambda e: (e[0], e[1]))
    now = 0
    for (tk, k, ch, p, v) in ev:
        msg = 'note_on' if k else 'note_off'
        tr.append(mido.Message(msg, channel=ch, note=p, velocity=v, time=tk - now))
        now = tk
    tr.append(mido.MetaMessage('end_of_track', time=int(tail * tempo / 60 * 480)))
    with tempfile.TemporaryDirectory() as tmp:
        mp, wp = os.path.join(tmp, 'a.mid'), os.path.join(tmp, 'a.wav')
        mid.save(mp)
        subprocess.run(['fluidsynth', '-ni', '-q', '-g', '0.8', '-r', str(SR), '-F', wp, SF2, mp],
                       check=True, stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)
        raw = subprocess.run(['ffmpeg', '-v', 'error', '-i', wp, '-ac', '1', '-f', 'f32le', '-'],
                             capture_output=True, check=True).stdout
    return np.frombuffer(raw, np.float32).astype(np.float64)


def finish(x, max_sec=None, fade=0.05):
    """Stille vorn und hinten weg, Ende ausblenden."""
    a = np.abs(x)
    thr = a.max() * 0.004
    idx = np.nonzero(a > thr)[0]
    x = x[max(0, idx[0] - 40): idx[-1] + 1]
    if max_sec and len(x) > max_sec * SR:
        x = x[:int(max_sec * SR)]
    f = min(int(fade * SR), len(x) // 3)
    x[-f:] *= np.linspace(1, 0, f) ** 2
    x[:20] *= np.linspace(0, 1, 20)
    return x


def save(name, x, peak=0.84):
    x = x / max(1e-9, np.max(np.abs(x))) * peak
    with wave.open(f'{OUT}/{name}.wav', 'wb') as w:
        w.setnchannels(1)
        w.setsampwidth(2)
        w.setframerate(SR)
        w.writeframes((x * 32767).astype(np.int16).tobytes())
    print(f'{name}: {len(x) / SR:.2f} s')


# ------------------------------------------------------------ Geräusche

def yay():
    # Xylophon-Lauf nach oben, dann Glockenspiel-Akkord mit Triangel
    run = [72, 76, 79, 84]
    notes = [(i * 0.085, 0.2, 13, p, 100, 0) for i, p in enumerate(run)]
    notes += [(0.36, 0.9, 9, p, 92, 1) for p in (84, 88, 91)]
    notes += [(0.36, 0.9, 13, p, 90, 0) for p in (84, 88)]
    notes += [(0.36, 0.5, 0, 81, 70, 9)]
    x = instrument(notes)
    x = np.tanh(2.2 * x / np.max(np.abs(x)))   # etwas verdichten, damit er hörbar bleibt
    return finish(x, 1.6, 0.35)


def lose():
    # Freundliches «wah wah wah waaa» mit gedämpfter Trompete
    seq = [(0.0, 0.22, 67), (0.26, 0.22, 66), (0.52, 0.22, 65), (0.78, 0.6, 64)]
    notes = [(s, d, 59, p, 82, 0) for s, d, p in seq]
    notes += [(0.78, 0.6, 32, 40, 70, 1)]
    return finish(instrument(notes), 1.5, 0.3)


def tap():
    # weicher Holzklick
    notes = [(0, 0.08, 12, 84, 96, 0), (0, 0.05, 0, 76, 50, 9)]
    return finish(instrument(notes), 0.22, 0.08)


def plop():
    body = sweep(520, 190, 0.11, 0.6) * env_exp(0.11, 0.035)
    click = bandpass(rng.standard_normal(int(0.012 * SR)), 1500, 4000) * 0.25
    return finish(room(mix((body, 0), (click, 0)), 0.15, 0.12), 0.2)


def chomp():
    def nom(f0, f1):
        b = sweep(f0, f1, 0.085, 0.7) * env_exp(0.085, 0.03)
        b += 0.35 * sweep(f0 * 2, f1 * 2, 0.085, 0.7) * env_exp(0.085, 0.02)
        c = bandpass(rng.standard_normal(int(0.02 * SR)), 1200, 3500) * env_exp(0.02, 0.006) * 0.5
        return mix((c, 0), (b, 0.004))
    blip = instrument([(0, 0.06, 108, 79, 70, 0)])[:int(0.12 * SR)] * 0.5
    x = mix((nom(260, 150), 0), (nom(230, 130), 0.12), (blip, 0.0))
    return finish(room(x, 0.15, 0.1), 0.3)


def dig():
    # Sand: viele kleine, dumpfe Körnchen
    n = int(0.17 * SR)
    x = np.zeros(n)
    for _ in range(26):
        g = int(rng.integers(80, 300))
        o = int(rng.integers(0, n - g))
        grain = rng.standard_normal(g) * np.hanning(g)
        x[o:o + g] += grain * np.exp(-o / (0.08 * SR))
    x = bandpass(x, 600, 3500)
    x += lowpass(rng.standard_normal(n), 300) * env_exp(0.17, 0.05) * 0.6
    return finish(x, 0.2, 0.06)


def zap():
    x = t(0.38)
    f = 1400 * np.exp(-x * 5) + 260
    f = f * (1 + 0.04 * np.sin(2 * np.pi * 28 * x))
    ph = 2 * np.pi * np.cumsum(f) / SR
    s = np.sin(ph) + 0.3 * np.sin(2 * ph) + 0.12 * np.sin(3 * ph)
    s *= env_exp(0.38, 0.13)
    return finish(room(s, 0.2, 0.15), 0.45, 0.1)


def boom():
    thump = sweep(95, 38, 0.9, 0.5) * env_exp(0.9, 0.22)
    noise = lowpass(rng.standard_normal(int(0.9 * SR)), 700) * env_exp(0.9, 0.14) * 0.9
    crack = bandpass(rng.standard_normal(int(0.05 * SR)), 800, 4000) * env_exp(0.05, 0.015) * 0.6
    timp = instrument([(0, 0.6, 47, 41, 120, 0)])[:int(0.9 * SR)] * 0.8
    x = mix((thump, 0), (noise, 0), (crack, 0), (timp, 0))
    return finish(room(x, 0.35, 0.2), 1.0, 0.3)


def whoosh():
    n = int(0.6 * SR)
    x = rng.standard_normal(n)
    out = np.zeros(n)
    hop = 1024
    for i in range(0, n - 2048, hop):
        k = i / n
        centre = 400 + 2600 * np.sin(np.pi * k) ** 1.5
        seg = bandpass(x[i:i + 2048], centre * 0.7, centre * 1.4) * np.hanning(2048)
        out[i:i + 2048] += seg
    out *= np.sin(np.pi * np.linspace(0, 1, n)) ** 1.2
    sparkle = instrument([(i * 0.04, 0.2, 8, p, 60, 0)
                          for i, p in enumerate([79, 83, 86, 91, 95])])[:int(0.7 * SR)] * 0.35
    return finish(room(mix((out, 0), (sparkle, 0.12)), 0.3, 0.2), 0.75, 0.2)


def boing():
    x = t(0.5)
    f = 170 * (1 + 0.55 * x) * (1 + 0.28 * np.sin(2 * np.pi * 11 * x) * np.exp(-x * 5))
    ph = 2 * np.pi * np.cumsum(f) / SR
    s = (np.sin(ph) + 0.45 * np.sin(2 * ph) * np.exp(-x * 6) + 0.2 * np.sin(3 * ph) * np.exp(-x * 9))
    s *= env_exp(0.5, 0.16)
    return finish(room(s, 0.2, 0.12), 0.55, 0.12)


def bubble():
    b = sweep(320, 1300, 0.07, 1.6) * env_exp(0.07, 0.03)
    ping = np.sin(2 * np.pi * 2400 * t(0.05)) * env_exp(0.05, 0.012) * 0.25
    return finish(room(mix((b, 0), (ping, 0.05)), 0.15, 0.15), 0.16, 0.04)


def puff():
    # weiches «pff», wenn die Kugel in eine Wolke fliegt
    n = int(0.4 * SR)
    x = bandpass(rng.standard_normal(n), 250, 1400)
    e = env_exp(0.4, 0.1, attack=0.035)
    whump = sweep(170, 95, 0.4, 0.5) * env_exp(0.4, 0.07, attack=0.01) * 0.6
    shimmer = instrument([(0.03, 0.25, 8, 91, 45, 0)])[:int(0.4 * SR)] * 0.12
    return finish(room(mix((x * e, 0), (whump, 0), (shimmer, 0)), 0.25, 0.2), 0.42, 0.15)


def kanone():
    # freundliches Zirkus-«Pomf»: tiefer Stoss, kurzes Rauschen, ein Korken-Plopp
    thump = sweep(150, 52, 0.55, 0.45) * env_exp(0.55, 0.11, attack=0.003)
    noise = lowpass(rng.standard_normal(int(0.5 * SR)), 900) * env_exp(0.5, 0.07) * 0.7
    pop = bandpass(rng.standard_normal(int(0.03 * SR)), 900, 3500) * env_exp(0.03, 0.006) * 0.8
    fun = instrument([(0.06, 0.18, 9, 84, 70, 0), (0.12, 0.25, 9, 91, 60, 0)])[:int(0.6 * SR)] * 0.18
    x = mix((thump, 0), (noise, 0), (pop, 0), (fun, 0))
    return finish(room(x, 0.3, 0.18), 0.7, 0.2)


def ding():
    # Aufzug ist oben: «Ding-dong» mit dem Vibraphon
    x = instrument([(0, 0.5, 11, 88, 95, 0), (0.22, 0.8, 11, 84, 85, 0)], tail=1.2)
    return finish(x, 1.3, 0.4)


def klonk():
    # Holzbrett der Wippe schlaegt an: Holzblock
    x = instrument([(0, 0.2, 0, 77, 110, 9)], tail=0.5)
    return finish(room(x, 0.15, 0.12), 0.35, 0.1)


def riese():
    # Der Riese verliert Luft: ein Ballon, dem mit «piuuuu» die Luft ausgeht
    sec = 0.62
    x = t(sec)
    f = 760 * (0.42 ** (x / sec)) * (1 + 0.035 * np.sin(2 * np.pi * 17 * x))
    ph = 2 * np.pi * np.cumsum(f) / SR
    tone = np.sin(ph) + 0.32 * np.sin(2 * ph) + 0.14 * np.sin(3 * ph)
    tone *= np.minimum(1, x / 0.03) * np.minimum(1, (sec - x) / 0.16)
    air = bandpass(rng.standard_normal(len(x)), 1500, 5200) * np.minimum(1, x / 0.02) * (1 - x / sec) * 0.9
    return finish(room(mix((tone * 0.8, 0), (air, 0)), 0.2, 0.15), 0.75, 0.12)


def fanfare():
    # Riese besiegt: Trompeten «ta-ta-ta-taaa», Pauke, Becken und Glockenspiel
    seq = [(0.0, 0.11, (67, 72, 76)), (0.15, 0.11, (67, 72, 76)), (0.30, 0.11, (67, 72, 76)),
           (0.45, 0.34, (72, 76, 79)), (0.83, 0.13, (71, 74, 79)), (1.0, 1.15, (72, 76, 84))]
    notes = [(s, d, 56, p, 92, 0) for s, d, ps in seq for p in ps]
    notes += [(s, d, 57, p, 86, 1) for s, d, p in [(0.45, 0.34, 48), (0.83, 0.13, 55), (1.0, 1.1, 48)]]
    notes += [(1.0, 0.8, 47, 36, 110, 2), (1.0, 1.2, 0, 49, 74, 9), (0.45, 0.4, 47, 43, 90, 2)]
    notes += [(1.12 + 0.09 * i, 0.6, 9, p, 88, 3) for i, p in enumerate((84, 88, 91, 96))]
    x = instrument(notes, tail=1.6)
    x = np.tanh(1.8 * x / np.max(np.abs(x)))
    return finish(x, 2.5, 0.6)


if __name__ == '__main__':
    os.makedirs(OUT, exist_ok=True)
    for name, f in [('yay', yay), ('lose', lose), ('tap', tap), ('plop', plop), ('chomp', chomp),
                    ('dig', dig), ('zap', zap), ('boom', boom), ('whoosh', whoosh),
                    ('boing', boing), ('bubble', bubble), ('puff', puff),
                    ('kanone', kanone), ('ding', ding), ('klonk', klonk),
                    ('riese', riese), ('fanfare', fanfare)]:
        save(name, f(), 0.6 if name == 'tap' else 0.84)
