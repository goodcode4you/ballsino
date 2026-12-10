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
	float above = mask_smooth(UV - vec2(0.0, 7.0) * px, px * cell_px);
	float top = (1.0 - smoothstep(0.3, 0.7, above));

	vec3 sand = texture(sand_tex, UV * field_size / tex_scale).rgb;
	vec3 col = tint.rgb * (0.4 + 0.75 * sand);
	col *= 1.0 - 0.32 * rim;
	col = mix(col, vec3(1.0, 0.97, 0.9), 0.35 * top);
	COLOR = vec4(col, a);
}
