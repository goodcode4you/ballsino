extends Control
## Verkleinertes Bild eines eigenen Levels, gebaut aus den echten Spielfiguren
## (angehalten und ohne Physik). Fuer die Liste der eigenen Levels und als
## Zeichenflaeche im Editor. "view" ist der gezeigte Ausschnitt des Spielfelds.

const Elemente := preload("res://scripts/elemente.gd")
const Maschinen := preload("res://scripts/maschinen.gd")
const Kulli := preload("res://scripts/kulli.gd")
const Gesicht := preload("res://scripts/gesicht.gd")
const FIELD := Vector2(720, 1280)

var main # Hauptszene: Welten, Steine, Laser, Bienen
var view := Rect2(0, 120, 720, 1140)
var _root: Node2D


func _ready() -> void:
	clip_contents = true
	mouse_filter = Control.MOUSE_FILTER_IGNORE


func show_level(level: Dictionary) -> void:
	if _root:
		_root.free()
	_root = Node2D.new()
	# angehalten: nichts bewegt sich, nichts stoesst an die echten Kugeln
	_root.process_mode = Node.PROCESS_MODE_DISABLED
	_root.physics_interpolation_mode = Node.PHYSICS_INTERPOLATION_MODE_OFF
	var s := size.x / view.size.x
	_root.scale = Vector2(s, s)
	_root.position = -view.position * s
	add_child(_root)
	var world: Dictionary = main.WORLDS[int(level.get("look", 0)) % main.WORLDS.size()]
	var bg := Sprite2D.new()
	bg.texture = world["bg"]
	bg.centered = false
	_root.add_child(bg)
	for d in level.get("dough", []):
		_sand(Rect2(d), world)
	for r in [Rect2(0, 120, 20, 1160), Rect2(700, 120, 20, 1160)]:
		main._add_stone_visual(_corners(r), false, main.TEX_FRAME, _root)
	main._add_stone_visual(_corners(Rect2(0, 1240, 720, 40)), false, main.TEX_STONE, _root)
	for poly in level.get("stones", []):
		main._add_stone_visual(PackedVector2Array(poly), true, main.TEX_STONE, _root)
	for poly in level.get("ice", []):
		var ice := Elemente.Ice.new()
		ice.poly = PackedVector2Array(poly)
		_root.add_child(ice)
	for m in level.get("magnets", []):
		var mg := Elemente.Magnet.new()
		mg.radius = m.get("r", 230.0)
		_put(mg, m["pos"])
	for c in level.get("cannons", []):
		var ca := Maschinen.Cannon.new()
		ca.angle = c.get("angle", 40.0)
		_put(ca, c["pos"])
	for b in level.get("boulders", []):
		_sprite(main.Boulder.TEX_ROCK, b["pos"], float(b["r"]) * 2.0)
	for sp in level.get("spikes", []):
		var sb = main.SpikeBall.new()
		sb.radius = sp["r"]
		_put(sb, sp["pos"])
	for g in level.get("greens", []):
		_ball(g, "red", float(g["r"]) >= float(level["hero"]["r"]))
	_ball(level["hero"], "green", false)
	for l in level.get("lasers", []):
		var la = main.LaserBeam.new()
		la.a = l["a"]
		la.b = l["b"]
		la.end = l["b"]
		_root.add_child(la)
	for be in level.get("bees", []):
		_put(main.BeeFx.new(), be["pos"])


func _put(n: Node2D, at: Vector2) -> void:
	n.position = at
	_root.add_child(n)


func _sprite(tex: Texture2D, at: Vector2, width: float) -> Sprite2D:
	var s := Sprite2D.new()
	s.texture = tex
	s.scale = Vector2.ONE * width / tex.get_width()
	_put(s, at)
	return s


func _ball(b: Dictionary, skin: String, angry: bool) -> void:
	var s := _sprite(Kulli.SKINS[skin], b["pos"], float(b["r"]) * 2.0 + 4.0)
	var f := Gesicht.new()
	f.skin = skin
	f.angry = angry
	s.add_child(f)


func _sand(r: Rect2, world: Dictionary) -> void:
	var tex: Texture2D = world["tex"]
	var p := Polygon2D.new()
	p.polygon = _corners(r)
	var uv := PackedVector2Array()
	for v in p.polygon:
		uv.append(v * tex.get_width() / float(world["tex_scale"]))
	p.uv = uv
	p.texture = tex
	p.texture_repeat = CanvasItem.TEXTURE_REPEAT_ENABLED
	_root.add_child(p)
	# Gras, Schnee oder Zuckerguss obenauf
	var top := PackedVector2Array()
	var n := int(r.size.x / 17.0)
	for i in n + 1:
		var x := r.position.x + r.size.x * i / n
		top.append(Vector2(x, r.position.y - (7.0 if i % 2 == 0 else 1.0) - 3.0 * sin(i * 1.7)))
	top.append(Vector2(r.end.x, r.position.y + float(world["top_px"])))
	top.append(Vector2(r.position.x, r.position.y + float(world["top_px"])))
	var edge := Polygon2D.new()
	edge.polygon = top
	edge.color = world["top_col"]
	_root.add_child(edge)


func _corners(r: Rect2) -> PackedVector2Array:
	return PackedVector2Array([r.position, Vector2(r.end.x, r.position.y), r.end, Vector2(r.position.x, r.end.y)])
