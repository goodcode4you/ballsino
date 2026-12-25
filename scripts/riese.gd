extends "res://scripts/kulli.gd"
## Riesenkugel: der Endgegner am Ende jeder Welt. Sie traegt eine Krone und
## schlaeft am Anfang. Mit jeder kleinen Kugel, die die gruene frisst, verliert
## sie Luft und schrumpft. Sind alle Kleinen weg, ist sie kleiner als die gruene
## und kann selbst gefressen werden. So sieht man ohne ein Wort, was zu tun ist.
## Dornen, Laser, Bienen und Stachelkugeln machen ihr nichts aus; ihr Koerper
## haelt Laser auf. Eine Bombe laesst ihr zusaetzlich Luft ab.

const Huete := preload("res://scripts/huete.gd")
const SNORE_EVERY := 0.34 # so schnell steigt das Zzz auf

var full := 120.0 # Radius am Anfang
var small := 44.0 # Radius, wenn alle Kleinen gefressen sind
var asleep := true
var crown: Node2D
var _air := 1.0 # 1 = noch ganz voll, 0 = ganz klein
var _hiss := 0.0 # so lange zischt noch Luft heraus
var _puffs: Array = [] # [Ort, Tempo, Alter, Groesse]
var _air_tw: Tween


func _ready() -> void:
	is_giant = true
	skin = "giant"
	radius = full
	super()
	collision_layer = 2 | 4 # Ebene 3 haelt Laser auf
	crown = Huete.new()
	crown.kind = "krone"
	_sprite.add_child(crown)
	face.emote("schlaf", INF)


## Aufwachen: kurz staunen, dann nach der gruenen Kugel schauen.
func wake() -> void:
	if not asleep:
		return
	asleep = false
	face.mood = ""
	face.emote("staunen", 1.0)
	_wobble(0.16)


func emote(m: String, dur: float) -> void:
	if asleep:
		wake()
	super(m, dur)


func launch(vel: Vector2) -> void:
	super(vel)
	_wob_amp = -0.16 # so dick zieht er sich nicht so lang wie eine kleine Kugel


## Luft ablassen: rest = 1 (voll) bis 0 (klein genug zum Fressen).
func deflate(rest: float) -> void:
	rest = clampf(rest, 0.0, 1.0)
	if rest >= _air or eaten:
		return
	_air = rest
	wake()
	_wobble(0.3)
	_hiss = 0.6
	if _air_tw and _air_tw.is_valid():
		_air_tw.kill()
	_air_tw = create_tween()
	_air_tw.tween_property(self, "radius", lerpf(small, full, _air), 0.75).set_trans(Tween.TRANS_CUBIC).set_ease(Tween.EASE_OUT)


func _wobble(amount: float) -> void:
	_wob_amp = amount
	_wob_dir = Vector2.UP
	_wob_t = 0.0


func _process(delta: float) -> void:
	super(delta)
	Portrait.place_crown(crown, radius, full, _sprite.texture.get_width() / 128.0)
	crown.rotation = 0.05 * sin(_t * 1.7) + clampf(linear_velocity.x * 0.0004, -0.2, 0.2)
	if _hiss > 0.0:
		_hiss -= delta
		for side in [-1.0, 1.0]:
			_puffs.append([Vector2(side * radius * 0.8, -radius * 0.45), Vector2(side * randf_range(120, 260), randf_range(-170, -30)), 0.0, randf_range(8, 17)])
	for p in _puffs:
		p[0] += p[1] * delta
		p[1] *= 1.0 - 2.5 * delta
		p[2] += delta
	_puffs = _puffs.filter(func(p: Array) -> bool: return p[2] < 0.7)


func _draw() -> void:
	super()
	# Zzz und Luftwoelkchen bleiben aufrecht, auch wenn die Kugel rollt
	draw_set_transform(Vector2.ZERO, -rotation, Vector2.ONE)
	if asleep and not eaten:
		Portrait.draw_snore(self, Vector2(radius * 0.62, -radius * 0.95), radius / 110.0, _t)
	for p in _puffs:
		var f: float = p[2] / 0.7
		draw_circle(p[0], p[3] * (0.7 + f), Color(1, 1, 1, 0.75 * (1.0 - f)))
	draw_set_transform(Vector2.ZERO, 0.0, Vector2.ONE)


## Riesenkugel als Bild fuer Knoepfe und Weltenbilder (ohne Physik).
class Portrait extends Node2D:
	var r := 50.0
	var _t := randf() * TAU

	func _ready() -> void:
		var spr := Sprite2D.new()
		spr.texture = SKINS["giant"]
		var k := spr.texture.get_width() / 128.0
		spr.scale = Vector2.ONE * r * 2.0 / spr.texture.get_width()
		add_child(spr)
		var f := Gesicht.new()
		f.skin = "red"
		f.scale = Vector2.ONE * k
		f.emote("schlaf", INF)
		spr.add_child(f)
		var c := Huete.new()
		c.kind = "krone"
		place_crown(c, r, r, k)
		spr.add_child(c)

	func _process(delta: float) -> void:
		_t += delta
		queue_redraw()

	func _draw() -> void:
		draw_snore(self, Vector2(r * 0.85, -r * 0.55), maxf(r / 110.0, 0.62), _t)

	## Die Krone bleibt gleich gross, waehrend die Kugel schrumpft: Sie wird ihr zu
	## gross und rutscht ihr immer tiefer ins Gesicht.
	static func place_crown(c: Node2D, r: float, r_full: float, k: float) -> void:
		var s := clampf(0.72 * r_full / r, 0.72, 1.35)
		var base := -sqrt(maxf(62.0 * 62.0 - pow(34.0 * s, 2.0), 0.0)) + 2.0
		c.scale = Vector2.ONE * s * k
		c.position = Vector2(0, (base + 50.0 * s) * k)

	static func draw_snore(ci: CanvasItem, from: Vector2, size: float, t: float) -> void:
		for i in 3:
			var f := fposmod(t * SNORE_EVERY + i / 3.0, 1.0)
			var at := from + Vector2(34.0 * f + 9.0 * sin(f * 7.0), -78.0 * f) * size
			var s := (12.0 + 17.0 * f) * size
			var a := sin(f * PI)
			var z := PackedVector2Array([at, at + Vector2(s, 0), at + Vector2(0, s), at + Vector2(s, s)])
			ci.draw_polyline(z, Color(0.2, 0.15, 0.4, a * 0.55), (5.0 + 3.0 * f) * size + 3.0, true)
			ci.draw_polyline(z, Color(1, 1, 1, a), (3.0 + 3.0 * f) * size, true)
