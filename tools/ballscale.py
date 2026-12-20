"""Macht alle Kugeln groesser (Faktor S) und passt die Levels an:
Engstellen zwischen Steinen werden breiter, Kugeln ruecken aus Steinen,
Waenden und voneinander weg. Schreibt die Level-Dateien in place um."""
import re, sys, math, json
S = 1.5          # Kugeln, Stachelkugeln
SB = 1.25        # Felsbrocken
X0, X1, YF, YT = 20, 700, 1240, 120
RX = re.compile(r'Vector2\(\s*(-?[\d.]+)\s*,\s*(-?[\d.]+)\s*\)')
RR = re.compile(r'"r":\s*(-?[\d.]+)')

class P:
    def __init__(s, x, y): s.x, s.y = float(x), float(y); s.x0, s.y0 = s.x, s.y
class R:
    def __init__(s, v): s.v = float(v); s.v0 = s.v

def parse_block(txt):
    vs, rs = [], []
    def vec(a, b):
        p = P(a, b); vs.append(p); return p
    def rr(v):
        r = R(v); rs.append(r); return r
    t = RR.sub(lambda m: f'"r": RR({m.group(1)})', txt)
    t = re.sub(r'(?m)(^|\s)#[^\n]*', '', t).replace(': true', ': True').replace(': false', ': False')
    env = {"Vector2": vec, "RR": rr, "Color": lambda *a: a, "Rect2": lambda *a: a, "FULL": [(20, 300, 680, 940)], "__builtins__": {}}
    d = eval(t.strip().rstrip(','), env)
    return d, vs, rs

def fmt(v):
    return str(int(round(v)))

def write_block(txt, vs, rs):
    it = iter(vs)
    def fv(m):
        p = next(it)
        if abs(p.x - p.x0) < .01 and abs(p.y - p.y0) < .01: return m.group(0)
        return f'Vector2({fmt(p.x)}, {fmt(p.y)})'
    txt = RX.sub(fv, txt)
    it2 = iter(rs)
    def fr(m):
        r = next(it2)
        return m.group(0) if r.v == r.v0 else f'"r": {round(r.v, 1)}'
    return RR.sub(fr, txt)

def blocks(src):
    """Teilt den ALL-Array in Level-Bloecke (Text) auf."""
    i = src.index("const ALL")
    i = src.index("[", i) + 1
    out = []; depth = 0; start = None; k = i
    while k < len(src):
        c = src[k]
        if c == '#':
            k = src.index('\n', k); continue
        if c == '"':
            k = src.index('"', k + 1) + 1; continue
        if c in '{[(':
            if depth == 0: start = k
            depth += 1
        elif c in '}])':
            depth -= 1
            if depth < 0: break
            if depth == 0: out.append((start, k + 1))
        k += 1
    return out

# --- Geometrie
def seg_closest(p, a, b):
    dx, dy = b[0] - a[0], b[1] - a[1]; L = dx * dx + dy * dy
    t = 0 if L == 0 else max(0, min(1, ((p[0] - a[0]) * dx + (p[1] - a[1]) * dy) / L))
    return (a[0] + t * dx, a[1] + t * dy)
def inside(p, poly):
    c = False; n = len(poly)
    for i in range(n):
        a, b = poly[i], poly[(i + 1) % n]
        if (a[1] > p[1]) != (b[1] > p[1]) and p[0] < (b[0] - a[0]) * (p[1] - a[1]) / (b[1] - a[1]) + a[0]: c = not c
    return c
def poly_sd(p, poly):
    """vorzeichenbehafteter Abstand (negativ = innen) und naechster Randpunkt"""
    best = None
    for i in range(len(poly)):
        q = seg_closest(p, poly[i], poly[(i + 1) % len(poly)])
        d = math.dist(p, q)
        if best is None or d < best[0]: best = (d, q)
    return (-best[0] if inside(p, poly) else best[0]), best[1]
def poly_dist(A, B):
    best = (1e9, None, None)
    for p in A:
        for i in range(len(B)):
            q = seg_closest(p, B[i], B[(i + 1) % len(B)]); d = math.dist(p, q)
            if d < best[0]: best = (d, p, q)
    for q in B:
        for i in range(len(A)):
            p = seg_closest(q, A[i], A[(i + 1) % len(A)]); d = math.dist(p, q)
            if d < best[0]: best = (d, p, q)
    return best

def fix_level(d, log):
    stones = [[(v.x, v.y) for v in st] for st in d.get("stones", [])]
    sv = d.get("stones", [])
    # 1) Radien
    balls = []  # (P, R, art)
    h = d["hero"]; h["r"].v *= S; balls.append((h["pos"], h["r"], "hero"))
    for g in d["greens"]: g["r"].v *= S; balls.append((g["pos"], g["r"], "red"))
    for s in d.get("spikes", []): s["r"].v *= S; balls.append((s["pos"], s["r"], "spike"))
    for b in d.get("boulders", []): b["r"].v *= SB; balls.append((b["pos"], b["r"], "boulder"))
    # 2) Engstellen verbreitern: Stein-Stein und Stein-Wand/Boden
    walls = [[(X0 - 50, 0), (X0, 0), (X0, 1400), (X0 - 50, 1400)], [(X1, 0), (X1 + 50, 0), (X1 + 50, 1400), (X1, 1400)], [(0, YF), (800, YF), (800, YF + 50), (0, YF + 50)]]
    for it in range(3):
        cur = [[(v.x, v.y) for v in st] for st in sv]
        for i in range(len(sv)):
            for j in list(range(i + 1, len(sv))) + [-1, -2, -3]:
                B = walls[-j - 1] if j < 0 else cur[j]
                dd, p, q = poly_dist(cur[i], B)
                d0 = None
                # Original-Abstand
                o_i = [(v.x0, v.y0) for v in sv[i]]
                o_j = walls[-j - 1] if j < 0 else [(v.x0, v.y0) for v in sv[j]]
                d0 = poly_dist(o_i, o_j)[0]
                if not (6 < d0 < 140): continue
                want = d0 * S
                if dd >= want - 0.5: continue
                n = ((q[0] - p[0]) / dd, (q[1] - p[1]) / dd)
                delta = want - dd
                share = delta if j < 0 else delta / 2
                for st, sgn, share_ in ((sv[i], -1, share),) + (() if j < 0 else ((sv[j], 1, share),)):
                    pr = [v.x * n[0] + v.y * n[1] for v in st]
                    edge = max(pr) if sgn < 0 else min(pr)
                    if max(pr) - min(pr) >= share_ + 60:
                        # langer Stein: das Ende kuerzen
                        for v, w in zip(st, pr):
                            if abs(w - edge) < 3:
                                v.x += sgn * n[0] * share_; v.y += sgn * n[1] * share_
                    else:
                        # duenner Stein: ganz verschieben, nicht duenner machen
                        for v in st:
                            v.x += sgn * n[0] * share_; v.y += sgn * n[1] * share_
                log.append(f"Engstelle {round(d0)} -> {round(want)}")
    stones = [[(v.x, v.y) for v in st] for st in sv]
    o_stones = [[(v.x0, v.y0) for v in st] for st in sv]
    # 3) Kugeln verschieben
    def clear0(a, b):
        (pa, ra, _), (pb, rb, _) = a, b
        return math.dist((pa.x0, pa.y0), (pb.x0, pb.y0)) - ra.v0 - rb.v0
    pairs = []
    for i in range(len(balls)):
        for j in range(i + 1, len(balls)):
            c0 = clear0(balls[i], balls[j])
            pairs.append((i, j, max(3.0, min(c0, 14.0))))
    sc0 = []
    for p, r, k in balls:
        row = []
        for st in o_stones:
            sd, _ = poly_sd((p.x0, p.y0), st); row.append(max(0.5, min(sd - r.v0, 10.0)))
        sc0.append(row)
    pts = [(la["a"], la["b"], 12) for la in d.get("lasers", [])] + [(t["a"], t["b"], 16) for t in d.get("thorns", [])]
    stat = [(b["pos"], 60) for b in d.get("bees", [])] + [(po["a"], 34) for po in d.get("portals", [])] + [(po["b"], 34) for po in d.get("portals", [])] + [(sp["pos"], 40) for sp in d.get("springs", [])] + [(f["pos"], 30) for f in d.get("fans", [])]
    def relax():
        step = 0
        for step in range(600):
            moved = 0
            for i, j, c in pairs:
                (pa, ra, ka), (pb, rb, kb) = balls[i], balls[j]
                dx, dy = pb.x - pa.x, pb.y - pa.y; dist = math.hypot(dx, dy) or 1e-3
                need = ra.v + rb.v + c
                if dist < need:
                    m = (need - dist) / 2; nx, ny = dx / dist, dy / dist
                    # Kugeln, die nicht gut nach unten koennen: Boden
                    pa.x -= nx * m; pa.y -= ny * m; pb.x += nx * m; pb.y += ny * m; moved += 1
            for bi, (p, r, k) in enumerate(balls):
                for si, st in enumerate(stones):
                    sd, q = poly_sd((p.x, p.y), st)
                    need = r.v + sc0[bi][si]
                    if sd < need:
                        if sd < 0: nx, ny = (q[0] - p.x), (q[1] - p.y)
                        else: nx, ny = (p.x - q[0]), (p.y - q[1])
                        L = math.hypot(nx, ny) or 1
                        if L < 1e-6: nx, ny, L = 0, -1, 1
                        m = need - sd
                        p.x += nx / L * m; p.y += ny / L * m; moved += 1
                for a, b, c in pts:
                    q = seg_closest((p.x, p.y), (a.x, a.y), (b.x, b.y)); dist = math.dist((p.x, p.y), q)
                    if dist < r.v + c:
                        nx, ny = p.x - q[0], p.y - q[1]; L = math.hypot(nx, ny) or 1
                        p.x += nx / L * (r.v + c - dist); p.y += ny / L * (r.v + c - dist); moved += 1
                for s, c in stat:
                    dist = math.dist((p.x, p.y), (s.x, s.y))
                    if dist < r.v + c:
                        nx, ny = p.x - s.x, p.y - s.y; L = math.hypot(nx, ny) or 1
                        p.x += nx / L * (r.v + c - dist); p.y += ny / L * (r.v + c - dist); moved += 1
                p.x = min(max(p.x, X0 + r.v + 1), X1 - r.v - 1)
                p.y = min(max(p.y, YT + r.v + 2), YF - r.v - 1)
            if not moved: break

        return step
    step = relax()
    # 4) Kugeln, die auf einem Stein lagen, muessen weiter darauf liegen: Stein notfalls verlaengern
    for bi, (p, r, k) in enumerate(balls):
        if k == "boulder": continue
        for si, st in enumerate(sv):
            o = o_stones[si]
            sd0, q0 = poly_sd((p.x0, p.y0), o)
            if not (sd0 - r.v0 < 4 and q0[1] > p.y0 + r.v0 * 0.7): continue
            ys = [v.y for v in st]; top = min(ys)
            xs_top = [v.x for v in st if v.y < top + 4]
            if len(xs_top) < 2 or max(ys) - top > 80: continue
            lo, hi = min(xs_top), max(xs_top); m = r.v * 0.5
            for side, need in ((-1, p.x - m), (1, p.x + m)):
                if (side < 0 and lo > need) or (side > 0 and hi < need):
                    edge = lo if side < 0 else hi
                    ex = min(v.x for v in st) if side < 0 else max(v.x for v in st)
                    for v in st:
                        if abs(v.x - ex) < 3: v.x = max(X0, need) if side < 0 else min(X1, need)
                    log.append(f"Stein unter Kugel verlaengert")
            # Kugel wieder genau auf den Stein setzen
            sd, q = poly_sd((p.x, p.y), [(v.x, v.y) for v in st])
    stones = [[(v.x, v.y) for v in st] for st in sv]
    step = relax()
    # Bericht
    res = []
    for p, r, k in balls:
        mv = math.dist((p.x, p.y), (p.x0, p.y0))
        if mv > 30: res.append(f"{k} r{round(r.v0)} {round(mv)}px")
    bad = []
    for i, j, c in pairs:
        (pa, ra, _), (pb, rb, _) = balls[i], balls[j]
        if math.dist((pa.x, pa.y), (pb.x, pb.y)) < ra.v + rb.v + 1: bad.append("Kugeln ueberlappen")
    for bi, (p, r, k) in enumerate(balls):
        for st in stones:
            if poly_sd((p.x, p.y), st)[0] < r.v - 1: bad.append(f"{k} im Stein")
    return res, bad, step

def run(path, first, out):
    src = open(path, encoding="utf8").read()
    bl = blocks(src); new = src; off = 0; rep = {}
    for n, (a, b) in enumerate(bl):
        txt = src[a:b]
        d, vs, rs = parse_block(txt)
        log = []
        res, bad, steps = fix_level(d, log)
        rep[first + n] = dict(eng=log, moved=res, bad=bad, steps=steps)
        nt = write_block(txt, vs, rs)
        new = new[:a + off] + nt + new[b + off:]; off += len(nt) - len(txt)
    open(path, "w", encoding="utf8", newline="").write(new)
    return rep

if __name__ == "__main__":
    rep = {}
    rep.update(run(sys.argv[1] + "/scripts/levels.gd", 1, None))
    rep.update(run(sys.argv[1] + "/scripts/levels_hard.gd", 67, None))
    json.dump(rep, open("report.json", "w"), indent=1, ensure_ascii=False)
    for k, v in rep.items():
        if v["eng"] or v["moved"] or v["bad"]: print(k, v["eng"], v["moved"], v["bad"], v["steps"])
