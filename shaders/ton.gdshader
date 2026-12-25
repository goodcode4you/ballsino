shader_type canvas_item;
// Faerbt ein Hintergrundbild um: dunkle, mittlere und helle Stellen bekommen
// je eine neue Farbe. So wird aus einer Welt eine zweite, ohne neues Bild.

uniform vec3 bereich = vec3(0.0, 0.5, 1.0); // Helligkeit der drei Stellen im Bild
uniform vec4 dunkel : source_color = vec4(0.0, 0.0, 0.0, 1.0);
uniform vec4 mitte : source_color = vec4(0.5, 0.5, 0.5, 1.0);
uniform vec4 hell : source_color = vec4(1.0);
uniform float farbe = 0.0; // wie viel von der alten Farbe dazukommt (0 = nichts)

void fragment() {
	float l = dot(COLOR.rgb, vec3(0.3, 0.59, 0.11));
	vec3 neu = mix(dunkel.rgb, mitte.rgb, smoothstep(bereich.x, bereich.y, l));
	neu = mix(neu, hell.rgb, smoothstep(bereich.y, bereich.z, l));
	COLOR.rgb = clamp(neu + (COLOR.rgb - l) * farbe, 0.0, 1.0);
}
