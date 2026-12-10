class_name GridView
extends Node2D
## Mapa de calor de uma camada (ferramenta de debug, tecla Tab: preto = 0, cor cheia = 1).
## O chão normal agora é o [WorldView]. Só lê a simulação; nunca a altera (ADR-001).

const _GRID_LINE := Color(0, 0, 0, 0.10)
## Cor cheia de cada camada no mapa de calor, na ordem de [constant EcoGrid.LAYERS].
const _HEAT_COLORS: Array[Color] = [
	Color("c8a060"), Color("4aa8ff"), Color("c040ff"), Color("50d050"), Color("ffd040"), Color("ffffff"),
]

## Tamanho de uma célula na tela, em pixels.
var tile_size: int = 32
## Sem uso desde o mundo em pedaços (as plantas são desenhadas pelo WorldView).
var mature_at := 0.6
## -1 = desligado (o chão é o WorldView); 0..5 = mapa de calor da camada EcoGrid.LAYERS[heat_layer].
var heat_layer := -1:
	set(value):
		heat_layer = value
		queue_redraw()
## O mundo que está sendo desenhado.
var grid: EcoWorld:
	set(value):
		grid = value
		queue_redraw()
## Área visível (pixels do mundo): só os pedaços dentro dela são desenhados.
var view_rect := Rect2()


## Converte uma posição no mundo (pixels) para a célula. Pode cair fora do mundo carregado.
func cell_at(world_position: Vector2) -> Vector2i:
	var local := to_local(world_position)
	return Vector2i(floori(local.x / tile_size), floori(local.y / tile_size))


## Passa para a próxima visão: desligado → cada camada → desligado.
func cycle_view() -> void:
	heat_layer = heat_layer + 1 if heat_layer < EcoGrid.LAYERS.size() - 1 else -1


func _draw() -> void:
	if grid == null or heat_layer < 0:
		return
	var layer := EcoGrid.LAYERS[heat_layer]
	for key: Vector2i in grid.chunks:
		var g: EcoGrid = grid.chunks[key]
		var origin := grid.chunk_origin(key)
		var chunk_rect := Rect2(Vector2(origin) * tile_size, Vector2(g.width, g.height) * tile_size)
		if view_rect.size != Vector2.ZERO and not view_rect.intersects(chunk_rect):
			continue
		var heat := g.get_layer(layer)
		for y in g.height:
			for x in g.width:
				var color := Color.BLACK.lerp(_HEAT_COLORS[heat_layer], heat[y * g.width + x])
				color.a = 0.85
				var rect := Rect2((origin.x + x) * tile_size, (origin.y + y) * tile_size, tile_size, tile_size)
				draw_rect(rect, color)
				draw_rect(rect, _GRID_LINE, false, 1.0)
