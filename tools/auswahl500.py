"""Waehlt aus den Kandidaten von tools/levelgen6.gd die Levels 401-500 aus.

Aufruf: python3 tools/auswahl500.py kandidaten.gd roboter1.txt [roboter2.txt ...]
Die Roboter-Ausgaben stammen von --solve ueber die Kandidaten (Level 401 = Kandidat 0).
Genommen werden die 100 schwersten Kandidaten, die der Roboter geschafft hat,
sortiert von leicht nach schwer. Ergebnis: scripts/levels_500.gd
"""
import re
import sys


def main():
    txt = open(sys.argv[1]).read()
    head, body = txt.split('const ALL := [\n', 1)
    parts = re.split(r'(?m)^\t# (\d+) \(Kandidat (\d+): ([^)]*)\)\n', body)
    entries = {}
    for i in range(1, len(parts), 4):
        num, cand, note, content = int(parts[i]), int(parts[i + 1]), parts[i + 2], parts[i + 3]
        content = content.rstrip()
        if content.endswith(']'):
            content = content[:-1].rstrip()
        entries[num] = (cand, note, content.rstrip().rstrip(',') + ',')
    ok = {}
    for f in sys.argv[2:]:
        for line in open(f):
            m = re.match(r'LOESER ok: Level (\d+) im Versuch (\d+)', line)
            if m:
                ok[int(m.group(1))] = int(m.group(2))

    def score(n):
        c = entries[n][2]
        hazards = c.count('"pos"') + c.count('"a":') * 2 + c.count('"door"') * 2 + c.count('Rect2(')
        return ok[n] * 3 + hazards + c.count('"r":') * 0.5

    pick = sorted(ok, key=score)[-100:]
    pick.sort(key=score)
    out = head.rstrip() + '\n\nconst ALL := [\n'
    for i, n in enumerate(pick):
        cand, note, c = entries[n]
        out += '\t# %d (Kandidat %d: %s, Roboter Versuch %d)\n%s\n' % (401 + i, cand, note, ok[n], c)
    out += ']\n'
    open('scripts/levels_500.gd', 'w').write(out)
    print(len(pick), 'Levels geschrieben')


if __name__ == '__main__':
    main()
