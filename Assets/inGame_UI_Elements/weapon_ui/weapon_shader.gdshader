shader_type canvas_item;

uniform vec4 outline_color : source_color = vec4(1.0, 1.0, 1.0, 1.0);
uniform vec4 fill_color : source_color = vec4(0.0, 0.0, 0.0, 1.0);
uniform float outline_thickness : hint_range(0.0, 10.0, 1.0) = 1.0;
uniform bool enable_fill = true;

uniform bool enable_reload = false;
uniform float reload_progress : hint_range(0.0, 1.0) = 0.0;
uniform vec4 reload_color : source_color = vec4(1.0, 1.0, 1.0, 0.6);
uniform float reload_edge_sharpness : hint_range(1.0, 20.0) = 8.0;

vec4 reload_highlight(vec4 current_pixel, vec2 uv, float progress) {
    
    float sweep = uv.x;

   
    float edge = smoothstep(progress, progress - (1.0 / reload_edge_sharpness), sweep);

   
    float mask = current_pixel.a;

    
    vec3 highlighted = mix(current_pixel.rgb, reload_color.rgb, edge * reload_color.a * mask);
    return vec4(highlighted, current_pixel.a);
}

void fragment() {
    vec4 current_pixel = texture(TEXTURE, UV);
    vec2 size = TEXTURE_PIXEL_SIZE * outline_thickness;

    float outline = texture(TEXTURE, UV + vec2(-size.x, 0.0)).a;
    outline += texture(TEXTURE, UV + vec2(0.0, size.y)).a;
    outline += texture(TEXTURE, UV + vec2(size.x, 0.0)).a;
    outline += texture(TEXTURE, UV + vec2(0.0, -size.y)).a;

    outline = min(1.0, outline) - current_pixel.a;

    vec4 color = current_pixel;
    if (enable_fill && current_pixel.a > 0.0) {
        color.rgb = fill_color.rgb;
    }

    
    if (enable_reload) {
        color = reload_highlight(color, UV, reload_progress);
    }

    vec4 final_color = mix(color, outline_color, outline);
    COLOR = vec4(final_color.rgb, clamp(outline + current_pixel.a, 0.0, 1.0));
}