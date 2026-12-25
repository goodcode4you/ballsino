extends RefCounted
## Aussehen der Welten: Hintergrund, Erde, Farben und Lied.
##
## LOOKS sind alle Aussehen. Ihre Nummer steht in eigenen Levels und in schon
## verschickten Level-Codes (4 Bit). Darum: neue nur hinten anhaengen, nie
## umordnen, hoechstens 16.
## ORDER sagt, welche Welt der Reihe nach welches Aussehen hat.
## "bg_hell" und "tex_hell": Helligkeit der dunkelsten, mittleren und hellsten
## Stellen von Hintergrund und Erde, fuer das Umfaerben in der zweiten Runde.
##
## Hintergruende und Erde ab Nummer 6 malt tools/welten.py, die Lieder spielt
## tools/komponist.py ein.

const PER_WORLD := 22 # Levels pro Welt

const LOOKS := [
	{
		"name": "Gartenerde", "bg": preload("res://assets/sprites/bg_erde.jpg"),
		"bg_hell": Vector3(0.81, 0.90, 0.98), "tex_hell": Vector3(0.17, 0.28, 0.34),
		"song": preload("res://assets/music/welt1.ogg"),
		"tex": preload("res://assets/textures/earth.png"), "colored": 1.0, "tint": Color(1, 1, 1),
		"rim_col": Color(0.35, 0.22, 0.12), "rim_amt": 0.55,
		"top_col": Color(0.42, 0.78, 0.28), "top_amt": 1.0, "top_px": 11.0, "tex_scale": 460.0,
		"crumbs": Color(0.45, 0.3, 0.17), "grass": true, "low_top_col": Color(0.66, 0.48, 0.32),
	},
	{
		"name": "Schneeland", "bg": preload("res://assets/sprites/bg_schnee.jpg"),
		"bg_hell": Vector3(0.11, 0.19, 0.53), "tex_hell": Vector3(0.89, 0.93, 0.95),
		"song": preload("res://assets/music/welt2.ogg"),
		"tex": preload("res://assets/textures/snow.png"), "colored": 1.0, "tint": Color(1, 1, 1),
		"rim_col": Color(0.55, 0.68, 0.92), "rim_amt": 0.6,
		"top_col": Color(1.0, 1.0, 1.0), "top_amt": 0.8, "top_px": 8.0, "tex_scale": 560.0,
		"crumbs": Color(0.92, 0.96, 1.0),
	},
	{
		"name": "Zuckerwatte", "bg": preload("res://assets/sprites/bg_watte.jpg"),
		"bg_hell": Vector3(0.86, 0.90, 0.94), "tex_hell": Vector3(0.78, 0.82, 0.85),
		"song": preload("res://assets/music/welt3.ogg"),
		"tex": preload("res://assets/textures/candy.png"), "colored": 1.0, "tint": Color(1, 1, 1),
		"rim_col": Color(0.85, 0.35, 0.6), "rim_amt": 0.55,
		"top_col": Color(1.0, 0.92, 0.97), "top_amt": 0.7, "top_px": 9.0, "tex_scale": 600.0,
		"crumbs": Color(1.0, 0.7, 0.86),
	},
	{
		"name": "Weltall", "bg": preload("res://assets/sprites/bg_weltall.jpg"),
		"bg_hell": Vector3(0.09, 0.12, 0.18), "tex_hell": Vector3(0.57, 0.67, 0.77),
		"song": preload("res://assets/music/welt4.ogg"),
		"tex": preload("res://assets/textures/moon.png"), "colored": 1.0, "tint": Color(1, 1, 1),
		"rim_col": Color(0.4, 0.38, 0.55), "rim_amt": 0.6,
		"top_col": Color(0.92, 0.92, 1.0), "top_amt": 0.6, "top_px": 6.0, "tex_scale": 520.0,
		"crumbs": Color(0.7, 0.68, 0.78),
	},
	{
		"name": "Unterwasser", "bg": preload("res://assets/sprites/bg_meer.jpg"),
		"bg_hell": Vector3(0.12, 0.32, 0.50), "tex_hell": Vector3(0.64, 0.78, 0.80),
		"song": preload("res://assets/music/welt5.ogg"),
		"tex": preload("res://assets/textures/sponge.png"), "colored": 1.0, "tint": Color(1, 1, 1),
		"rim_col": Color(0.75, 0.45, 0.1), "rim_amt": 0.6,
		"top_col": Color(1.0, 0.95, 0.65), "top_amt": 0.55, "top_px": 6.0, "tex_scale": 460.0,
		"crumbs": Color(0.98, 0.84, 0.35),
	},
	{
		"name": "Bienenstock", "bg": preload("res://assets/sprites/bg_bienen.jpg"),
		"bg_hell": Vector3(0.11, 0.15, 0.25), "tex_hell": Vector3(0.59, 0.67, 0.75),
		"song": preload("res://assets/music/welt6.ogg"),
		"tex": preload("res://assets/textures/wax.png"), "colored": 1.0, "tint": Color(1, 1, 1),
		"rim_col": Color(0.7, 0.35, 0.05), "rim_amt": 0.6,
		"top_col": Color(1.0, 0.92, 0.6), "top_amt": 0.6, "top_px": 6.0, "tex_scale": 480.0,
		"crumbs": Color(1.0, 0.7, 0.15),
	},
	{
		"name": "Regenbogenland", "bg": preload("res://assets/sprites/bg_regenbogen.jpg"),
		"bg_hell": Vector3(0.48, 0.66, 0.76), "tex_hell": Vector3(0.83, 0.88, 0.96),
		"song": preload("res://assets/music/regenbogen.ogg"),
		"tex": preload("res://assets/textures/regenbogen.png"), "colored": 1.0, "tint": Color(1, 1, 1),
		"rim_col": Color(0.74, 0.6, 0.86), "rim_amt": 0.6,
		"top_col": Color(1.0, 1.0, 1.0), "top_amt": 0.7, "top_px": 9.0, "tex_scale": 640.0,
		"crumbs": Color(1.0, 0.86, 0.93),
	},
	{
		"name": "Dinoland", "bg": preload("res://assets/sprites/bg_dino.jpg"),
		"bg_hell": Vector3(0.62, 0.82, 0.95), "tex_hell": Vector3(0.41, 0.49, 0.67),
		"song": preload("res://assets/music/dino.ogg"),
		"tex": preload("res://assets/textures/dino.png"), "colored": 1.0, "tint": Color(1, 1, 1),
		"rim_col": Color(0.4, 0.48, 0.58), "rim_amt": 0.6,
		"top_col": Color(0.74, 0.82, 0.84), "top_amt": 0.6, "top_px": 7.0, "tex_scale": 500.0,
		"crumbs": Color(0.47, 0.57, 0.64),
	},
	{
		"name": "Keksland", "bg": preload("res://assets/sprites/bg_keks.jpg"),
		"bg_hell": Vector3(0.15, 0.25, 0.68), "tex_hell": Vector3(0.30, 0.71, 0.87),
		"song": preload("res://assets/music/keks.ogg"),
		"tex": preload("res://assets/textures/keks.png"), "colored": 1.0, "tint": Color(1, 1, 1),
		"rim_col": Color(0.62, 0.38, 0.22), "rim_amt": 0.6,
		"top_col": Color(1.0, 0.95, 0.93), "top_amt": 0.9, "top_px": 11.0, "tex_scale": 500.0,
		"crumbs": Color(0.87, 0.66, 0.43),
	},
	{
		"name": "Kristallhöhle", "bg": preload("res://assets/sprites/bg_kristall.jpg"),
		"bg_hell": Vector3(0.12, 0.25, 0.56), "tex_hell": Vector3(0.49, 0.63, 0.77),
		"song": preload("res://assets/music/kristall.ogg"),
		"tex": preload("res://assets/textures/kristall.png"), "colored": 1.0, "tint": Color(1, 1, 1),
		"rim_col": Color(0.45, 0.32, 0.75), "rim_amt": 0.6,
		"top_col": Color(0.95, 0.9, 1.0), "top_amt": 0.6, "top_px": 6.0, "tex_scale": 480.0,
		"crumbs": Color(0.72, 0.6, 0.95),
	},
	{
		"name": "Vulkan", "bg": preload("res://assets/sprites/bg_vulkan.jpg"),
		"bg_hell": Vector3(0.62, 0.76, 0.95), "tex_hell": Vector3(0.13, 0.31, 0.79),
		"song": preload("res://assets/music/vulkan.ogg"),
		"tex": preload("res://assets/textures/vulkan.png"), "colored": 1.0, "tint": Color(1, 1, 1),
		"rim_col": Color(0.45, 0.34, 0.4), "rim_amt": 0.55,
		"top_col": Color(0.66, 0.62, 0.68), "top_amt": 0.6, "top_px": 7.0, "tex_scale": 520.0,
		"crumbs": Color(0.36, 0.32, 0.38),
	},
	{
		"name": "Zauberwald", "bg": preload("res://assets/sprites/bg_wald.jpg"),
		"bg_hell": Vector3(0.63, 0.71, 0.98), "tex_hell": Vector3(0.20, 0.30, 0.63),
		"song": preload("res://assets/music/wald.ogg"),
		"tex": preload("res://assets/textures/wald.png"), "colored": 1.0, "tint": Color(1, 1, 1),
		"rim_col": Color(0.35, 0.5, 0.55), "rim_amt": 0.55,
		"top_col": Color(0.42, 0.72, 0.72), "top_amt": 0.8, "top_px": 9.0, "tex_scale": 500.0,
		"crumbs": Color(0.2, 0.44, 0.5),
	},
	{
		"name": "Pirateninsel", "bg": preload("res://assets/sprites/bg_insel.jpg"),
		"bg_hell": Vector3(0.22, 0.45, 0.93), "tex_hell": Vector3(0.78, 0.87, 0.91),
		"song": preload("res://assets/music/insel.ogg"),
		"tex": preload("res://assets/textures/insel.png"), "colored": 1.0, "tint": Color(1, 1, 1),
		"rim_col": Color(0.8, 0.6, 0.38), "rim_amt": 0.6,
		"top_col": Color(1.0, 0.98, 0.88), "top_amt": 0.65, "top_px": 7.0, "tex_scale": 520.0,
		"crumbs": Color(0.95, 0.85, 0.62),
	},
	{
		"name": "Baustelle", "bg": preload("res://assets/sprites/bg_baustelle.jpg"),
		"bg_hell": Vector3(0.73, 0.93, 0.99), "tex_hell": Vector3(0.42, 0.55, 0.78),
		"song": preload("res://assets/music/baustelle.ogg"),
		"tex": preload("res://assets/textures/baustelle.png"), "colored": 1.0, "tint": Color(1, 1, 1),
		"rim_col": Color(0.52, 0.32, 0.2), "rim_amt": 0.6,
		"top_col": Color(0.88, 0.7, 0.48), "top_amt": 0.6, "top_px": 7.0, "tex_scale": 520.0,
		"crumbs": Color(0.72, 0.5, 0.3),
	},
]

## Reihenfolge der Welten: Gartenerde zuerst, dann immer etwas ganz anderes.
const ORDER := [0, 6, 1, 12, 2, 7, 4, 13, 5, 11, 3, 8, 9, 10]

## Zweite Runde (Welt 15 bis 28): dieselben Bilder in ganz anderen Farben, damit
## keine Welt aussieht wie eine fruehere. "himmel" und "erde" sind die Farben fuer
## dunkle, mittlere und helle Stellen, "..._farbe" laesst etwas von der alten Farbe
## durch. Auch hier gilt: Erde und Himmel verschieden hell, und nie Gruen oder Rot
## wie die Kugeln.
const SECOND := {
	0: {
		"name": "Herbstgarten",
		"himmel": [Color("f0b67c"), Color("fbd9a4"), Color("fff3d6")],
		"top_col": Color(0.95, 0.66, 0.2), "low_top_col": Color(0.66, 0.48, 0.32),
	},
	6: {
		"name": "Regenbogennacht",
		"himmel": [Color("1f1f36"), Color("38375a"), Color("77749a")], "himmel_farbe": 0.6,
		"tint": Color(0.93, 0.92, 1.0),
	},
	1: {
		"name": "Abendschnee",
		"himmel": [Color("5a3f78"), Color("8d5b93"), Color("ffc9a8")],
		"erde": [Color("e3cfe6"), Color("f8e6ee"), Color("fff7f2")],
		"rim_col": Color(0.78, 0.6, 0.85), "crumbs": Color(1.0, 0.93, 0.95),
	},
	12: {
		"name": "Insel am Abend",
		"himmel": [Color("3a2b63"), Color("7d4a86"), Color("ffc48f")],
		"erde": [Color("d9b48f"), Color("f3d6b3"), Color("fff0da")], "erde_farbe": 0.35,
		"rim_col": Color(0.8, 0.55, 0.45),
	},
	2: {
		"name": "Lila Zuckerwatte",
		"himmel": [Color("f3dc8e"), Color("fdf0b8"), Color("fffbe6")],
		"erde": [Color("b092e6"), Color("c9b0f4"), Color("e4d6ff")],
		"rim_col": Color(0.6, 0.42, 0.85), "top_col": Color(0.98, 0.95, 1.0), "crumbs": Color(0.82, 0.72, 0.98),
	},
	7: {
		"name": "Dinodschungel",
		"himmel": [Color("a3c3a0"), Color("d3e6c4"), Color("fbfbe6")],
		"erde": [Color("59402f"), Color("6f523d"), Color("c4a988")],
		"rim_col": Color(0.42, 0.3, 0.22), "top_col": Color(0.66, 0.62, 0.36), "crumbs": Color(0.45, 0.33, 0.24),
	},
	4: {
		"name": "Tiefsee",
		"himmel": [Color("120f33"), Color("2a2263"), Color("5b48a8")],
		"erde": [Color("4fa8b0"), Color("7fcfcd"), Color("b9f0e4")],
		"rim_col": Color(0.25, 0.5, 0.62), "top_col": Color(0.88, 1.0, 0.97), "crumbs": Color(0.55, 0.84, 0.82),
	},
	13: {
		"name": "Nachtbaustelle",
		"himmel": [Color("4d5b8c"), Color("2c3763"), Color("1b2347")],
		"erde": [Color("a87f52"), Color("c89d68"), Color("f0dcb4")],
		"crumbs": Color(0.8, 0.62, 0.4),
	},
	5: {
		"name": "Honigland",
		"himmel": [Color("133a47"), Color("1d5262"), Color("4b93a0")],
		"erde": [Color("eec14f"), Color("fbdc7c"), Color("fff6c4")],
		"rim_col": Color(0.8, 0.5, 0.15), "top_col": Color(1.0, 0.98, 0.85), "crumbs": Color(1.0, 0.88, 0.5),
	},
	11: {
		"name": "Herbstwald",
		"himmel": [Color("e6a876"), Color("f6cfa0"), Color("fff2d2")],
		"erde": [Color("542a33"), Color("704046"), Color("f2d2a8")], "erde_farbe": 0.4,
		"rim_col": Color(0.42, 0.28, 0.42), "top_col": Color(0.85, 0.58, 0.35), "crumbs": Color(0.42, 0.28, 0.38),
	},
	3: {
		"name": "Mars",
		"himmel": [Color("2b1530"), Color("452348"), Color("7d4a6a")],
		"erde": [Color("b8764c"), Color("d79a6a"), Color("f3c79a")],
		"rim_col": Color(0.55, 0.3, 0.25), "top_col": Color(1.0, 0.88, 0.72), "crumbs": Color(0.85, 0.6, 0.42),
	},
	8: {
		"name": "Schokoland",
		"himmel": [Color("f7c6d4"), Color("ffe0e6"), Color("fff6ee")],
		"erde": [Color("f3e2c8"), Color("6b4431"), Color("8a5d43")],
		"rim_col": Color(0.42, 0.26, 0.2), "top_col": Color(1.0, 0.86, 0.9), "crumbs": Color(0.42, 0.27, 0.2),
	},
	9: {
		"name": "Bernsteinhöhle",
		"himmel": [Color("231436"), Color("3c2358"), Color("9a6bc0")],
		"erde": [Color("d08a2c"), Color("efb44e"), Color("ffe49c")],
		"rim_col": Color(0.65, 0.38, 0.15), "top_col": Color(1.0, 0.96, 0.8), "crumbs": Color(0.95, 0.75, 0.38),
	},
	10: {
		"name": "Eisvulkan",
		"himmel": [Color("8fb6da"), Color("b9d7ee"), Color("e9f5fd")],
		"erde": [Color("1d2440"), Color("333e63"), Color("8fe6ff")],
		"rim_col": Color(0.3, 0.36, 0.55), "top_col": Color(0.72, 0.84, 0.95), "crumbs": Color(0.24, 0.29, 0.45),
	},
}

const TonShader := preload("res://shaders/ton.gdshader")


## Aussehen der Welt Nummer w (ab 0). Nach der letzten geht es von vorne los.
static func of_world(w: int) -> Dictionary:
	var n := w % (ORDER.size() * 2)
	var look: int = ORDER[n % ORDER.size()]
	if n < ORDER.size():
		return LOOKS[look]
	var world: Dictionary = LOOKS[look].duplicate()
	world.merge(SECOND[look], true)
	return world


## Material fuer das Hintergrundbild einer Welt (null = Bild bleibt, wie es ist).
static func sky_material(world: Dictionary) -> ShaderMaterial:
	return _tone(world, "himmel", "bg_hell")


## Dasselbe fuer ein Stueck Erde ohne das Wisch-Raster (Bild in der Uebersicht).
static func earth_material(world: Dictionary) -> ShaderMaterial:
	return _tone(world, "erde", "tex_hell")


static func _tone(world: Dictionary, key: String, key_range: String) -> ShaderMaterial:
	if not world.has(key):
		return null
	var m := ShaderMaterial.new()
	m.shader = TonShader
	m.set_shader_parameter("bereich", world[key_range])
	m.set_shader_parameter("dunkel", world[key][0])
	m.set_shader_parameter("mitte", world[key][1])
	m.set_shader_parameter("hell", world[key][2])
	m.set_shader_parameter("farbe", world.get(key + "_farbe", 0.0))
	return m


## Bild einer Welt: Hintergrund ab Zeile "from_y" und unten ein Streifen Erde.
static func picture(world: Dictionary, size: Vector2, from_y: float, earth: float) -> Control:
	var part := AtlasTexture.new()
	part.atlas = world["bg"]
	part.region = Rect2(0, from_y, 720, 720 * size.y / size.x)
	var pic := TextureRect.new()
	pic.texture = part
	pic.material = sky_material(world)
	pic.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	pic.size = size
	pic.mouse_filter = Control.MOUSE_FILTER_IGNORE
	var strip := earth_strip(world, Vector2(size.x, earth))
	strip.position.y = size.y - earth
	pic.add_child(strip)
	return pic


## Hoehe der welligen Oberkante des Erdstreifens an der Stelle x.
static func strip_top(x: float) -> float:
	return 7.0 + 4.0 * sin(x * 0.024 + 0.6) + 2.0 * sin(x * 0.07)


## Streifen Erde mit welliger Oberkante, "size" gross, fuer Bilder einer Welt.
static func earth_strip(world: Dictionary, size: Vector2) -> Node2D:
	var root := Node2D.new()
	var line := PackedVector2Array()
	var n := int(size.x / 10.0)
	for i in n + 1:
		var x := size.x * i / n
		line.append(Vector2(x, strip_top(x)))
	var earth := Polygon2D.new()
	earth.polygon = line + PackedVector2Array([size, Vector2(0, size.y)])
	var tex: Texture2D = world["tex"]
	var uv := PackedVector2Array()
	for p in earth.polygon:
		uv.append(p * tex.get_width() / 300.0)
	earth.uv = uv
	earth.texture = tex
	earth.texture_repeat = CanvasItem.TEXTURE_REPEAT_ENABLED
	earth.color = world["tint"]
	earth.material = earth_material(world)
	root.add_child(earth)
	var edge := Line2D.new()
	edge.points = line
	edge.width = 6.0
	edge.default_color = Color(world["top_col"], maxf(0.75, world["top_amt"]))
	root.add_child(edge)
	return root
