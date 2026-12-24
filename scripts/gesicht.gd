extends Node2D
## Gesicht einer Kugel: Augen, Mund, Backen und Augenbrauen werden gezeichnet,
## damit die Kugel schauen, blinzeln, mampfen, staunen und Angst haben kann.
## Koordinaten wie im Kugelbild (128 x 128, Mitte = 0,0); als Kind des Sprites
## verformt sich das Gesicht mit der Kugel mit.
##
## Stimmungen, die eine Weile dauern (emote): mampf, juhu, staunen, schwindlig.
## Dauerhafte Zustaende setzt das Spiel jedes Bild: look, scared, angry.

const EYES := [Vector2(-25, -11), Vector2(25, -11)]
const INK := Color(0.26, 0.06, 0.05)
const MOUTH := Color(0.47, 0.07, 0.09)
const TONGUE := Color(1.0, 0.5, 0.55)
const LOOKS := {
	"red": {"iris": Color(0.66, 0.14, 0.08), "rim": Color(0.6, 0.1, 0.07)},
	"green": {"iris": Color(0.3, 0.6, 0.12), "rim": Color(0.27, 0.46, 0.08)},
}
## Was wichtiger ist, verdraengt Unwichtigeres
const PRIORITY := {"": 0, "staunen": 1, "schwindlig": 2, "juhu": 3, "mampf": 4}
## Nur im Schlafbild (schlaf.gd): "schlaf" und "traum" (laechelt im Schlaf)

var skin := "red"
var look := Vector2.ZERO # Blickrichtung, Laenge 0..1
var scared := false
var angry := false
var mood := ""
var _mood_left := 0.0
var then := "" # Stimmung danach, bleibt dann
var _t := 0.0
var _blink_in := 1.0
var _blink := 0.0
var _look := Vector2.ZERO


func _ready() -> void:
	_t = randf() * 10.0
	_blink_in = randf_range(0.5, 4.0)


func emote(m: String, dur: float) -> void:
	if _mood_left > 0.0 and PRIORITY.get(m, 0) < PRIORITY.get(mood, 0):
		return
	mood = m
	_mood_left = dur


func _process(delta: float) -> void:
	_t += delta
	if _mood_left > 0.0:
		_mood_left -= delta
		if _mood_left <= 0.0:
			mood = then
			if then != "":
				_mood_left = INF
	_blink_in -= delta
	if _blink_in <= 0.0:
		_blink = 0.14
		_blink_in = randf_range(2.0, 5.5) if not scared else randf_range(0.8, 2.0)
	_blink = maxf(0.0, _blink - delta)
	_look = _look.lerp(look.limit_length(1.0), minf(1.0, delta * 7.0))
	queue_redraw()


func _draw() -> void:
	var m := mood
	if m == "" and scared:
		m = "angst"
	var cheeks := 0.5
	match m:
		"mampf":
			_happy_eyes()
			_chewing_mouth()
			cheeks = 0.85
		"juhu":
			_happy_eyes()
			_big_smile()
			cheeks = 0.85
		"schwindlig":
			_spiral_eyes()
			_wavy_mouth(9.0, 2.2)
		"staunen":
			_open_eyes(1.12, 0.75, Vector2.ZERO)
			_o_mouth(5.5, 7.0)
		"schlaf":
			_closed_eyes()
			var br := 0.5 + 0.5 * sin(_t * 1.5)
			_o_mouth(4.0 + 1.5 * br, 3.0 + 3.0 * br)
			cheeks = 0.75
		"traum":
			_closed_eyes()
			draw_arc(Vector2(0, 5), 11.0, PI * 0.12, PI * 0.88, 14, INK, 3.6, true)
			cheeks = 0.95
		"angst":
			if _blink > 0.0:
				_closed_eyes()
			else:
				_open_eyes(1.12, 0.62, _look)
			_worried_brows()
			_wavy_mouth(7.5, 1.6)
			_sweat_drop()
		_:
			if _blink > 0.0:
				_closed_eyes()
			else:
				_open_eyes(1.0, 1.0, _look)
			if angry:
				_angry_brows()
				_hungry_mouth()
			else:
				draw_arc(Vector2(0, 5), 11.0, PI * 0.15, PI * 0.85, 14, INK, 3.6, true)
	for side in [-1.0, 1.0]:
		_ellipse(Vector2(side * 38.0, 12.0), 9.0, 6.0, Color(1.0, 0.45, 0.55, cheeks))


# --- Augen -------------------------------------------------------------------

func _open_eyes(size: float, pupil: float, dir: Vector2) -> void:
	size *= 1.16 # so gross wie die gemalten Augen
	var lk: Dictionary = LOOKS.get(skin, LOOKS["red"])
	for e in EYES:
		draw_circle(e, 14.5 * size, lk["rim"])
		draw_circle(e, 13.0 * size, Color(1, 1, 1))
		var p: Vector2 = e + dir * 3.4 * size
		draw_circle(p, 9.4 * size, lk["iris"])
		draw_circle(p, 9.4 * size * 0.62, (lk["iris"] as Color).darkened(0.25))
		draw_circle(p, 5.6 * size * pupil, Color(0.06, 0.03, 0.03))
		draw_circle(p + Vector2(-3.2, -3.4) * size, 2.8 * size, Color(1, 1, 1, 0.95))
		draw_circle(p + Vector2(3.0, 2.6) * size, 1.3 * size, Color(1, 1, 1, 0.85))


func _closed_eyes() -> void:
	for e in EYES:
		draw_arc(e + Vector2(0, -5), 10.0, PI * 0.2, PI * 0.8, 10, INK, 3.4, true)


func _happy_eyes() -> void:
	for e in EYES:
		draw_arc(e + Vector2(0, 6), 10.0, PI * 1.2, PI * 1.8, 10, INK, 3.8, true)


func _spiral_eyes() -> void:
	for i in EYES.size():
		var e: Vector2 = EYES[i]
		draw_circle(e, 16.0, Color(1, 1, 1))
		var pts := PackedVector2Array()
		var turn := _t * 9.0 * (1.0 if i == 0 else -1.0)
		for k in 26:
			var a := k * 0.55 + turn
			pts.append(e + Vector2(cos(a), sin(a)) * (1.0 + k * 0.55))
		draw_polyline(pts, INK, 2.4, true)


# --- Brauen und Schweiss -----------------------------------------------------

func _angry_brows() -> void:
	for side in [-1.0, 1.0]:
		draw_line(Vector2(side * 36.0, -35.0), Vector2(side * 12.0, -26.0), INK, 7.0, true)
		draw_circle(Vector2(side * 36.0, -35.0), 3.5, INK)
		draw_circle(Vector2(side * 12.0, -26.0), 3.5, INK)


func _worried_brows() -> void:
	for side in [-1.0, 1.0]:
		draw_line(Vector2(side * 35.0, -27.0), Vector2(side * 13.0, -35.0), INK, 5.0, true)
		draw_circle(Vector2(side * 35.0, -27.0), 2.5, INK)
		draw_circle(Vector2(side * 13.0, -35.0), 2.5, INK)


func _sweat_drop() -> void:
	var c := Vector2(44, -36 + sin(_t * 5.0) * 1.5)
	var pts := PackedVector2Array([c + Vector2(0, -11)])
	for k in 13:
		var a := PI * k / 12.0
		pts.append(c + Vector2(cos(a) * 6.0, sin(a) * 6.0))
	draw_colored_polygon(pts, Color(0.62, 0.86, 1.0))
	draw_polyline(pts + PackedVector2Array([pts[0]]), Color(0.3, 0.55, 0.85), 1.6, true)
	draw_circle(c + Vector2(-2.0, -1.0), 1.8, Color(1, 1, 1, 0.9))


# --- Muender -----------------------------------------------------------------

func _chewing_mouth() -> void:
	var ry := 4.0 + 7.0 * absf(sin(_t * 15.0))
	_ellipse(Vector2(0, 13), 11.0, ry, MOUTH)
	_ellipse(Vector2(0, 13 + ry * 0.45), 6.5, ry * 0.45, TONGUE)


func _big_smile() -> void:
	var pts := PackedVector2Array()
	for k in 15:
		var a := PI * k / 14.0
		pts.append(Vector2(cos(a) * 14.0, 6.0 + sin(a) * 13.0))
	draw_colored_polygon(pts, MOUTH)
	_ellipse(Vector2(0, 14.5), 7.5, 4.0, TONGUE)


func _o_mouth(rx: float, ry: float) -> void:
	_ellipse(Vector2(0, 15), rx, ry, MOUTH)


func _wavy_mouth(half: float, amp: float) -> void:
	var pts := PackedVector2Array()
	for k in 13:
		var x := lerpf(-half, half, k / 12.0)
		pts.append(Vector2(x, 15.0 + sin(k / 12.0 * TAU * 1.5 + _t * 4.0) * amp))
	draw_polyline(pts, INK, 3.0, true)


func _hungry_mouth() -> void:
	# breites Grinsen mit zwei Zaehnchen, die Zunge leckt hin und her
	var pts := PackedVector2Array()
	for k in 15:
		var a := PI * k / 14.0
		pts.append(Vector2(cos(a) * 15.0, 8.0 + sin(a) * 9.0))
	draw_colored_polygon(pts, MOUTH)
	draw_colored_polygon(PackedVector2Array([Vector2(-9, 8), Vector2(-4, 8), Vector2(-6.5, 13)]), Color(1, 1, 1))
	draw_colored_polygon(PackedVector2Array([Vector2(4, 8), Vector2(9, 8), Vector2(6.5, 13)]), Color(1, 1, 1))
	_ellipse(Vector2(sin(_t * 3.0) * 4.0, 15.0), 5.5, 2.8, TONGUE)


func _ellipse(c: Vector2, rx: float, ry: float, col: Color) -> void:
	var pts := PackedVector2Array()
	for k in 20:
		var a := TAU * k / 20.0
		pts.append(c + Vector2(cos(a) * rx, sin(a) * ry))
	draw_colored_polygon(pts, col)
