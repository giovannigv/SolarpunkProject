shader_type canvas_item;
// Chão de um pedaço: mistura o tile MORTO (metade esquerda do atlas) com o VIVO
// (mesma posição, metade direita) conforme a ecologia de cada célula.
// eco (32x32): R = vida, G = poluição, B = luz (Umbra), A = 1 se é água.

uniform sampler2D eco : filter_nearest;
uniform vec2 origin_px;
uniform float tile_px = 32.0;
uniform float cells = 32.0;
uniform float live_offset = 0.5;
uniform vec4 pollution_tint : source_color = vec4(0.37, 0.29, 0.43, 1.0);
uniform vec4 dirty_water : source_color = vec4(0.35, 0.29, 0.23, 1.0);
uniform vec4 umbra_tint : source_color = vec4(0.17, 0.21, 0.33, 1.0);

varying vec2 world_pos;
// Cor do vértice (modulate). No fragment, COLOR já vem multiplicado pela textura;
// usar COLOR ali elevaria a cor ao quadrado (chão escuro demais).
varying vec4 vertex_color;

void vertex() {
	world_pos = (MODEL_MATRIX * vec4(VERTEX, 0.0, 1.0)).xy;
	vertex_color = COLOR;
}

// Ordem de Bayer 4x4: a mistura sai em pontinhos, do jeito do pixel art.
float bayer(vec2 p) {
	int x = int(mod(p.x, 4.0));
	int y = int(mod(p.y, 4.0));
	int m[16] = int[](0, 8, 2, 10, 12, 4, 14, 6, 3, 11, 1, 9, 15, 7, 13, 5);
	return (float(m[y * 4 + x]) + 0.5) / 16.0;
}

void fragment() {
	vec2 local = world_pos - origin_px;
	vec2 cell = floor(local / tile_px);
	vec4 e = texture(eco, (cell + 0.5) / cells);
	vec4 dead = texture(TEXTURE, UV);
	vec4 live = texture(TEXTURE, UV + vec2(live_offset, 0.0));
	vec2 px = floor(local);
	vec4 c = e.r > bayer(px) ? live : dead;
	if (e.a > 0.5) {
		c.rgb = mix(c.rgb, dirty_water.rgb, e.g * 0.6);
	} else {
		c.rgb = mix(c.rgb, pollution_tint.rgb, e.g * 0.35);
	}
	c.rgb = mix(c.rgb, umbra_tint.rgb, (1.0 - e.b) * 0.7);
	COLOR = c * vertex_color;
}
