// Stylized Winter Pack - foliage wind for Godot 4.
// Create a ShaderMaterial with this shader, set "palette" to WinterPalette.png and
// "model_height" to the model's height in metres (catalog.json lists every size),
// then use it as the material override on pines, frozen tree, bushes, grass and reeds.
shader_type spatial;

uniform sampler2D palette : source_color, filter_linear;
uniform float model_height = 4.0;
uniform float wind_strength = 0.12;
uniform float wind_speed = 1.4;
uniform vec2 wind_direction = vec2(1.0, 0.3);

void vertex() {
	float mask = clamp(VERTEX.y / max(model_height, 0.01), 0.0, 1.0);
	mask *= mask;
	vec3 world = (MODEL_MATRIX * vec4(VERTEX, 1.0)).xyz;
	float t = TIME * wind_speed + world.x * 0.35 + world.z * 0.25;
	float sway = (sin(t) + 0.5 * sin(t * 2.3)) * wind_strength * mask;
	VERTEX.xz += normalize(wind_direction) * sway;
}

void fragment() {
	ALBEDO = texture(palette, UV).rgb;
	ROUGHNESS = 0.85;
}
