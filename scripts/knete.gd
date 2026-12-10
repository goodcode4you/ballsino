extends Node2D
## Knete: weiches Material, das das Kind mit dem Finger wegwischt.
##
## Intern ist die Knete ein Raster aus Zellen (CELL x CELL Pixel).
## - Die Optik ist ein kleines Bild (eine Zelle = ein Pixel), das hochskaliert
##   und weich gefiltert wird. Dadurch wirken die Raender rund.
## - Die Kollision wird in Bloecken (CHUNK x CHUNK Zellen) aus dem Raster
##   berechnet. Nach dem Wischen werden nur die betroffenen Bloecke neu gebaut.
##   Der Pinsel ist groesser als ein halber Block, so entstehen keine
##   eingeschlossenen Loecher innerhalb eines Blocks.

const CELL := 8
const CHUNK := 6
const BRUSH_RADIUS := 30.0

var cols := 0
var rows := 0
var solid := PackedByteArray() # 1 = Knete, 0 = leer
var image: Image
var texture: ImageTexture
var sprite: Sprite2D
var body: StaticBody2D

var _chunk_shapes := {} # Vector2i -> Array von CollisionPolygon2D
var _dirty_chunks := {} # Vector2i -> true
var _texture_dirty := false
var _base_color := Color(1.0, 0.62, 0.72)


## size_px: Groesse des Spielfelds in Pixeln.
## fill_rects: Array von Rect2, die mit Knete gefuellt werden.
## stones: Array von PackedVector2Array; dort entsteht keine Knete.
func setup(size_px: Vector2i, fill_rects: Array, stones: Array, color: Color) -> void:
	_base_color = color
	cols = int(size_px.x / CELL)
	rows = int(size_px.y / CELL)
	solid.resize(cols * rows)
	solid.fill(0)

	image = Image.create(cols, rows, false, Image.FORMAT_RGBA8)
	# Leere Zellen bekommen die Knetefarbe mit Alpha 0, damit beim weichen
	# Filtern keine dunklen Raender entstehen.
	var clear := _base_color
	clear.a = 0.0
	image.fill(clear)

	var rng := RandomNumberGenerator.new()
	rng.seed = 7
	for r in fill_rects:
		var rect: Rect2 = r
		var x0 := clampi(int(rect.position.x / CELL), 0, cols)
		var y0 := clampi(int(rect.position.y / CELL), 0, rows)
		var x1 := clampi(int(rect.end.x / CELL), 0, cols)
		var y1 := clampi(int(rect.end.y / CELL), 0, rows)
		for y in range(y0, y1):
			for x in range(x0, x1):
				var center := Vector2((x + 0.5) * CELL, (y + 0.5) * CELL)
				if _inside_any(center, stones):
					continue
				solid[y * cols + x] = 1
				# Leichte Farbschwankung, damit die Knete lebendig aussieht.
				var c := _base_color.lightened(rng.randf_range(-0.04, 0.06))
				c.a = 1.0
				image.set_pixel(x, y, c)

	texture = ImageTexture.create_from_image(image)
	sprite = Sprite2D.new()
	sprite.texture = texture
	sprite.centered = false
	sprite.scale = Vector2(CELL, CELL)
	sprite.texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR
	add_child(sprite)

	body = StaticBody2D.new()
	var mat := PhysicsMaterial.new()
	mat.friction = 0.8
	body.physics_material_override = mat
	add_child(body)

	var chunks_x := int(ceil(float(cols) / CHUNK))
	var chunks_y := int(ceil(float(rows) / CHUNK))
	for cy in range(chunks_y):
		for cx in range(chunks_x):
			_dirty_chunks[Vector2i(cx, cy)] = true
	_rebuild_dirty()


func _inside_any(p: Vector2, polys: Array) -> bool:
	for poly in polys:
		if Geometry2D.is_point_in_polygon(p, poly):
			return true
	return false


## Wischt entlang einer Linie (von a nach b) Knete weg.
## Gibt true zurueck, wenn dabei Knete entfernt wurde.
func dig_line(a: Vector2, b: Vector2) -> bool:
	var dist := a.distance_to(b)
	var steps := maxi(1, int(ceil(dist / (CELL * 0.75))))
	var changed := false
	for i in range(steps + 1):
		if dig_circle(a.lerp(b, float(i) / steps)):
			changed = true
	return changed


func dig_circle(p: Vector2) -> bool:
	var r := BRUSH_RADIUS / CELL
	var cx := p.x / CELL
	var cy := p.y / CELL
	var changed := false
	for y in range(maxi(0, int(cy - r) - 1), mini(rows, int(cy + r) + 2)):
		for x in range(maxi(0, int(cx - r) - 1), mini(cols, int(cx + r) + 2)):
			var dx := (x + 0.5) - cx
			var dy := (y + 0.5) - cy
			if dx * dx + dy * dy > r * r:
				continue
			var i := y * cols + x
			if solid[i] == 0:
				continue
			solid[i] = 0
			var c := image.get_pixel(x, y)
			c.a = 0.0
			image.set_pixel(x, y, c)
			_dirty_chunks[Vector2i(x / CHUNK, y / CHUNK)] = true
			changed = true
	if changed:
		_texture_dirty = true
	return changed


func remaining_cells() -> int:
	return solid.count(1)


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
		for x in range(w):
			if solid[(y0 + y) * cols + x0 + x] == 1:
				bm.set_bit(x, y, true)
				any = true

	if any:
		var polys := bm.opaque_to_polygons(Rect2i(0, 0, w, h), 0.5)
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
