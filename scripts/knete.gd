extends Node2D
## Knete/Sand: weiches Material, das das Kind mit dem Finger wegwischt.
##
## Intern ist die Knete ein Raster aus Zellen (CELL x CELL Pixel).
## - Optik: das Raster ist eine kleine Masken-Textur. Ein Shader macht daraus
##   koernigen Sand mit weichen Raendern, dunklerer Tiefe und heller Oberkante.
## - Kollision: wird in Bloecken (CHUNK x CHUNK Zellen) aus dem Raster berechnet.
##   Nach dem Wischen werden nur die betroffenen Bloecke neu gebaut. Der Pinsel
##   ist groesser als ein halber Block, so entstehen keine eingeschlossenen
##   Loecher innerhalb eines Blocks.

const CELL := 4
const CHUNK := 12
const BRUSH_RADIUS := 44.0
var brush_radius := BRUSH_RADIUS # waechst mit der Kugel mit
const SandTexture := preload("res://assets/textures/sand.png")
const KneteShader := preload("res://shaders/knete.gdshader")

var cols := 0
var rows := 0
var solid := PackedByteArray() # 1 = Knete, 0 = leer
var image: Image
var texture: ImageTexture
var sprite: Sprite2D
var body: StaticBody2D
var tint := Color(1.0, 0.72, 0.42)
# Welt-Look (vor setup() setzen); leer = alter Sand-Look
var look := {}

var _chunk_shapes := {} # Vector2i -> Array von CollisionPolygon2D
var _dirty_chunks := {} # Vector2i -> true
var _texture_dirty := false


## size_px: Groesse des Spielfelds in Pixeln.
## fill_rects: Array von Rect2, die mit Knete gefuellt werden.
## stones: Array von PackedVector2Array; dort entsteht keine Knete.
## holes: Array von [Vector2 Mitte, float Radius]; dort bleibt die Knete frei
## (z. B. um vergrabene Kullis und um Mampf).
func setup(size_px: Vector2i, fill_rects: Array, stones: Array, color: Color, holes: Array = []) -> void:
	tint = color
	cols = int(size_px.x / CELL)
	rows = int(size_px.y / CELL)
	solid.resize(cols * rows)
	solid.fill(0)

	image = Image.create(cols, rows, false, Image.FORMAT_RGBA8)
	image.fill(Color(1, 1, 1, 0))
	var stone_boxes := []
	for poly in stones:
		var box := Rect2(poly[0], Vector2.ZERO)
		for v in poly:
			box = box.expand(v)
		stone_boxes.append(box.grow(8.0))
	for r in fill_rects:
		var rect: Rect2 = r
		var x0 := clampi(int(rect.position.x / CELL), 0, cols)
		var y0 := clampi(int(rect.position.y / CELL), 0, rows)
		var x1 := clampi(int(rect.end.x / CELL), 0, cols)
		var y1 := clampi(int(rect.end.y / CELL), 0, rows)
		var phase := rect.position.x * 0.01 + rect.position.y * 0.003
		for y in range(y0, y1):
			for x in range(x0, x1):
				var center := Vector2((x + 0.5) * CELL, (y + 0.5) * CELL)
				# weiche, huegelige Oberkante statt einer geraden Linie
				var wave := 9.0 * sin(center.x * 0.021 + phase) + 5.0 * sin(center.x * 0.057 + phase * 2.0)
				if center.y < rect.position.y + 14.0 + wave:
					continue
				var blocked := false
				for hole in holes:
					if center.distance_to(hole[0]) < hole[1]:
						blocked = true
						break
				for i in range(stones.size()):
					if stone_boxes[i].has_point(center) and _near_poly(center, stones[i], 6.0):
						blocked = true
						break
				if blocked:
					continue
				solid[y * cols + x] = 1
				image.set_pixel(x, y, Color(1, 1, 1, 1))

	texture = ImageTexture.create_from_image(image)
	sprite = Sprite2D.new()
	sprite.texture = texture
	sprite.centered = false
	sprite.scale = Vector2(CELL, CELL)
	sprite.texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR
	var mat := ShaderMaterial.new()
	mat.shader = KneteShader
	mat.set_shader_parameter("mask_tex", texture)
	mat.set_shader_parameter("sand_tex", look.get("tex", SandTexture))
	mat.set_shader_parameter("tint", tint)
	if look.has("grass"):
		var gy := 100000.0
		for r in fill_rects:
			gy = minf(gy, (r as Rect2).position.y + 40.0)
		mat.set_shader_parameter("grass_y", gy)
		mat.set_shader_parameter("low_top_col", look.get("low_top_col", Color(0.75, 0.6, 0.45)))
	for key in ["colored", "rim_col", "rim_amt", "top_col", "top_amt", "top_px", "tex_scale"]:
		if look.has(key):
			mat.set_shader_parameter(key, look[key])
	if look.has("erde"): # zweite Fassung der Welt: Erde in anderen Farben
		mat.set_shader_parameter("ton_an", true)
		mat.set_shader_parameter("ton_farbe", look.get("erde_farbe", 0.0))
		mat.set_shader_parameter("ton_bereich", look["tex_hell"])
		mat.set_shader_parameter("ton_dunkel", look["erde"][0])
		mat.set_shader_parameter("ton_mitte", look["erde"][1])
		mat.set_shader_parameter("ton_hell", look["erde"][2])
	mat.set_shader_parameter("field_size", Vector2(size_px))
	mat.set_shader_parameter("cell_px", float(CELL))
	sprite.material = mat
	add_child(sprite)

	body = StaticBody2D.new()
	var pm := PhysicsMaterial.new()
	pm.friction = 0.9
	body.physics_material_override = pm
	add_child(body)

	var chunks_x := int(ceil(float(cols) / CHUNK))
	var chunks_y := int(ceil(float(rows) / CHUNK))
	for cy in range(chunks_y):
		for cx in range(chunks_x):
			_dirty_chunks[Vector2i(cx, cy)] = true
	_rebuild_dirty()


## true, wenn p im Polygon liegt oder naeher als margin an dessen Rand.
func _near_poly(p: Vector2, poly: PackedVector2Array, margin: float) -> bool:
	if Geometry2D.is_point_in_polygon(p, poly):
		return true
	for i in range(poly.size()):
		var a: Vector2 = poly[i]
		var b: Vector2 = poly[(i + 1) % poly.size()]
		if Geometry2D.get_closest_point_to_segment(p, a, b).distance_to(p) < margin:
			return true
	return false


## Wischt entlang einer Linie (von a nach b) Knete weg.
## Gibt die Anzahl entfernter Zellen zurueck.
func dig_line(a: Vector2, b: Vector2) -> int:
	var dist := a.distance_to(b)
	var steps := maxi(1, int(ceil(dist / 6.0)))
	var removed := 0
	for i in range(steps + 1):
		removed += dig_circle(a.lerp(b, float(i) / steps))
	return removed


func dig_circle(p: Vector2, radius := -1.0) -> int:
	var r := (brush_radius if radius < 0.0 else radius) / CELL
	var cx := p.x / CELL
	var cy := p.y / CELL
	var removed := 0
	var r2 := r * r
	for y in range(maxi(0, int(cy - r) - 1), mini(rows, int(cy + r) + 2)):
		var dy := (y + 0.5) - cy
		var row := y * cols
		for x in range(maxi(0, int(cx - r) - 1), mini(cols, int(cx + r) + 2)):
			var dx := (x + 0.5) - cx
			if dx * dx + dy * dy > r2:
				continue
			if solid[row + x] == 0:
				continue
			solid[row + x] = 0
			image.set_pixel(x, y, Color(1, 1, 1, 0))
			_dirty_chunks[Vector2i(x / CHUNK, y / CHUNK)] = true
			removed += 1
	if removed > 0:
		_texture_dirty = true
	return removed


func _process(_delta: float) -> void:
	if _texture_dirty:
		texture.update(image)
		_texture_dirty = false


func _physics_process(_delta: float) -> void:
	if not _dirty_chunks.is_empty():
		_rebuild_dirty()


func _rebuild_dirty() -> void:
	for c in _dirty_chunks.keys():
		_rebuild_chunk(c)
	_dirty_chunks.clear()


func _rebuild_chunk(c: Vector2i) -> void:
	if _chunk_shapes.has(c):
		for n in _chunk_shapes[c]:
			body.remove_child(n)
			n.queue_free()
	var shapes := []
	var x0 := c.x * CHUNK
	var y0 := c.y * CHUNK
	var w := mini(CHUNK, cols - x0)
	var h := mini(CHUNK, rows - y0)
	if w <= 0 or h <= 0:
		_chunk_shapes[c] = shapes
		return

	var bm := BitMap.new()
	bm.create(Vector2i(w, h))
	var any := false
	for y in range(h):
		var row := (y0 + y) * cols + x0
		for x in range(w):
			if solid[row + x] == 1:
				bm.set_bit(x, y, true)
				any = true

	if any:
		var polys := bm.opaque_to_polygons(Rect2i(0, 0, w, h), 0.7)
		for poly in polys:
			if poly.size() < 3:
				continue
			var pts := PackedVector2Array()
			for v in poly:
				pts.append((Vector2(x0, y0) + v) * CELL)
			var cp := CollisionPolygon2D.new()
			cp.polygon = pts
			body.add_child(cp)
			shapes.append(cp)
	_chunk_shapes[c] = shapes
