shader_type canvas_item;

// Tu pourras modifier ce chiffre directement dans l'inspecteur !
uniform float radius_scale : hint_range(0.0, 1.0) = 0.1;

void fragment() {
    vec4 color = texture(TEXTURE, UV);
    vec2 size = vec2(1.0) / TEXTURE_PIXEL_SIZE;
    float ratio = size.x / size.y;

    // Calcul pour faire des coins ronds même si l'image est rectangulaire
    vec2 pos = UV - 0.5;
    pos.x *= ratio;

    vec2 corner_pos = vec2(0.5) - radius_scale;
    corner_pos.x *= ratio;

    vec2 dist = abs(pos) - corner_pos;
    float d = length(max(dist, 0.0));

    // Si on est en dehors du rayon, on rend transparent
    if (d > radius_scale) {
        color.a = 0.0;
    }

    COLOR = color;
}