shader_type canvas_item;

uniform float scroll_offset = 0.0;

void fragment() {
    vec2 uv = UV;

    // Scroll only on Y
    uv.y += scroll_offset;

    // Repeat texture cleanly
    uv.y = fract(uv.y);

    COLOR = texture(TEXTURE, uv);
}