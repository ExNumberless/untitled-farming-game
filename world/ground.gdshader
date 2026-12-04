shader_type spatial;
// Colors the ground as a subtle checkerboard, so the grid's tiles are easy to count.

uniform vec3 color_a : source_color = vec3(0.42, 0.62, 0.30);
uniform vec3 color_b : source_color = vec3(0.46, 0.66, 0.33);

varying vec3 world_position;

void vertex() {
	world_position = (MODEL_MATRIX * vec4(VERTEX, 1.0)).xyz;
}

void fragment() {
	vec2 cell = floor(world_position.xz);
	ALBEDO = mix(color_a, color_b, mod(cell.x + cell.y, 2.0));
	ROUGHNESS = 1.0;
}
