extends Control
## Hilfe beim ersten Auftauchen eines Elements: Der Bildschirm wird dunkel, ein
## Lichtkreis zeigt auf das Element, darunter steht kurz, was es tut.
## Das Spiel pausiert so lange.

signal closed

const TEXTS := {
	"giants": "Der Riese! Friss zuerst die kleinen Kugeln. Jede lässt ihm Luft ab, bis du ihn fressen kannst.",
	"lasers": "Ein Laser! Wenn er leuchtet, macht er Kugeln kaputt. Warte, bis er aus ist.",
	"bombs": "Eine Bombe! Prallt sie hart auf, explodiert sie. Halte Abstand!",
	"portals": "Ein Portal! Was hineinrollt, kommt beim anderen wieder heraus.",
	"bees": "Eine Biene! Sie fliegt zu deiner Kugel. Sei schnell!",
	"spikes": "Eine Stachelkugel! Nicht berühren, sonst ist die Kugel kaputt.",
	"thorns": "Dornen! Nicht berühren, sonst ist die Kugel kaputt.",
	"springs": "Ein Trampolin! Es schleudert Kugeln hoch.",
	"fans": "Ein Ventilator! Sein Wind bläst Kugeln weg.",
	"bubbles": "Eine Blase! Sie trägt eine Kugel nach oben.",
	"boulders": "Ein Felsen! Er rollt, schubst und hält Laser auf.",
	"floor_holes": "Ein Loch im Boden! Wer hineinfällt, ist weg.",
	"carousels": "Ein Karussell! Es dreht sich ganz von allein.",
	"windmills": "Ein Windrad! Es dreht sich, wenn etwas dagegen drückt.",
	"bricks": "Eine Ziegelmauer! Nur eine Bombe kann sie sprengen.",
	"ice": "Eis! Darauf rutscht alles ganz schnell.",
	"magnets": "Ein Magnet! Er zieht Kugeln zu sich hin.",
	"switches": "Ein Schalter! Drück ihn mit einer Kugel oder einem Felsen, dann geht die Tür auf.",
	"belts": "Ein Förderband! Es trägt die Kugeln in Pfeilrichtung.",
	"seesaws": "Eine Wippe! Fällt etwas auf eine Seite, geht die andere hoch.",
	"cannons": "Eine Kanone! Rollt eine Kugel hinein, wird sie weggeschossen.",
	"lifts": "Ein Aufzug! Er fährt hoch und kippt die Kugeln oben aus.",
}
const Maschinen := preload("res://scripts/maschinen.gd")

var center := Vector2(360, 640)
var radius := 90.0
var text := ""
var _mat: ShaderMaterial


## Wo ist das erste Element dieser Art im Level?
static func where(key: String, data: Dictionary) -> Vector2:
	var e = data[key][0]
	match key:
		"belts", "seesaws", "cannons", "lifts":
			return Maschinen.spot(key, e)
		"lasers", "thorns":
			return (Vector2(e["a"]) + Vector2(e["b"])) * 0.5
		"portals":
			return Vector2(e["a"])
		"floor_holes":
			return Vector2(e["x"], 1240)
		"bricks":
			return (e as Rect2).get_center()
		"ice":
			var c := Vector2.ZERO
			for v in e:
				c += v
			return c / e.size()
	return Vector2(e["pos"])


static func spot_radius(key: String, data: Dictionary) -> float:
	var e = data[key][0]
	match key:
		"belts", "seesaws", "cannons", "lifts":
			return Maschinen.spot_radius(key, e)
		"carousels", "windmills":
			return float(e.get("r", 170.0)) + 20.0
		"bricks":
			return minf(160.0, (e as Rect2).size.length() * 0.5)
		"lasers", "thorns", "ice":
			return 110.0
		"magnets":
			return 90.0
		"giants":
			return float(e["r"]) + 25.0
	return 70.0


func _ready() -> void:
	size = Vector2(720, 1280)
	mouse_filter = Control.MOUSE_FILTER_STOP
	process_mode = Node.PROCESS_MODE_ALWAYS
	var shade := ColorRect.new()
	shade.size = size
	shade.mouse_filter = Control.MOUSE_FILTER_IGNORE
	var sh := Shader.new()
	sh.code = """
shader_type canvas_item;
uniform vec2 center;
uniform float radius;
uniform vec2 screen = vec2(720.0, 1280.0);
void fragment() {
	float d = distance(UV * screen, center);
	float a = smoothstep(radius - 4.0, radius + 10.0, d) * 0.72;
	float ring = (1.0 - smoothstep(0.0, 5.0, abs(d - radius - 3.0))) * 0.9;
	COLOR = mix(vec4(0.05, 0.05, 0.15, a), vec4(1.0, 0.85, 0.3, 1.0), ring);
}
"""
	_mat = ShaderMaterial.new()
	_mat.shader = sh
	_mat.set_shader_parameter("center", center)
	_mat.set_shader_parameter("radius", radius)
	shade.material = _mat
	add_child(shade)
	# Textkasten ober- oder unterhalb des Lichtkreises
	var box := PanelContainer.new()
	var st := StyleBoxFlat.new()
	st.bg_color = Color(1, 1, 1)
	st.set_corner_radius_all(24)
	st.set_content_margin_all(22)
	st.border_color = Color(1.0, 0.76, 0.22)
	st.set_border_width_all(5)
	box.add_theme_stylebox_override("panel", st)
	box.position = Vector2(50, 0)
	box.custom_minimum_size = Vector2(620, 0)
	box.size = Vector2(620, 0)
	var v := VBoxContainer.new()
	v.add_theme_constant_override("separation", 16)
	box.add_child(v)
	var l := Label.new()
	l.text = text
	l.autowrap_mode = TextServer.AUTOWRAP_WORD
	l.custom_minimum_size = Vector2(570, 0)
	l.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	l.add_theme_font_size_override("font_size", 36)
	l.add_theme_color_override("font_color", Color(0.2, 0.3, 0.55))
	v.add_child(l)
	var ok := Button.new()
	ok.text = "Verstanden!"
	ok.custom_minimum_size = Vector2(300, 84)
	ok.size_flags_horizontal = Control.SIZE_SHRINK_CENTER
	ok.add_theme_font_size_override("font_size", 36)
	var bs := StyleBoxFlat.new()
	bs.bg_color = Color(1.0, 0.76, 0.22)
	bs.set_corner_radius_all(40)
	for s2 in ["normal", "hover", "pressed", "focus"]:
		ok.add_theme_stylebox_override(s2, bs)
	ok.add_theme_color_override("font_color", Color(0.4, 0.22, 0.05))
	ok.add_theme_color_override("font_hover_color", Color(0.4, 0.22, 0.05))
	ok.add_theme_color_override("font_pressed_color", Color(0.4, 0.22, 0.05))
	ok.pressed.connect(func() -> void:
		closed.emit()
		queue_free())
	v.add_child(ok)
	add_child(box)
	await get_tree().process_frame
	var h := box.size.y
	if center.y > 700:
		box.position.y = maxf(150.0, center.y - radius - 40.0 - h)
	else:
		box.position.y = minf(1260.0 - h, center.y + radius + 40.0)


func _process(_delta: float) -> void:
	var pulse := radius + 4.0 * sin(Time.get_ticks_msec() / 200.0)
	_mat.set_shader_parameter("radius", pulse)
