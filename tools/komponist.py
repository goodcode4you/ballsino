"""Komponiert die Lieder der Welten und das Schlaflied und spielt sie mit
echten Instrumentenklängen ein (assets/music/welt1..6.ogg, schlaf.ogg und je
eines pro neuere Welt: regenbogen.ogg, dino.ogg, ...).

Melodien, Akkordfolgen, Begleitung und Schlagzeug sind hier selbst
geschrieben. Die Instrumentenklänge kommen aus dem Klangsatz FluidR3_GM
(MIT-Lizenz, siehe assets/LIZENZEN.txt). Damit gehört die Musik dem Projekt.

Aufruf:  python3 tools/komponist.py [welt1 ... dino ... schlaf]
Braucht: pip install mido numpy; apt install fluidsynth fluid-soundfont-gm;
         ffmpeg mit libvorbis.

Melodie-Schreibweise: Tonleiterstufe 1..7 der Dur-Tonart, ' eine Oktave
höher, , eine Oktave tiefer, # davor einen Halbton höher, r = Pause; nach dem /
die Dauer in Achteln. Ein | trennt Takte (wird geprüft). Lieder in Moll stehen
in der Dur-Tonart daneben und kreisen um Stufe 6 (oder 2); '3d' in der
Akkordfolge ist der Dur-Dreiklang auf Stufe 3.
"""
import os
import subprocess
import sys
import tempfile

import mido
import numpy as np

SF2 = '/usr/share/sounds/sf2/FluidR3_GM.sf2'
OUT = 'assets/music'
SR = 44100
TPB = 480            # Ticks pro Schlag
DRUM = 9             # MIDI-Kanal 10 = Schlagzeug
MAJOR = [0, 2, 4, 5, 7, 9, 11]


def degree_pitch(key_root, deg, octs=0):
    """MIDI-Ton für Stufe deg (1..7, auch grösser) über dem Grundton."""
    i = deg - 1
    return key_root + MAJOR[i % 7] + 12 * (i // 7 + octs)


def chord(key_root, deg, seventh=False):
    major = isinstance(deg, str)                     # '3d' = Dur statt Moll
    deg = int(deg[0]) if major else deg
    tones = [degree_pitch(key_root, deg + k) for k in (0, 2, 4)]
    if major:
        tones[1] += 1
    if seventh:
        tones.append(degree_pitch(key_root, deg + 6))
    return tones


def parse(text, key_root):
    """Liste von Takten, jeder Takt = [(dauer_in_achteln, ton oder None)]."""
    bars = []
    for bar in text.split('|'):
        notes = []
        for tok in bar.split():
            name, dur = tok.split('/')
            if name == 'r':
                notes.append((int(dur), None))
                continue
            octs = name.count("'") - name.count(',')
            deg = int(name.strip("#',"))
            notes.append((int(dur), degree_pitch(key_root, deg, octs) + name.count('#')))
        bars.append(notes)
    return bars


class Song:
    def __init__(self, name, tempo, beats, key, seed):
        self.name = name
        self.tempo = tempo
        self.beats = beats
        self.bar = TPB * beats
        self.key = key
        self.rng = np.random.default_rng(seed)
        self.events = []
        self.programs = {}
        self.prog = []
        self.quality = '4'

    def setup(self, ch, program, vol, reverb, chorus=0):
        self.programs[ch] = program
        self.events += [(0, 2, ch, 7, vol), (0, 2, ch, 91, reverb), (0, 2, ch, 93, chorus)]

    def note(self, ch, tick, dur, pitch, vel, human=True):
        if human:
            tick += int(self.rng.integers(-5, 6))
            vel += int(self.rng.integers(-6, 7))
        tick = max(0, tick)
        self.events.append((tick, 1, ch, int(pitch), int(np.clip(vel, 1, 127))))
        self.events.append((tick + max(10, int(dur)), 0, ch, int(pitch), 0))

    # ---------------------------------------------------------- Stimmen

    def melody(self, ch, text, base, vel, check=True):
        """base: MIDI-Ton der Stufe 1."""
        bars = parse(text, base)
        if len(bars) != len(self.prog):
            sys.exit(f'{self.name}: {len(bars)} Melodietakte, {len(self.prog)} Akkorde')
        t = 0
        for b, notes in enumerate(bars):
            total = sum(d for d, _ in notes)
            if total != self.beats * 2:
                sys.exit(f'{self.name}: Takt {b + 1} hat {total} Achtel')
            ctones = {p % 12 for p in chord(self.key, self.prog[b])}
            pos = 0
            for d, p in notes:
                if p is not None:
                    if check and pos % 2 == 0 and p % 12 not in ctones and d >= 2:
                        print(f'  Hinweis {self.name} Takt {b + 1}: Ton {p} auf Schlag ist kein Akkordton')
                    accent = 10 if pos == 0 else (4 if pos % 2 == 0 else 0)
                    dur = d * TPB // 2
                    self.note(ch, t + pos * TPB // 2, int(dur * 0.93), p, vel + accent)
                pos += d
            t += self.bar

    def bass(self, ch, pattern, vel, low=36):
        def place(n):
            while n >= low + 12:
                n -= 12
            while n < low:
                n += 12
            return n
        for b, deg in enumerate(self.prog):
            root = place(chord(self.key, deg)[0])
            fifth = root + 7
            t = b * self.bar
            if pattern == 'oompah':
                self.note(ch, t, TPB - 40, root, vel)
                self.note(ch, t + 2 * TPB, TPB - 40, fifth if b % 2 else root, vel - 8)
            elif pattern == 'walzer':
                self.note(ch, t, 2 * TPB, root, vel)
            elif pattern == 'lang':
                self.note(ch, t, self.bar - 60, root, vel)
                if b % 2:
                    self.note(ch, t + 3 * TPB, TPB - 60, fifth, vel - 14)
            elif pattern == 'puls':
                for i in range(8):
                    self.note(ch, t + i * TPB // 2, TPB // 2 - 50,
                              root + (12 if i in (3, 7) else 0), vel - (0 if i % 2 == 0 else 14))
            elif pattern == 'calypso':
                for off, n, d in [(0, root, 1.4), (1.5, root, .45), (2, fifth, .9), (3.5, root + 12, .45)]:
                    self.note(ch, t + int(off * TPB), int(d * TPB), n, vel - (0 if off == 0 else 10))
            elif pattern == 'sechsacht':
                self.note(ch, t, TPB, root, vel)
                self.note(ch, t + 3 * TPB // 2, TPB, fifth if b % 2 else root, vel - 8)
            elif pattern == 'galopp':
                for i in range(4):
                    n = fifth if i == 3 and b % 2 else root
                    self.note(ch, t + i * TPB, TPB // 2 - 30, n, vel - (0 if i % 2 == 0 else 8))
                    self.note(ch, t + i * TPB + TPB // 2, TPB // 4 - 15, n, vel - 20)
                    self.note(ch, t + i * TPB + 3 * TPB // 4, TPB // 4 - 15, n, vel - 14)
            elif pattern == 'laufen':
                nxt = place(chord(self.key, self.prog[(b + 1) % len(self.prog)])[0])
                third = chord(self.key, deg)[1]
                while third < root:
                    third += 12
                while third > root + 12:
                    third -= 12
                appr = nxt - 1 if nxt > root else nxt + 1
                for i, n in enumerate([root, third, fifth, appr]):
                    self.note(ch, t + i * TPB, TPB - 70, n, vel - (0 if i == 0 else 8))

    def chords(self, ch, pattern, vel, octave=0, seventh=False):
        for b, deg in enumerate(self.prog):
            notes = [n + 12 * octave for n in chord(self.key, deg, seventh)]
            t = b * self.bar
            if pattern == 'fläche':
                for n in notes:
                    self.note(ch, t, self.bar - 20, n, vel, human=False)
            elif pattern == 'arpeggio':
                up = notes[:3] + [notes[0] + 12]
                seq = up + up[2:0:-1] + [up[1]] if self.beats == 4 else up[:3] + [up[3], up[2], up[1]]
                for i, n in enumerate(seq[:self.beats * 2]):
                    self.note(ch, t + i * TPB // 2, TPB, n, vel - (0 if i % 2 == 0 else 8))
            elif pattern == 'nachschlag':
                for i in (1, 3):
                    for n in notes:
                        self.note(ch, t + i * TPB, TPB - 90, n, vel)
            elif pattern == 'walzer':
                for i in (1, 2):
                    for n in notes:
                        self.note(ch, t + i * TPB, TPB - 60, n, vel - (0 if i == 1 else 6))
            elif pattern == 'sechsacht':
                for i in (1, 2, 4, 5):
                    for n in notes:
                        self.note(ch, t + i * TPB // 2, TPB // 2 - 40, n, vel - (6 if i in (2, 5) else 0))
            elif pattern == 'glitzer':
                for i in range(self.beats):
                    if self.rng.random() < 0.7:
                        n = notes[int(self.rng.integers(len(notes)))] + 12
                        self.note(ch, t + i * TPB + TPB // 2, TPB, n, vel)
            elif pattern == 'zupfen':
                for i in range(8):
                    n = notes[[0, 2, 1, 2, 0, 2, 1, 2][i]]
                    self.note(ch, t + i * TPB // 2, TPB // 2 - 30, n, vel - (0 if i % 2 == 0 else 10))

    def drums(self, pattern, vel):
        d = DRUM
        for b in range(len(self.prog)):
            t = b * self.bar
            fill = (b % 8 == 7)

            def hit(off, n, v):
                self.note(d, t + int(off * TPB), 60, n, v)
            if pattern == 'garten':
                for i in range(8):
                    hit(i / 2, 70, vel - 22 + (8 if i % 2 == 0 else 0))     # Rassel
                hit(0, 36, vel); hit(2, 36, vel - 10)
                hit(1, 37, vel - 14); hit(3, 37, vel - 14)                 # Rimshot
                if fill:
                    hit(3.5, 37, vel - 18)
            elif pattern == 'walzer':
                hit(0, 36, vel - 12)
                hit(1, 54, vel - 24); hit(2, 54, vel - 28)                 # Tamburin
                if fill:
                    for i in range(3):
                        hit(i, 81, vel - 26)                                # Triangel
            elif pattern == 'pop':
                for i in range(8):
                    hit(i / 2, 42, vel - 20 + (6 if i % 2 == 0 else 0))
                hit(0, 36, vel); hit(1.5, 36, vel - 14); hit(2, 36, vel - 4)
                hit(1, 39, vel - 8); hit(3, 39, vel - 8)                   # Klatschen
                if fill:
                    hit(3.5, 39, vel - 14); hit(3.75, 39, vel - 18)
            elif pattern == 'weltall':
                hit(0, 36, vel - 8); hit(2.5, 36, vel - 18)
                hit(1, 37, vel - 20); hit(3, 37, vel - 20)
                for i in range(4):
                    hit(i + .5, 42, vel - 28)
                if fill:
                    hit(3, 81, vel - 22)
            elif pattern == 'calypso':
                for i in range(8):
                    hit(i / 2, 70, vel - 24 + (8 if i % 2 else 0))
                for off, n in [(0, 64), (1, 63), (1.5, 62), (2.5, 63), (3, 62), (3.5, 63)]:
                    hit(off, n, vel - 12)                                   # Congas
                hit(0, 36, vel - 6); hit(2, 36, vel - 12)
            elif pattern == 'bienen':
                for i in range(4):
                    hit(i, 76 if i % 2 == 0 else 77, vel - 14)              # Holzblock
                hit(0, 36, vel - 6); hit(2, 36, vel - 12)
                hit(1.5, 54, vel - 26); hit(3.5, 54, vel - 26)
                if fill:
                    for i in range(4):
                        hit(3 + i / 4, 77, vel - 12)
            elif pattern == 'schimmer':
                for i in range(8):
                    hit(i / 2, 82, vel - 24 + (6 if i % 2 == 0 else 0))     # Schüttelei
                hit(0, 36, vel - 6); hit(2.5, 36, vel - 16)
                hit(1, 54, vel - 24); hit(3, 54, vel - 22)                  # Tamburin
                if b % 4 == 3:
                    hit(3, 81, vel - 24)                                    # Triangel
            elif pattern == 'stampfen':
                hit(0, 41, vel + 6); hit(0, 36, vel); hit(2, 41, vel - 2); hit(2, 36, vel - 10)
                hit(1, 73, vel - 22); hit(3, 73, vel - 22)                  # Guiro
                hit(1.5, 64, vel - 18); hit(3.5, 63, vel - 16)              # Conga
                if fill:
                    hit(3, 45, vel - 6); hit(3.5, 43, vel - 4)
            elif pattern == 'backen':
                hit(0, 36, vel - 12); hit(2, 36, vel - 16)
                hit(1, 76, vel - 22); hit(3, 76, vel - 22); hit(3.5, 77, vel - 28)
                for i in range(4):
                    hit(i + .5, 42, vel - 30)
                if b % 4 == 3:
                    hit(3, 81, vel - 22)
            elif pattern == 'tropfen':
                hit(0, 36, vel - 14)
                hit([2.5, 1.5, 3, 2][b % 4], 76, vel - 24)                  # ein Tropfen
                hit(2, 82, vel - 30); hit(3, 82, vel - 32)
                if fill:
                    hit(3.5, 81, vel - 26)
            elif pattern == 'abenteuer':
                hit(0, 41, vel); hit(1.5, 41, vel - 14); hit(2, 43, vel - 6)
                hit(3, 45, vel - 12); hit(3.5, 43, vel - 16)
                for i in range(8):
                    hit(i / 2, 70, vel - 26 + (6 if i % 2 else 0))
                hit(0, 36, vel - 4)
                if fill:
                    for i in range(4):
                        hit(3 + i / 4, 45 if i % 2 else 47, vel - 10 + 2 * i)
            elif pattern == 'waldwalzer':
                hit(0, 36, vel - 16)
                hit(1, 82, vel - 26); hit(2, 82, vel - 28); hit(2.5, 82, vel - 34)
                if b % 4 == 3:
                    hit(2, 75, vel - 24)                                    # Klanghölzer
            elif pattern == 'shanty':
                hit(0, 36, vel); hit(1.5, 54, vel - 10); hit(1.5, 39, vel - 20)
                for i in range(6):
                    hit(i / 2, 70, vel - 26 + (8 if i % 3 == 0 else 0))
                if fill:
                    hit(2, 54, vel - 18); hit(2.5, 54, vel - 14)
            elif pattern == 'baustelle':
                hit(0, 36, vel); hit(2, 36, vel - 6)
                hit(1, 39, vel - 14); hit(3, 39, vel - 14)
                for i in range(8):
                    hit(i / 2, 42, vel - 26 + (6 if i % 2 == 0 else 0))
                if b % 2:                                                   # Hammer
                    hit(2.5, 76, vel - 10); hit(3, 76, vel - 4); hit(3.5, 76, vel - 10)

    # ---------------------------------------------------------- Ausgabe

    def midi(self, repeat):
        length = self.bar * len(self.prog)
        mid = mido.MidiFile(ticks_per_beat=TPB)
        tr = mido.MidiTrack()
        mid.tracks.append(tr)
        tr.append(mido.MetaMessage('set_tempo', tempo=mido.bpm2tempo(self.tempo)))
        for ch, p in self.programs.items():
            tr.append(mido.Message('program_change', channel=ch, program=p))
        ev = []
        for r in range(repeat):
            for (t, k, ch, a, b) in self.events:
                if k == 2 and r > 0:
                    continue
                ev.append((t + r * length, k, ch, a, b))
        ev.sort(key=lambda e: (e[0], {2: 0, 0: 1, 1: 2}[e[1]]))
        now = 0
        for (t, k, ch, a, b) in ev:
            dt = t - now
            now = t
            if k == 1:
                tr.append(mido.Message('note_on', channel=ch, note=a, velocity=b, time=dt))
            elif k == 0:
                tr.append(mido.Message('note_off', channel=ch, note=a, velocity=0, time=dt))
            else:
                tr.append(mido.Message('control_change', channel=ch, control=a, value=b, time=dt))
        tr.append(mido.MetaMessage('end_of_track', time=self.bar * 2))
        return mid

    def render(self, path):
        with tempfile.TemporaryDirectory() as tmp:
            mid_path = os.path.join(tmp, 'x.mid')
            wav_path = os.path.join(tmp, 'x.wav')
            self.midi(3).save(mid_path)
            subprocess.run(['fluidsynth', '-ni', '-q', '-g', '0.5', '-r', str(SR),
                            '-F', wav_path, SF2, mid_path], check=True,
                           stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)
            raw = subprocess.run(['ffmpeg', '-v', 'error', '-i', wav_path, '-ac', '2',
                                  '-ar', str(SR), '-f', 'f32le', '-'],
                                 capture_output=True, check=True).stdout
            x = np.frombuffer(raw, np.float32).reshape(-1, 2)
            # Die mittlere von drei Wiederholungen schliesst nahtlos an sich
            # selbst an; der Nachhall des Schlusses klingt am Anfang weiter.
            sec = self.bar * len(self.prog) / TPB * 60.0 / self.tempo
            n = int(round(sec * SR))
            f32 = os.path.join(tmp, 'l.f32')
            np.ascontiguousarray(x[n:2 * n]).astype(np.float32).tofile(f32)
            meas = subprocess.run(['ffmpeg', '-hide_banner', '-f', 'f32le', '-ar', str(SR),
                                   '-ac', '2', '-i', f32, '-af', 'ebur128', '-f', 'null', '-'],
                                  capture_output=True, text=True).stderr
            lufs = float(meas.split('Integrated loudness:')[1].split('I:')[1].split('LUFS')[0])
            subprocess.run(['ffmpeg', '-v', 'error', '-y', '-f', 'f32le', '-ar', str(SR),
                            '-ac', '2', '-i', f32, '-af',
                            f'volume={-16.0 - lufs:.2f}dB,alimiter=limit=0.85:level=false',
                            '-c:a', 'libvorbis', '-q:a', self.quality, path], check=True)
        print(f'{self.name}: {sec:.1f} s Schleife')


# ------------------------------------------------------------- Welten
# GM-Instrumente: 0 Klavier, 8 Celesta, 9 Glockenspiel, 10 Spieluhr,
# 11 Vibraphon, 12 Marimba, 13 Xylophon, 24 Nylongitarre, 32 Kontrabass,
# 33 E-Bass, 38 Synthbass, 43 Kontrabass (gestrichen), 45 Pizzicato,
# 46 Harfe, 47 Pauken, 48 Streicher, 52 Chor, 57 Posaune, 58 Tuba, 60 Horn,
# 68 Oboe, 70 Fagott, 71 Klarinette, 73 Flöte, 79 Okarina, 89 warme Fläche,
# 105 Banjo, 110 Geige, 114 Steeldrums; 21 Akkordeon, 22 Mundharmonika.

def welt1():
    s = Song('welt1 Garten', 112, 4, 53, 1)          # F-Dur
    s.prog = [1, 4, 5, 1, 6, 4, 5, 1,  4, 1, 2, 5, 6, 4, 5, 1]
    s.setup(0, 73, 100, 50); s.setup(1, 24, 88, 40); s.setup(2, 32, 100, 20)
    s.setup(3, 9, 55, 70)
    b_teil = """
        6/2 6/1 7/1 1'/2 6/2 | 5/2 5/1 6/1 5/2 3/2 | 4/2 6/1 4/1 2/2 4/2 | 5/3 6/1 7/2 5/2 |
        1'/2 6/1 1'/1 3'/2 1'/2 | 1'/2 6/1 4/1 6/2 4/2 | 2'/2 7/1 5/1 7/2 2'/2 | 1'/6 r/2"""
    s.melody(0, """
        1/2 3/1 5/1 5/2 3/2 | 4/2 6/1 4/1 1'/2 6/2 | 5/1 6/1 7/1 5/1 2'/2 7/2 | 1'/3 6/1 5/4 |
        3/2 6/1 3/1 1'/2 6/2 | 4/2 1'/1 6/1 4/2 6/2 | 5/1 7/1 2'/1 7/1 5/2 4/2 | 3/2 1/2 1/4 |""" + b_teil,
        65, 92)
    s.melody(3, "r/8 | " * 8 + b_teil, 77, 60, check=False)    # Glockenspiel dazu
    s.chords(1, 'arpeggio', 72, octave=-1)
    s.bass(2, 'oompah', 92)
    s.drums('garten', 74)
    return s


def welt2():
    s = Song('welt2 Schnee', 132, 3, 60, 2)          # C-Dur, Walzer
    s.prog = [1, 6, 4, 5, 1, 6, 2, 5,  4, 5, 3, 6, 2, 5, 1, 1] * 2
    s.setup(0, 8, 110, 70); s.setup(1, 48, 70, 80); s.setup(2, 0, 80, 60)
    s.setup(3, 9, 58, 80); s.setup(4, 43, 85, 40)
    b_teil = """
        4/2 6/2 1'/2 | 7/4 5/2 | 5/2 7/2 3'/2 | 1'/4 6/2 |
        4/2 6/2 2'/2 | 2'/3 1'/1 7/2 | 1'/6 | r/4 4/2"""
    a_teil = """
        5/4 3/2 | 6/4 1'/2 | 1'/2 6/2 4/2 | 5/6 |
        3/2 5/2 1'/2 | 3'/3 2'/1 1'/2 | 6/2 4/2 2/2 | 5/6 |"""
    s.melody(0, a_teil + b_teil + ' | ' + a_teil + b_teil, 72, 92)
    s.melody(3, "r/6 | " * 8 + b_teil + ' | ' + a_teil + b_teil, 84, 54, check=False)
    s.chords(1, 'fläche', 52, octave=-1)
    s.chords(2, 'walzer', 62, octave=-1)
    s.bass(4, 'walzer', 80)
    s.drums('walzer', 72)
    return s


def welt3():
    s = Song('welt3 Zuckerwatte', 122, 4, 55, 3)     # G-Dur
    s.prog = [1, 5, 6, 4, 1, 5, 6, 4,  6, 4, 1, 5, 6, 4, 2, 5]
    s.setup(0, 10, 112, 50); s.setup(1, 11, 78, 50); s.setup(2, 0, 76, 40)
    s.setup(3, 33, 100, 15); s.setup(4, 13, 66, 50)
    b_teil = """
        3'/2 1'/1 6/1 3'/2 1'/2 | 1'/2 6/1 4/1 6/4 | 5/2 3/1 5/1 1'/2 5/2 | 7/2 5/1 7/1 2'/4 |
        3'/2 1'/1 6/1 3'/2 1'/2 | 1'/2 6/1 1'/1 6/2 4/2 | 2'/2 6/1 4/1 6/2 2'/2 | 7/2 5/2 7/2 2'/2"""
    s.melody(0, """
        3/1 3/1 5/2 3/1 2/1 1/2 | 2/1 2/1 5/2 2/2 7,/2 | 1/1 1/1 3/2 6/2 3/2 | 4/2 6/1 4/1 1/4 |
        3/1 3/1 5/2 3/1 2/1 1/2 | 2/1 2/1 5/2 7/2 5/2 | 6/1 5/1 3/2 1/2 3/2 | 4/3 6/1 1'/4 |""" + b_teil,
        67, 92)
    s.melody(4, "r/8 | " * 8 + b_teil, 67, 62, check=False)   # Xylophon dazu
    s.chords(2, 'nachschlag', 64, octave=-1)
    s.chords(1, 'glitzer', 54)
    s.bass(3, 'puls', 92)
    s.drums('pop', 76)
    return s


def welt4():
    s = Song('welt4 Weltall', 96, 4, 62, 4)          # D-Dur
    s.prog = [1, 2, 4, 1, 6, 2, 4, 5,  4, 5, 6, 1, 4, 2, 5, 5]
    s.setup(0, 8, 104, 90, 30); s.setup(1, 11, 80, 90, 40); s.setup(2, 89, 72, 100, 60)
    s.setup(3, 52, 50, 100, 40); s.setup(4, 38, 88, 40)
    s.melody(0, """
        5/4 1'/2 7/2 | 6/4 4/2 2/2 | 1'/4 6/2 1'/2 | 5/8 |
        3'/4 1'/2 6/2 | 2'/4 6/2 4/2 | 4/2 6/2 1'/2 2'/2 | 2'/4 7/4 |
        1'/3 2'/1 1'/2 6/2 | 7/3 1'/1 7/2 5/2 | 6/2 1'/2 3'/4 | 1'/8 |
        6/2 4/2 1/2 4/2 | 2/2 4/2 6/4 | 5/2 7/2 2'/4 | 2'/2 1'/2 7/2 6/2""",
        62, 92)
    s.melody(3, "r/8 | " * 8 + "1'/8 | 7/8 | 6/4 1'/4 | 1'/8 | 6/8 | 6/8 | 7/8 | 7/8",
             62, 50, check=False)                                # Chor
    s.chords(1, 'arpeggio', 62)
    s.chords(2, 'fläche', 58, octave=-1, seventh=True)
    s.bass(4, 'lang', 80)
    s.drums('weltall', 66)
    return s


def welt5():
    s = Song('welt5 Unterwasser', 106, 4, 57, 5)     # A-Dur, Calypso
    s.prog = [1, 4, 5, 1, 1, 4, 5, 1,  4, 4, 1, 1, 2, 5, 1, 5]
    s.setup(0, 114, 108, 50); s.setup(1, 12, 86, 40); s.setup(2, 33, 102, 15)
    s.setup(3, 24, 66, 40)
    s.melody(0, """
        1/3 3/3 5/2 | 6/3 4/3 6/2 | 5/3 7/3 2'/2 | 1'/4 5/2 3/2 |
        3'/3 1'/3 5/2 | 1'/3 6/3 4/2 | 2'/1 1'/1 7/2 5/2 7/2 | 1'/6 r/2 |
        6/1 6/1 6/2 4/2 6/2 | 1'/3 6/3 4/2 | 3/1 3/1 5/2 1'/2 5/2 | 3/6 r/2 |
        2'/3 6/3 4/2 | 5/3 7/3 2'/2 | 1'/3 5/3 3/2 | 2/2 5/2 7/2 2'/2""",
        69, 94)
    s.chords(1, 'zupfen', 68, octave=-1)
    s.chords(3, 'nachschlag', 56, octave=-1)
    s.bass(2, 'calypso', 94)
    s.drums('calypso', 74)
    return s


def welt6():
    s = Song('welt6 Bienenstock', 128, 4, 58, 6)     # B-Dur
    s.prog = [1, 5, 1, 4, 2, 5, 1, 5,  4, 1, 5, 1, 4, 1, 2, 5]
    s.setup(0, 71, 100, 45); s.setup(1, 70, 96, 30); s.setup(2, 45, 86, 40)
    s.setup(3, 13, 68, 50)
    b_teil = """
        6/2 4/1 6/1 1'/2 6/2 | 5/2 3/1 5/1 1'/2 5/2 | 2'/1 1'/1 7/1 1'/1 2'/2 5/2 | 1'/4 r/2 5/1 6/1 |
        1'/1 6/1 4/1 6/1 1'/2 6/2 | 5/1 3/1 1/1 3/1 5/2 3/2 | 4/1 2/1 4/1 6/1 2'/2 6/2 | 2'/2 7/2 5/2 7,/2"""
    s.melody(0, """
        1/1 2/1 3/1 1/1 5/2 3/2 | 2/1 3/1 2/1 7,/1 5,/2 7,/2 | 1/1 2/1 3/1 4/1 5/1 6/1 5/1 3/1 | 4/2 6/2 1'/2 r/2 |
        2'/1 1'/1 6/1 4/1 2/2 4/2 | 5/1 6/1 7/1 1'/1 2'/2 7/2 | 1'/1 7/1 1'/1 6/1 5/2 3/2 | 2/1 3/1 2/1 5/1 7/2 5/2 |""" + b_teil,
        70, 90)
    s.melody(3, "r/8 | " * 8 + b_teil, 82, 58, check=False)   # Xylophon dazu
    s.chords(2, 'nachschlag', 70, octave=-1)
    s.bass(1, 'laufen', 88)
    s.drums('bienen', 76)
    return s


def regenbogen():
    """Leicht und strahlend: die Melodie steigt immer wieder wie ein Bogen auf."""
    s = Song('regenbogen Regenbogenland', 112, 4, 51, 8)    # Es-Dur
    s.quality = '3'
    s.prog = [1, 3, 4, 5, 1, 6, 2, 5,  4, 5, 3, 6, 4, 2, 5, 1]
    s.setup(0, 73, 104, 60); s.setup(1, 46, 96, 60); s.setup(2, 48, 52, 80)
    s.setup(3, 32, 100, 20); s.setup(4, 9, 54, 80)
    b_teil = """
        6/2 1'/1 6/1 4'/2 1'/2 | 7/2 2'/1 7/1 5'/2 2'/2 | 5/2 7/1 5/1 3'/2 7/2 | 1'/3 7/1 6/4 |
        4/1 6/1 1'/2 4'/2 3'/1 1'/1 | 2'/2 4'/2 6/2 2'/2 | 7/1 1'/1 2'/2 5/2 7/2 | 1'/6 r/2"""
    s.melody(0, """
        3/1 5/1 1'/2 7/1 6/1 5/2 | 5/1 3/1 7/3 5/1 3/2 | 4/1 6/1 1'/2 2'/1 1'/1 6/2 | 5/4 2'/2 7/2 |
        3/1 5/1 1'/2 7/1 1'/1 3'/2 | 3'/2 1'/2 6/2 1'/2 | 2'/2 1'/1 6/1 4/2 6/2 | 5/6 r/2 |""" + b_teil,
        63, 92)
    s.melody(4, "r/8 | " * 8 + b_teil, 75, 52, check=False)   # Glockenspiel dazu
    s.chords(1, 'arpeggio', 70)
    s.chords(2, 'fläche', 50)
    s.bass(3, 'puls', 78)
    s.drums('schimmer', 74)
    return s


def dino():
    """Stampfender Marsch: das tiefe Fagott ist der Dinosaurier."""
    s = Song('dino Dinoland', 104, 4, 48, 9)                # C-Dur
    s.quality = '3'
    s.prog = [1, 1, 4, 1, 1, 6, 2, 5,  4, 1, 5, 1, 4, 1, 5, 1]
    s.setup(0, 70, 116, 40); s.setup(1, 58, 96, 25); s.setup(2, 12, 84, 45)
    s.setup(3, 45, 78, 40)
    b_teil = """
        1'/2 6/1 1'/1 6/2 4/2 | 5/1 6/1 5/1 3/1 1/2 3/2 | 2/2 5/1 2/1 7,/2 5/2 | 3/2 5/2 1/2 r/2 |
        1'/2 6/1 1'/1 6/2 4/2 | 5/1 6/1 5/1 3/1 1'/2 5/2 | 7/2 5/1 4/1 2/2 7,/2 | 1/2 5,/2 1/2 r/2"""
    s.melody(0, """
        1/2 1/1 2/1 3/2 1/2 | 5/2 3/2 1/4 | 4/2 4/1 5/1 6/2 4/2 | 5/2 3/2 1/2 r/2 |
        1/2 1/1 2/1 3/2 5/2 | 6/2 1'/2 6/2 3/2 | 4/2 6/1 4/1 2/2 4/2 | 5/3 4/1 2/2 r/2 |""" + b_teil,
        48, 96)
    # die Marimba antwortet wie ein kleiner Dino, spaeter spielt sie mit
    s.melody(2, """
        r/8 | r/4 1'/1 3'/1 5'/2 | r/8 | r/4 r/2 5/1 5/1 |
        r/8 | r/4 r/2 3'/1 3'/1 | r/8 | r/4 r/2 7/1 7/1 |""" + b_teil, 60, 76, check=False)
    s.chords(3, 'nachschlag', 72, octave=1)
    s.bass(1, 'oompah', 88, low=31)
    s.drums('stampfen', 80)
    return s


def keks():
    """Zuckerbäckermarsch: gezupfte Geigen, im Mittelteil singt die Oboe."""
    s = Song('keks Keksland', 114, 4, 55, 10)               # G-Dur
    s.quality = '3'
    s.prog = [1, 5, 1, 5, 6, 3, 4, 5,  1, 4, 2, 5, 3, 6, 5, 1]
    s.setup(0, 45, 118, 50); s.setup(1, 68, 92, 60); s.setup(2, 24, 74, 40)
    s.setup(3, 32, 98, 20); s.setup(4, 8, 74, 70)
    a_teil = """
        1/1 3/1 5/1 3/1 1'/2 5/2 | 7/1 5/1 2/1 5/1 7/2 r/2 | 1/1 3/1 5/1 3/1 1'/2 3'/2 | 2'/2 7/1 6/1 5/2 r/2 |
        3'/1 1'/1 6/1 1'/1 3'/2 1'/2 | 7/1 5/1 3/1 5/1 7/2 5/2 | 6/1 5/1 4/1 6/1 1'/2 6/2 | 5/2 7/2 2'/2 r/2 |"""
    s.melody(0, a_teil + "r/8 | " * 7 + "r/8", 67, 100)
    s.melody(4, a_teil + """
        r/4 r/2 1'/1 1'/1 | r/8 | r/4 r/2 6/1 6/1 | r/8 | r/4 r/2 7/1 7/1 | r/8 | r/8 | r/4 5'/1 3'/1 1'/2""",
        79, 60, check=False)
    s.melody(1, "r/8 | " * 8 + """
        3'/3 2'/1 1'/2 5/2 | 6/3 5/1 4/2 6/2 | 2'/3 1'/1 6/2 4/2 | 5/3 6/1 7/2 2'/2 |
        3'/3 2'/1 7/2 5/2 | 1'/3 7/1 6/2 3/2 | 5/1 6/1 7/1 1'/1 2'/2 7/2 | 1'/2 5/2 1'/2 r/2""", 67, 88)
    s.chords(2, 'nachschlag', 66)
    s.bass(3, 'oompah', 88)
    s.drums('backen', 76)
    return s


def kristall():
    """Ruhig und funkelnd, in Moll mit viel Nachhall."""
    s = Song('kristall Kristallhöhle', 86, 4, 55, 11)       # e-Moll (G-Dur, Stufe 6)
    s.quality = '3'
    s.prog = [6, 4, 1, 5, 6, 4, 2, 3,  4, 5, 6, 1, 4, 2, '3d', 6]
    s.setup(0, 11, 112, 100, 30); s.setup(1, 46, 84, 90); s.setup(2, 89, 70, 100, 50)
    s.setup(3, 32, 92, 40); s.setup(4, 8, 62, 110)
    s.melody(0, """
        6/3 1'/1 3'/4 | 1'/3 6/1 4/4 | 5/3 3/1 5/2 1'/2 | 7/4 2'/4 |
        6/3 1'/1 3'/2 1'/2 | 4'/3 3'/1 1'/2 6/2 | 2'/4 6/2 4/2 | 3/4 5/2 7/2 |
        6/2 1'/2 4'/4 | 5'/2 2'/2 7/4 | 1'/2 3'/2 6/4 | 5/2 1'/2 3'/4 |
        1'/3 6/1 4'/2 1'/2 | 2'/3 4'/1 2'/2 6/2 | 7/4 #5/2 7/2 | 6/8""", 67, 88)
    s.chords(1, 'arpeggio', 62)
    s.chords(2, 'fläche', 56)
    s.chords(4, 'glitzer', 50, octave=2)
    s.bass(3, 'lang', 76)
    s.drums('tropfen', 62)
    return s


def vulkan():
    """Abenteuer: das Horn ruft, darunter galoppieren die tiefen Streicher."""
    s = Song('vulkan Vulkan', 122, 4, 53, 12)               # d-Moll (F-Dur, Stufe 6)
    s.quality = '3'
    s.prog = [6, 6, 4, 5, 6, 6, 2, '3d',  6, 4, 1, 5, 2, 6, '3d', 6]
    s.setup(0, 60, 106, 60); s.setup(1, 48, 118, 60); s.setup(2, 45, 92, 35)
    s.setup(3, 32, 104, 25); s.setup(4, 47, 116, 50)
    s.melody(0, """
        6,/3 6,/1 1/2 3/2 | 3/3 2/1 1/2 6,/2 | 1/3 6,/1 4/2 1/2 | 2/4 7,/2 5,/2 |
        6,/3 6,/1 1/2 3/2 | 6/3 5/1 3/2 1/2 | 2/3 4/1 2/2 6,/2 | 3/4 #5,/2 7,/2 |
        r/8 | r/8 | r/8 | r/8 | 2/2 4/2 6/2 4/2 | 3/3 1/1 6,/4 | 7,/2 1/1 7,/1 #5,/2 7,/2 | 6,/6 r/2""", 65, 94)
    s.melody(1, "r/8 | " * 8 + """
        6/1 1'/1 3'/1 1'/1 6'/2 3'/2 | 4'/1 3'/1 4'/1 1'/1 6/2 1'/2 | 5/1 1'/1 3'/1 1'/1 5'/2 3'/2 | 2'/1 1'/1 2'/1 7/1 5/2 7/2 |
        2'/4 6/4 | 3'/4 1'/4 | 7/4 #5/4 | 6/6 r/2""", 65, 104)
    s.chords(2, 'nachschlag', 78)
    s.bass(3, 'galopp', 84)
    s.bass(4, 'lang', 84, low=41)
    s.drums('abenteuer', 78)
    return s


def wald():
    """Märchenhafter Walzer in dorischer Tonart mit Okarina und Harfe."""
    s = Song('wald Zauberwald', 120, 3, 50, 13)             # e-Dorisch (D-Dur, Stufe 2)
    s.quality = '3'
    runde = [2, 2, 1, 2, 2, 1, 5, 2,  6, 5, 1, 4, 2, 1, 5, 2]
    s.prog = runde * 2
    s.setup(0, 79, 98, 80); s.setup(1, 46, 92, 70); s.setup(2, 48, 56, 90)
    s.setup(3, 32, 110, 30); s.setup(4, 73, 82, 80); s.setup(5, 11, 84, 90)
    lied = """
        2/2 4/1 5/1 6/2 | 6/3 5/1 4/2 | 3/2 5/1 4/1 3/2 | 2/4 r/2 |
        2/2 4/1 6/1 2'/2 | 1'/3 7/1 5/2 | 7/2 6/1 5/1 2/2 | 4/4 2/2 |
        1'/2 3'/2 1'/2 | 7/3 1'/1 2'/2 | 1'/2 5/2 3/2 | 6/4 4/2 |
        2'/2 6/1 5/1 4/2 | 5/3 4/1 3/2 | 5/2 7/1 5/1 2/2 | 2/6"""
    # zweite Stimme fuer die Wiederholung
    dazu = """
        6/4 4/2 | 4/6 | 5/4 1'/2 | 6/4 4/2 | 6/4 4/2 | 3/6 | 2/4 7/2 | 6/4 r/2 |
        3'/4 6/2 | 2'/4 7/2 | 3'/4 5/2 | 1'/4 6/2 | 6/4 2'/2 | 1'/4 5/2 | 7/4 5/2 | 6/6"""
    s.melody(0, lied + ' | ' + lied, 74, 90)
    s.melody(4, "r/6 | " * 16 + dazu, 74, 66, check=False)
    s.chords(1, 'arpeggio', 70)
    s.chords(2, 'fläche', 50)
    s.chords(5, 'glitzer', 46, octave=1)
    s.bass(3, 'walzer', 90)
    s.drums('waldwalzer', 80)
    return s


def insel():
    """Seemannslied im Sechsachteltakt mit Akkordeon und Geige."""
    s = Song('insel Pirateninsel', 156, 3, 50, 14)          # D-Dur, ein Takt = 6 Achtel
    s.quality = '3'
    s.prog = [1, 1, 4, 1, 1, 1, 5, 5, 1, 1, 4, 1, 4, 5, 1, 1,
              4, 4, 1, 1, 5, 5, 1, 1, 4, 4, 1, 6, 2, 5, 1, 1]
    s.setup(0, 21, 100, 40); s.setup(1, 24, 74, 35); s.setup(2, 32, 104, 20)
    s.setup(3, 110, 74, 55)
    b_teil = """
        1'/2 1'/1 6/2 1'/1 | 4'/3 1'/3 | 3'/2 1'/1 5/2 1'/1 | 3'/3 1'/3 |
        2'/2 2'/1 7/2 2'/1 | 5'/3 2'/3 | 3'/2 2'/1 1'/2 5/1 | 3/3 5/3 |
        1'/2 1'/1 6/2 1'/1 | 4'/3 1'/3 | 3'/2 1'/1 5/2 1'/1 | 3'/3 6/3 |
        2'/2 1'/1 6/2 4/1 | 5/2 6/1 7/2 2'/1 | 1'/2 5/1 3/2 5/1 | 1'/3 r/3"""
    s.melody(0, """
        5/2 3/1 1/2 3/1 | 5/2 6/1 5/3 | 6/2 4/1 6/2 1'/1 | 5/3 3/3 |
        5/2 3/1 1/2 3/1 | 5/2 1'/1 5/3 | 2/2 5/1 7/2 5/1 | 2/3 r/3 |
        5/2 3/1 1/2 3/1 | 5/2 6/1 5/3 | 6/2 1'/1 4'/2 1'/1 | 1'/3 5/3 |
        6/2 1'/1 6/2 4/1 | 5/2 7/1 2'/2 7/1 | 1'/3 5/3 | 1'/3 r/3 |""" + b_teil, 62, 92)
    s.melody(3, "r/6 | " * 16 + b_teil, 74, 60, check=False)  # Geige dazu
    s.chords(1, 'sechsacht', 70)
    s.bass(2, 'sechsacht', 94)
    s.drums('shanty', 78)
    return s


def baustelle():
    """Fröhliches Arbeitslied: Mundharmonika, Banjo, Tuba und ein Hammer."""
    s = Song('baustelle Baustelle', 116, 4, 55, 15)         # G-Dur
    s.quality = '3'
    s.prog = [1, 4, 1, 5, 1, 4, 5, 1,  6, 4, 1, 5, 2, 4, 5, 1]
    s.setup(0, 22, 92, 45); s.setup(1, 105, 74, 30); s.setup(2, 58, 100, 20)
    s.setup(3, 57, 58, 40)
    s.melody(0, """
        5/2 5/1 6/1 5/2 3/2 | 4/2 6/2 1'/4 | 5/2 3/1 5/1 1'/2 5/2 | 2/4 5/2 r/2 |
        5/2 5/1 6/1 5/2 1'/2 | 1'/2 6/2 4/4 | 5/1 6/1 7/1 5/1 2'/2 7/2 | 1'/4 r/4 |
        1'/2 1'/1 7/1 6/2 3/2 | 4/2 6/1 4/1 1'/2 6/2 | 5/2 5/1 3/1 5/2 1'/2 | 7/3 6/1 5/4 |
        6/2 6/1 5/1 4/2 2/2 | 4/2 6/2 1'/2 6/2 | 5/1 5/1 7/1 7/1 2'/2 7/2 | 1'/2 5/2 1'/2 r/2""", 67, 90)
    # die Posaune brummt in die Pausen
    s.melody(3, """
        r/8 | r/8 | r/8 | r/4 r/2 7,/1 2/1 | r/8 | r/8 | r/8 | r/4 1/1 3/1 5/2 |
        6,/4 3/4 | 4/4 6,/4 | 1/4 5/4 | 2/4 5/1 4/1 2/2 | 2/4 6,/4 | 4/4 1/4 | 5,/2 7,/2 2/2 5/2 | 1/2 5,/2 1/2 r/2""",
        55, 74, check=False)
    s.chords(1, 'zupfen', 66)
    s.bass(2, 'oompah', 90, low=31)
    s.drums('baustelle', 78)
    return s


def riese():
    """Auf Zehenspitzen am schlafenden Riesen vorbei: Fagott, Tuba, Pizzicato."""
    s = Song('riese Riesenkugel', 108, 4, 48, 16)           # a-Moll (C-Dur, Stufe 6)
    s.quality = '3'
    s.prog = [6, 6, 2, 6, 6, 4, '3d', 6,  1, 5, 1, 5, 4, 2, '3d', 6]
    s.setup(0, 70, 116, 45); s.setup(1, 45, 100, 40); s.setup(2, 58, 116, 25)
    s.setup(3, 71, 68, 50); s.setup(4, 9, 88, 70)
    s.melody(0, """
        6,/1 r/1 1/1 r/1 3/2 1/2 | 6,/1 r/1 1/1 r/1 3/3 r/1 | 4/1 r/1 2/1 r/1 4/1 3/1 2/2 | 3/1 1/1 6,/2 r/4 |
        6,/1 r/1 1/1 r/1 3/2 1/2 | 4/1 r/1 6/1 r/1 4/2 1/2 | 3/1 r/1 2/1 r/1 7,/2 #5,/2 | 6,/2 3/2 6,/2 r/2 |
        1/2 5,/2 1/2 r/2 | 5,/2 2/2 5,/2 r/2 | 1/2 5,/2 1/2 r/2 | 5,/1 5,/1 6,/1 7,/1 5,/2 r/2 |
        4/2 1/2 4/2 r/2 | 2/2 6,/2 2/2 r/2 | 3/1 r/1 2/1 r/1 7,/1 r/1 #5,/1 r/1 | 6,/2 r/2 6,/2 r/2""", 60, 92)
    # die Klarinette kichert dazwischen und fuehrt den mittleren Teil an
    s.melody(3, """
        r/8 | r/8 | r/8 | r/4 3/1 4/1 #4/1 5/1 | r/8 | r/8 | r/8 | r/6 5/1 5/1 |
        5/2 3/1 5/1 1'/2 5/2 | 4/1 5/1 4/1 2/1 7,/2 r/2 | 3/2 1/1 3/1 5/2 3/2 | 2/2 5/2 5/2 r/2 |
        6/2 4/1 6/1 1'/2 6/2 | 6/1 4/1 2/2 4/2 6/2 | 7/2 #5/2 3/2 2/2 | 1/2 3/2 6/2 r/2""", 72, 84, check=False)
    s.chords(1, 'nachschlag', 84, octave=1)
    s.chords(4, 'glitzer', 44, octave=2)
    s.bass(2, 'oompah', 88, low=31)
    s.drums('bienen', 70)
    return s


def schlaf():
    """Schlaflied für das Ende der Spielzeit."""
    s = Song('schlaf Schlaflied', 66, 3, 53, 7)      # F-Dur, ruhiger Walzer
    s.prog = [1, 1, 4, 1, 6, 4, 5, 5,  1, 6, 4, 1, 2, 5, 1, 1]
    s.setup(0, 10, 104, 90); s.setup(1, 46, 74, 90); s.setup(2, 48, 46, 100)
    s.setup(3, 43, 66, 60)
    s.melody(0, """
        5/3 3/1 5/2 | 5/4 3/2 | 6/2 1'/2 6/2 | 5/6 |
        3/3 5/1 6/2 | 4/4 6/2 | 5/2 4/2 2/2 | 2/6 |
        5/3 3/1 5/2 | 6/4 1'/2 | 1'/2 6/2 4/2 | 5/4 3/2 |
        4/3 3/1 2/2 | 5/2 2/2 7,/2 | 1/6 | r/6""", 77, 74)
    s.chords(1, 'arpeggio', 50)
    s.chords(2, 'fläche', 44, octave=0)
    s.bass(3, 'walzer', 60)
    return s


if __name__ == '__main__':
    os.makedirs(OUT, exist_ok=True)
    stuecke = {'welt1': welt1, 'welt2': welt2, 'welt3': welt3, 'welt4': welt4,
               'welt5': welt5, 'welt6': welt6, 'regenbogen': regenbogen, 'dino': dino,
               'keks': keks, 'kristall': kristall, 'vulkan': vulkan, 'wald': wald,
               'insel': insel, 'baustelle': baustelle, 'riese': riese, 'schlaf': schlaf}
    for name in sys.argv[1:] or stuecke:             # ohne Angabe alle
        stuecke[name]().render(f'{OUT}/{name}.ogg')
