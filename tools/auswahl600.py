"""Waehlt aus den Kandidaten von tools/levelgen7.gd die Levels 501-600 aus.

Aufruf: python3 tools/auswahl600.py kandidaten.gd [--erster=N] roboter1.txt [roboter2.txt ...]
Die Roboter-Ausgaben stammen von --solve ueber die Kandidaten. --erster ist die
Levelnummer, unter der der Roboter Kandidat 0 gespielt hat (Standard 501).
Genommen werden die 100 schwersten Kandidaten, die der Roboter geschafft hat,
jede Maschine mindestens 15-mal, sortiert von leicht nach schwer.
Ergebnis: scripts/levels_600.gd
"""
import json
import re
import sys

MACHINES = ['belt', 'cannon', 'seesaw', 'lift']
WANT = 100
MIN_EACH = 15


def parse(content):
    """Godot-Text (var_to_str) grob in Python-Daten umwandeln."""
    t = re.sub(r'\b(Vector2|Rect2|Color)\(([^)]*)\)', r'[\2]', content)
    return json.loads(t)


def main():
    args = [a for a in sys.argv[1:] if not a.startswith('--')]
    first = 501
    for a in sys.argv[1:]:
        if a.startswith('--erster='):
            first = int(a.split('=', 1)[1])
    txt = open(args[0]).read()
    head, body = txt.split('const ALL := [\n', 1)
    parts = re.split(r'(?m)^\t# (\d+) \(Kandidat (\d+): ([^)]*)\)\n', body)
    entries = {}
    for i in range(1, len(parts), 4):
        cand, note, content = int(parts[i + 1]), parts[i + 2], parts[i + 3]
        content = content.rstrip()
        if content.endswith(']'):
            content = content[:-1].rstrip()
        content = content.rstrip().rstrip(',')
        entries[cand] = (note, content + ',', parse(content))
    ok = {}
    for f in args[1:]:
        for line in open(f):
            m = re.match(r'LOESER ok: Level (\d+) im Versuch (\d+)', line)
            if m and int(m.group(1)) - first in entries:
                ok[int(m.group(1)) - first] = int(m.group(2))

    def score(c):
        lv = entries[c][2]
        hz = len(lv.get('spikes', [])) + len(lv.get('bees', [])) + 2 * len(lv.get('lasers', []))
        hz += len(lv.get('boulders', [])) + len(lv.get('bombs', [])) + len(lv.get('magnets', []))
        return ok[c] * 3 + hz + len(lv['greens']) * 0.5

    def kinds(c):
        return set(x.strip() for x in entries[c][0].split(',')) & set(MACHINES)

    ranked = sorted(ok, key=score)
    pick = ranked[-WANT:]
    # jede Maschine oft genug: fehlende gegen die haeufigste tauschen
    for m in MACHINES:
        while sum(1 for c in pick if m in kinds(c)) < MIN_EACH:
            spare = [c for c in reversed(ranked) if c not in pick and m in kinds(c)]
            counts = {k: sum(1 for c in pick if k in kinds(c)) for k in MACHINES}
            most = max(counts, key=counts.get)
            drop = [c for c in pick if most in kinds(c) and m not in kinds(c)]
            if not spare or not drop:
                break
            pick.remove(min(drop, key=score))
            pick.append(spare[0])
    pick.sort(key=score)
    out = head.rstrip() + '\n\nconst ALL := [\n'
    for i, c in enumerate(pick):
        note, content, _ = entries[c]
        out += '\t# %d (Kandidat %d: %s, Roboter Versuch %d)\n%s\n' % (501 + i, c, note, ok[c], content)
    out += ']\n'
    open('scripts/levels_600.gd', 'w').write(out)
    counts = {k: sum(1 for c in pick if k in kinds(c)) for k in MACHINES}
    print(len(pick), 'Levels geschrieben', counts)


if __name__ == '__main__':
    main()
