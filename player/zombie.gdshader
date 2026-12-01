shader_type canvas_item;

uniform sampler2D screen: hint_screen_texture;
uniform float pixel_count = 1920;

void fragment() {
	vec2 pix_uv = round(UV * pixel_count) / pixel_count;
	vec4 color = texture(screen, pix_uv);
	
	COLOR = color;
}