"""Schwaecheres Wachstum (0.7 -> 0.45): rote Kugeln werden so verkleinert, dass jede
im gleichen Verhaeltnis zur gruenen Kugel steht wie vorher. Liegende Kugeln
rutschen auf ihre Unterlage nach."""
import sys, math
sys.path.insert(0, ".")
import ballscale as B
G0, G1 = 0.7, 0.45
def fix(d):
    h = d["hero"]["r"].v
    reds = sorted(d["greens"], key=lambda g: g["r"].v)
    stones = [[(v.x, v.y) for v in st] for st in d.get("stones", [])]
    r0 = r1 = h; out = []
    for g in reds:
        old = g["r"].v; f = old / r0
        new = round(f * r1, 1)
        r0 = math.sqrt(r0 * r0 + G0 * old * old); r1 = math.sqrt(r1 * r1 + G1 * new * new)
        p = g["pos"]; dl = old - new
        if dl > 0:
            bottom = p.y + old
            rest = bottom >= B.YF - 3 or any(B.poly_sd((p.x, bottom + 2), st)[0] < 2 for st in stones)
            if rest: p.y += dl
        g["r"].v = new; out.append((old, new))
    # Pruefung: jede Rote kleiner als die gruene Kugel zum Zeitpunkt
    r = h
    for g in reds:
        assert g["r"].v < r - 0.3, (g["r"].v, r)
        r = math.sqrt(r * r + G1 * g["r"].v ** 2)
    return out
for f in ("levels.gd", "levels_hard.gd"):
    p = sys.argv[1] + "/scripts/" + f
    src = open(p, encoding="utf8").read(); new = src; off = 0
    for a, b in B.blocks(src):
        txt = src[a:b]; d, vs, rs = B.parse_block(txt); fix(d)
        nt = B.write_block(txt, vs, rs); new = new[:a + off] + nt + new[b + off:]; off += len(nt) - len(txt)
    open(p, "w", encoding="utf8", newline="").write(new)
print("ok")
