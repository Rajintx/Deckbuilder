shader_type canvas_item;

uniform float shine_strength : hint_range(0.0, 1.0) = 0.3;
uniform float shine_speed : hint_range(0.0, 10.0) = 2.0;
uniform vec2 shine_position : hint_range(0.0, 1.0) = vec2(0.3, 0.3);
uniform float shine_size : hint_range(0.0, 1.0) = 0.15;

void fragment() {
	vec4 color = texture(TEXTURE, UV);
	
	// Calculate distance from shine position
	float dist = distance(UV, shine_position);
	
	// Create shine effect
	float shine = 0.0;
	if (dist < shine_size) {
		shine = (1.0 - dist / shine_size) * shine_strength;
	}
	
	// Add time-based animation
	shine *= (sin(TIME * shine_speed) * 0.5 + 0.5);
	
	// Apply shine to color
	color.rgb += vec3(shine);
	
	COLOR = color;
}