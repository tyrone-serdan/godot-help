shader_type spatial;

render_mode blend_mix, cull_back;

uniform sampler2D albedo_tex; // assign your texture in the material
uniform float alpha : hint_range(0.0, 1.0) = 1.0;

void fragment() {
    vec4 tex_color = texture(albedo_tex, UV);

    ALBEDO = tex_color.rgb;
    ALPHA = tex_color.a * alpha;
}