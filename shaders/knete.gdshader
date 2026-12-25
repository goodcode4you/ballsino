shader_type canvas_item;
// Knete/Sand: mask_tex ist die Maske (Alpha = Knete vorhanden).
// Farbe kommt aus einer kachelbaren Sandtextur, eingefaerbt mit `tint`.
// Am Rand wird es dunkler (Tiefe), an Oberkanten heller (Licht von oben).

uniform sampler2D mask_tex : filter_linear, repeat_disable;
uniform sampler2D sand_tex : repeat_enable, filter_linear_mipmap;
uniform vec4 tint : source_color = vec4(1.0, 0.72, 0.42, 1.0);
uniform vec2 field_size = vec2(720.0, 1280.0);
uniform float tex_scale = 200.0;
uniform float rim_px = 14.0;
// Welt-Look: Textur ist schon farbig (colored = 1) oder Graustufen zum Einfaerben (0)
uniform float colored = 0.0;
uniform vec4 rim_col : source_color = vec4(0.0, 0.0, 0.0, 1.0);
uniform float rim_amt = 0.32;
uniform vec4 top_col : source_color = vec4(1.0, 0.97, 0.9, 1.0);
uniform float top_amt = 0.35;
uniform float top_px = 7.0;
// unterhalb von grass_y (Pixel) wird die Oberkante nur heller statt top_col (Gras nur ganz oben)
uniform float grass_y = 100000.0;
uniform vec4 low_top_col : source_color = vec4(0.75, 0.6, 0.45, 1.0);

// Zweite Fassung einer Welt: Erde umfaerben wie in ton.gdshader
uniform bool ton_an = false;
uniform float ton_farbe = 0.0;
uniform vec3 ton_bereich = vec3(0.0, 0.5, 1.0);
uniform vec4 ton_dunkel : source_color = vec4(0.0, 0.0, 0.0, 1.0);
uniform vec4 ton_mitte : source_color = vec4(0.5, 0.5, 0.5, 1.0);
uniform vec4 ton_hell : source_color = vec4(1.0);

uniform float cell_px = 4.0;

float mask(vec2 uv) {
	return texture(mask_tex, uv).a;
}

// Weichgezeichnete Maske (3x3, Gewichte 1-2-1): macht aus den Rasterstufen runde Kanten.
float mask_smooth(vec2 uv, vec2 d) {
	float s = 4.0 * mask(uv);
	s += 2.0 * (mask(uv + vec2(d.x, 0.0)) + mask(uv - vec2(d.x, 0.0)) + mask(uv + vec2(0.0, d.y)) + mask(uv - vec2(0.0, d.y)));
	s += mask(uv + d) + mask(uv - d) + mask(uv + vec2(d.x, -d.y)) + mask(uv + vec2(-d.x, d.y));
	return s / 16.0;
}

void fragment() {
	vec2 px = 1.0 / field_size;
	float m = mask_smooth(UV, px * cell_px * 1.1);
	// schmaler Uebergang (etwa 1.5 Pixel) fuer eine glatte, saubere Kante
	float w = fwidth(m) * 0.75 + 0.001;
	float a = smoothstep(0.5 - w, 0.5 + w, m);
	if (a <= 0.001) {
		discard;
	}
	// Mittelwert der Maske in einem Ring: wie tief liegt dieser Punkt in der Knete?
	float acc = 0.0;
	for (int i = 0; i < 8; i++) {
		float ang = float(i) * 0.785398;
		acc += mask(UV + vec2(cos(ang), sin(ang)) * rim_px * px);
	}
	float depth = acc / 8.0;
	float rim = 1.0 - smoothstep(0.55, 1.0, depth);
	// Oberkante: oberhalb ist keine Knete mehr
	vec3 sand = texture(sand_tex, UV * field_size / tex_scale).rgb;
	if (ton_an) {
		float l = dot(sand, vec3(0.3, 0.59, 0.11));
		vec3 neu = mix(ton_dunkel.rgb, ton_mitte.rgb, smoothstep(ton_bereich.x, ton_bereich.y, l));
		neu = mix(neu, ton_hell.rgb, smoothstep(ton_bereich.y, ton_bereich.z, l));
		sand = clamp(neu + (sand - l) * ton_farbe, 0.0, 1.0);
	}
	// Oberkante leicht ausgefranst (Grasbueschel, Schneehaube)
	float jag = (sand.g - 0.5) * 6.0 + sin(UV.x * field_size.x * 0.35) * 2.0;
	float above = mask_smooth(UV - vec2(0.0, top_px + jag) * px, px * cell_px);
	float top = (1.0 - smoothstep(0.3, 0.7, above));

	vec3 col = mix(tint.rgb * (0.4 + 0.75 * sand), tint.rgb * sand, colored);
	col = mix(col, col * rim_col.rgb, rim_amt * rim);
	float is_grass = 1.0 - smoothstep(grass_y - 6.0, grass_y + 6.0, UV.y * field_size.y);
	vec3 tc = mix(low_top_col.rgb, top_col.rgb, is_grass);
	float ta = mix(min(top_amt, 0.45), top_amt, is_grass);
	col = mix(col, tc * (0.85 + 0.3 * sand.g), ta * top);
	COLOR = vec4(col, a);
}
