shader_type spatial;
render_mode blend_mix, depth_draw_never, cull_disabled;

uniform sampler2D overlay_texture;
uniform vec2 offset = vec2(0.0);

void fragment(){
	vec2 uv = UV + offset;
	ALBEDO = texture(overlay_texture,uv).rgb;
}