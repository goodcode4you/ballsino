extends RefCounted
## Loesbarkeits-Roboter (nur fuer Tests, nicht im Spiel sichtbar).
## Spielt Level mit zufaelligen, aber sinnvollen Grabwegen durch: Er graebt
## Kanaele von der gruenen Kugel zur kleinsten essbaren roten Kugel, kippt das
## Handy in Richtung Ziel und wartet. Schafft er ein Level in keinem Versuch,
## wird es gemeldet und muss von Hand geprueft werden.
## Aufruf: --headless --fixed-fps 60 -- --solve=versuche:von:bis[:sekunden]

const DECIDE_EVERY := 0.5 # Sekunden zwischen zwei Entscheidungen

var main: Node
var rng := RandomNumberGenerator.new()
const CELL := 16
var astar := AStarGrid2D.new()
var _static_solid := {} # Zellen in Steinen, pro Level einmal
var _margin := 30.0
var _ahead := 10
var _last_pos := Vector2.ZERO
var _last_count := 0
var _stuck := 0
var _shots := OS.get_environment("LOESER_SHOTS")
var _check := OS.get_environment("LOESER_CHECK") != "" # Fehlersuche: Auffaelligkeiten melden
var _worst_ms := 0.0
var _in_stone := 0
var _jump := {}


func _init(m: Node) -> void:
	main = m


func run(attempts: int, from: int, to: int, seconds: float) -> void:
	var failed: Array = []
	to = mini(to, main.ALL_LEVELS.size())
	for i in range(from, to):
		var won_at := -1
		var lost_by := {}
		if _check:
			print("CHECK start Level ", i + 1)
			main.test_resets = 0
			_worst_ms = 0.0
			_in_stone = 0
		for a in attempts:
			rng.seed = hash([i, a])
			var res: String = await _attempt(i, seconds, a)
			if res == "won":
				won_at = a
				break
			lost_by[res] = lost_by.get(res, 0) + 1
			if _check:
				var where: Vector2 = main.hero.global_position if is_instance_valid(main.hero) else Vector2.ZERO
				print("CHECK Versuch ", a + 1, " ", res, " bei ", where.round(), ", noch ", main.greens.size(), " rote")
		if _check and (main.test_resets > 0 or _worst_ms > 40.0 or _in_stone > 0):
			print("CHECK Level ", i + 1, " rausgefallen=", main.test_resets, " im_stein=", _in_stone, " langsamster_tick_ms=", snappedf(_worst_ms, 0.1))
		if won_at >= 0:
			print("LOESER ok: Level ", i + 1, " im Versuch ", won_at + 1)
		else:
			failed.append(i + 1)
			print("LOESER NICHT: Level ", i + 1, " ", lost_by)
	main._test_tilt = 0.0
	print("LOESER fertig, nicht geschafft: ", failed.size(), " ", failed)


## Ein Versuch: "won", "lost" (gefressen oder Gefahr) oder "zeit".
func _attempt(index: int, seconds: float, nr: int) -> String:
	main._load_level(index)
	main.test_loss = ""
	main._test_tilt = 0.0001 # neutral, aber Sensoren ignorieren
	var tree: SceneTree = main.get_tree()
	var tps: int = Engine.physics_ticks_per_second
	var ticks := int(seconds * tps)
	var next_decide := int(0.3 * tps)
	# Erster Versuch moeglichst geradlinig, spaetere wilder
	var wild := clampf(nr / 6.0, 0.0, 1.0)
	var digging: Array = [] # noch zu grabende Punkte, einer pro Tick
	_prepare_grid()
	_margin = rng.randf_range(18.0, 60.0)
	_last_pos = Vector2(-999, -999)
	_last_count = -1
	_stuck = 0
	_ahead = rng.randi_range(6, 18)
	var t_prev := Time.get_ticks_usec()
	for t in ticks:
		await tree.physics_frame
		if _check:
			var now := Time.get_ticks_usec()
			if t > 5:
				_worst_ms = maxf(_worst_ms, (now - t_prev) / 1000.0)
			t_prev = now
			if t % 20 == 0:
				_check_stones()
			for k in main.kullis:
				if is_instance_valid(k) and not k.eaten:
					var lp = _jump.get(k, k.global_position)
					if lp.distance_to(k.global_position) > 150.0:
						print("TEST Sprung Level ", index + 1, " t=", t, " von ", lp.round(), " nach ", k.global_position.round(), " v=", k.linear_velocity.round(), " r=", k.radius)
					_jump[k] = k.global_position
		if main.level_done:
			return "won" if main.greens.is_empty() else (main.test_loss if main.test_loss != "" else "lost")
		var hero = main.hero
		if hero == null or not is_instance_valid(hero) or hero.eaten:
			return main.test_loss if main.test_loss != "" else "lost"
		if _shots != "" and t % 30 == 0:
			main.get_viewport().get_texture().get_image().save_jpg("%s/l%d_a%d_t%03d.jpg" % [_shots, index + 1, nr, t / 30])
		if not digging.is_empty():
			var p: Array = digging[0]
			if _laser_unsafe(p[1], hero.radius):
				continue # warten, bis der Laser lange genug aus ist
			digging.pop_front()
			main._dig(p[0], p[1])
			continue
		if t < next_decide:
			continue
		next_decide = t + int(DECIDE_EVERY * tps * rng.randf_range(0.7, 1.4))
		# Noch in Bewegung: abwarten, ausser es dauert zu lange
		if hero.linear_velocity.length() > 90.0 and rng.randf() < 0.8:
			continue
		# Fortschritt? Sonst ein Sonderzug (Felsen loesen, Portal, Trampolin ...)
		var moved: bool = hero.global_position.distance_to(_last_pos) > 24.0 or main.greens.size() != _last_count
		_last_pos = hero.global_position
		_last_count = main.greens.size()
		_stuck = 0 if moved else _stuck + 1
		if _stuck >= 2 and rng.randf() < 0.7:
			_stuck = 0
			var sp_plan := _special_move(index, hero)
			if not sp_plan.is_empty():
				digging = sp_plan
				continue
		var open_sw: Array = main._switches.filter(func(x): return not x.pressed)
		if not open_sw.is_empty() and rng.randf() < 0.3:
			var fake := Node2D.new()
			fake.global_position = open_sw[rng.randi() % open_sw.size()].global_position + Vector2(0, -30)
			digging = _plan_astar(hero, fake, wild, true)
			fake.free()
			if not digging.is_empty():
				continue
		var target = _pick_target(hero, wild)
		if target == null:
			continue
		var from: Vector2 = hero.global_position
		var to: Vector2 = target.global_position
		# Kippen in Zielrichtung (manchmal gar nicht oder umgekehrt)
		var dx := to.x - from.x
		var tilt := clampf(dx / 300.0, -0.9, 0.9)
		if rng.randf() < 0.25 * wild:
			tilt = rng.randf_range(-0.9, 0.9)
		main._test_tilt = tilt if absf(tilt) > 0.05 else 0.0001
		# Ziel liegt hoeher: ganzen Kanal graben, damit es herunterrollen kann
		digging = _plan_astar(hero, target, wild, to.y < from.y - 30.0)
		if digging.is_empty():
			digging = _plan_path(from, to, hero.radius, wild)
		# Dem gegrabenen Weg nachkippen: zum ersten Wegpunkt, der seitlich
		# deutlich vom Ball weg liegt (der Weg kann anders herum fuehren als das Ziel)
		var above := to.y < from.y - 30.0
		if above and rng.randf() < 0.7:
			# Ziel liegt hoeher: zum eigenen Ball hin kippen, damit es herunterrollt
			var t3 := clampf((from.x - to.x) / 200.0, -0.9, 0.9)
			if absf(t3) < 0.3:
				t3 = 0.5 if rng.randf() < 0.5 else -0.5
			main._test_tilt = t3
			digging = digging if not digging.is_empty() else []
		for st in ([] if above else digging):
			var wp: Vector2 = st[1]
			if absf(wp.x - from.x) > 50.0:
				var t2 := clampf((wp.x - from.x) / 200.0, -0.9, 0.9)
				main._test_tilt = t2 if absf(t2) > 0.05 else 0.0001
				break
	return "zeit"


## Kleinste essbare rote Kugel, mit etwas Zufall; sonst die kleinste.
func _pick_target(hero, wild: float):
	var best = null
	var best_score := INF
	for g in main.greens:
		if not is_instance_valid(g) or g.eaten:
			continue
		var edible: bool = g.radius < hero.size()
		var score: float = g.radius * 4.0 + g.global_position.distance_to(hero.global_position) * 0.5
		if not edible:
			score += 10000.0
		score += rng.randf_range(0.0, 400.0) * wild
		if edible and rng.randf() < 0.25 * wild:
			score -= 5000.0 # ganz zufaellige essbare Kugel
		if score < best_score:
			best_score = score
			best = g
	return best


## Weg als Liste von Grabstrichen: direkt oder ueber einen Zwischenpunkt.
func _plan_path(from: Vector2, to: Vector2, radius: float, wild: float) -> Array:
	var pts: Array = [from]
	var mode := rng.randf()
	if mode < 0.35 * (1.0 - wild * 0.5):
		pass # gerade
	elif mode < 0.7:
		# erst senkrecht, dann waagrecht oder umgekehrt
		if rng.randf() < 0.5:
			pts.append(Vector2(from.x, to.y))
		else:
			pts.append(Vector2(to.x, from.y))
	else:
		var mid := from.lerp(to, rng.randf_range(0.3, 0.7))
		mid += Vector2(rng.randf_range(-1, 1), rng.randf_range(-0.4, 0.4)) * (80.0 + 200.0 * wild)
		pts.append(mid)
	pts.append(to)
	var strokes: Array = []
	var step := maxf(radius * 0.6, 14.0)
	for k in range(pts.size() - 1):
		var a: Vector2 = pts[k]
		var b: Vector2 = pts[k + 1]
		var n := maxi(1, int(a.distance_to(b) / step))
		for s in n:
			strokes.append([a.lerp(b, s / float(n)), a.lerp(b, (s + 1) / float(n))])
	# Breiter graben: ein paar Striche seitlich versetzt
	if rng.randf() < 0.5:
		var off := Vector2(rng.randf_range(-1, 1), 0).normalized() * radius * 0.7
		var extra: Array = []
		for st in strokes:
			extra.append([st[0] + off, st[1] + off])
		strokes += extra
	return strokes


# ------------------------------------------------------------ Wegsuche

## Steckt eine Kugel mit ihrer Mitte in einem Stein? Dann ist sie durchgerutscht.
func _check_stones() -> void:
	for k in main.kullis:
		if not is_instance_valid(k) or k.eaten:
			continue
		for poly in main._stones:
			if Geometry2D.is_point_in_polygon(k.global_position, poly):
				_in_stone += 1
				return


func _prepare_grid() -> void:
	astar.region = Rect2i(0, 0, int(main.FIELD.x / CELL), int(main.FIELD.y / CELL))
	astar.cell_size = Vector2(CELL, CELL)
	astar.diagonal_mode = AStarGrid2D.DIAGONAL_MODE_ONLY_IF_NO_OBSTACLES
	astar.default_compute_heuristic = AStarGrid2D.HEURISTIC_EUCLIDEAN
	astar.update()
	_static_solid.clear()
	# Waende und Boden, sonst fuehrt der Weg um ein breites Brett durch die Wand
	for cy in astar.region.size.y:
		for cx in astar.region.size.x:
			var x := (cx + 0.5) * CELL
			if x < main.WALL or x > main.FIELD.x - main.WALL or (cy + 0.5) * CELL > main.FLOOR_Y:
				_static_solid[Vector2i(cx, cy)] = true
	for poly in main._stones + main._ice:
		var r: Rect2 = Rect2(poly[0], Vector2.ZERO)
		for v in poly:
			r = r.expand(v)
		for cy in range(int(r.position.y / CELL), int(r.end.y / CELL) + 1):
			for cx in range(int(r.position.x / CELL), int(r.end.x / CELL) + 1):
				var c := Vector2(cx + 0.5, cy + 0.5) * CELL
				if Geometry2D.is_point_in_polygon(c, poly):
					_static_solid[Vector2i(cx, cy)] = true


func _cell(p: Vector2) -> Vector2i:
	return Vector2i(clampi(int(p.x / CELL), 0, astar.region.size.x - 1), clampi(int(p.y / CELL), 0, astar.region.size.y - 1))


func _mark(center: Vector2, radius: float, weight: float, block_r := 0.0) -> void:
	var c0 := _cell(center - Vector2(radius, radius))
	var c1 := _cell(center + Vector2(radius, radius))
	for cy in range(c0.y, c1.y + 1):
		for cx in range(c0.x, c1.x + 1):
			var cc := Vector2i(cx, cy)
			var d := (Vector2(cx + 0.5, cy + 0.5) * CELL).distance_to(center)
			if d < block_r:
				astar.set_point_solid(cc, true)
			elif d < radius:
				astar.set_point_weight_scale(cc, astar.get_point_weight_scale(cc) + weight)


func _mark_segment(a: Vector2, b: Vector2, radius: float, weight: float, block_r: float) -> void:
	var n := maxi(1, int(a.distance_to(b) / (CELL * 0.5)))
	for i in n + 1:
		_mark(a.lerp(b, i / float(n)), radius, weight / 3.0, block_r)


func _plan_astar(hero, target, wild: float, full := false) -> Array:
	var hr: float = hero.radius
	astar.fill_solid_region(astar.region, false)
	astar.fill_weight_scale_region(astar.region, 1.0)
	for c in _static_solid:
		astar.set_point_solid(c, true)
	for bw in main._bricks:
		if is_instance_valid(bw):
			var r: Rect2 = bw.rect
			for cy in range(int(r.position.y / CELL), int(r.end.y / CELL) + 1):
				for cx in range(int(r.position.x / CELL), int(r.end.x / CELL) + 1):
					if astar.is_in_boundsv(Vector2i(cx, cy)):
						astar.set_point_solid(Vector2i(cx, cy), true)
	for sch in main._switches:
		if is_instance_valid(sch.door) and sch.door.opening <= 0.0:
			var r: Rect2 = sch.door.rect
			for cy in range(int(r.position.y / CELL), int(r.end.y / CELL) + 1):
				for cx in range(int(r.position.x / CELL), int(r.end.x / CELL) + 1):
					if astar.is_in_boundsv(Vector2i(cx, cy)):
						astar.set_point_solid(Vector2i(cx, cy), true)
	# Sand kostet etwas (Graben), Gefahren viel
	var kn = main.knete
	for cy in astar.region.size.y:
		for cx in astar.region.size.x:
			var gx := int((cx + 0.5) * CELL / kn.CELL)
			var gy := int((cy + 0.5) * CELL / kn.CELL)
			if gx < kn.cols and gy < kn.rows and kn.solid[gy * kn.cols + gx] == 1:
				astar.set_point_weight_scale(Vector2i(cx, cy), 1.6 + rng.randf() * wild)
	var m := _margin
	for sp in main._spikes:
		if is_instance_valid(sp):
			_mark(sp.global_position, hr + sp.radius + m + 40.0, 60.0, hr + sp.radius + 6.0)
	for tn in main._thorns:
		_mark_segment(tn.a, tn.b, hr + m + 20.0, 60.0, hr + 10.0)
	for l in main._lasers:
		var blinking: bool = l.on_time > 0.0 and l.off_time > 0.0
		_mark_segment(l.a, l.end, hr + m, 30.0 if blinking else 80.0, 0.0 if blinking else hr * 0.9 + 4.0)
	for be in main._bees:
		if is_instance_valid(be):
			_mark(be.global_position, hr + m + 90.0, 40.0, hr + 30.0)
	for bm in main._bombs:
		if is_instance_valid(bm):
			_mark(bm.global_position, 175.0 + hr * 0.3, 15.0, 0.0)
	for g in main.greens:
		if is_instance_valid(g) and not g.eaten and g != target and g.radius >= hero.size():
			if not (g is Node2D):
				continue
			_mark(g.global_position, hr + g.radius + m + 30.0, 60.0, hr + g.radius + 4.0)
	for fh in main._floor_holes:
		_mark_segment(Vector2(fh[0] - fh[1] * 0.5, main.FLOOR_Y), Vector2(fh[0] + fh[1] * 0.5, main.FLOOR_Y), fh[1] * 0.5 + hr, 80.0, fh[1] * 0.5)
	var a := _cell(hero.global_position)
	var b := _cell(target.global_position)
	astar.set_point_solid(a, false)
	astar.set_point_solid(b, false)
	var path: PackedVector2Array = astar.get_point_path(a, b, true)
	if path.size() < 2:
		return []
	var strokes: Array = []
	var prev: Vector2 = hero.global_position
	var count := path.size() if full else mini(path.size(), _ahead + 1)
	for i in range(1, count):
		var p: Vector2 = path[i] + Vector2(CELL, CELL) * 0.5
		strokes.append([prev, p])
		prev = p
	return strokes


## Ein Grabstrich in den blinkenden Laser hinein nur, wenn er noch lange aus bleibt.
func _laser_unsafe(p: Vector2, hr: float) -> bool:
	for l in main._lasers:
		if not (l.on_time > 0.0 and l.off_time > 0.0):
			continue
		if Geometry2D.get_closest_point_to_segment(p, l.a, l.end).distance_to(p) > hr + 40.0:
			continue
		var cyc: float = l.on_time + l.off_time
		var ph := fmod(l.t, cyc)
		if ph < l.on_time or cyc - ph < 0.7:
			return true
	return false


## Sonderzug, wenn es nicht weitergeht: Felsen in einen Laser rollen lassen,
## zu einem Portal, Trampolin, Ventilator oder einer Blase graben, eine Bombe loesen.
func _special_move(index: int, hero) -> Array:
	var data: Dictionary = main.ALL_LEVELS[index]
	var opts: Array = []
	for bd in main._boulders:
		if is_instance_valid(bd):
			for l in main._lasers:
				var q: Vector2 = Geometry2D.get_closest_point_to_segment(bd.global_position, l.a, l.b)
				opts.append(["fels", bd.global_position, q + Vector2(rng.randf_range(-60, 60), -10)])
			opts.append(["fels", bd.global_position, bd.global_position + Vector2(rng.randf_range(-150, 150), 200)])
	for bm in main._bombs:
		if is_instance_valid(bm):
			opts.append(["bombe", bm.global_position, bm.global_position + Vector2(rng.randf_range(-120, 120), 220)])
	for po in data.get("portals", []):
		opts.append(["ziel", hero.global_position, Vector2(po["a"])])
	for sp in data.get("springs", []):
		opts.append(["ziel", hero.global_position, Vector2(sp["pos"]) + Vector2(0, -30)])
	for fa in data.get("fans", []):
		opts.append(["ziel", hero.global_position, Vector2(fa["pos"]) + Vector2(0, -40)])
	for bu in main._bubbles:
		if is_instance_valid(bu):
			opts.append(["ziel", hero.global_position, bu.global_position])
	for sch in main._switches:
		if not sch.pressed:
			# Schalter zaehlt doppelt: ohne ihn geht es oft nicht weiter
			opts.append(["ziel", hero.global_position, sch.global_position + Vector2(0, -30)])
			opts.append(["ziel", hero.global_position, sch.global_position + Vector2(0, -30)])
	if opts.is_empty():
		# zufaelliger Strich in der Naehe als letzter Ausweg
		var h: Vector2 = hero.global_position
		return _plan_path(h, h + Vector2(rng.randf_range(-250, 250), rng.randf_range(0, 250)), hero.radius, 1.0)
	var o: Array = opts[rng.randi() % opts.size()]
	if o[0] == "ziel":
		var fake := Node2D.new()
		fake.global_position = o[2]
		var plan := _plan_astar(hero, fake, 0.5, true)
		fake.free()
		return plan
	# Objekt freilegen: Kanal vom Objekt zum Ziel graben
	return _plan_path(o[1], o[2], 40.0, 0.0)
