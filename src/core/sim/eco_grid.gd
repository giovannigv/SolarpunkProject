class_name EcoGrid
extends RefCounted
## Grade ecológica: o mapa como números.
##
## Cada célula guarda seis camadas, todas de 0 a 1 (ver projeto-semente/03).
## É dado puro: não conhece cenas nem a tela (ADR-001). A tela só lê.

## Nomes das camadas, na ordem em que são salvas.
const LAYERS: Array[String] = [
	"fertility", "moisture", "pollution", "vegetation", "biodiversity", "light",
]

## Tipos de terreno (um byte por célula).
## SOIL: terra (planta, constrói, anda). WATER: água (anda devagar).
## ROCK: rocha/penhasco (bloqueia, nada cresce). TRAIL: trilha (anda, não planta).
enum Terrain { SOIL = 0, WATER = 1, ROCK = 2, TRAIL = 3 }

## Largura do mapa, em células.
var width: int
## Altura do mapa, em células.
var height: int

## Terreno de cada célula (valores de [enum Terrain]).
var terrain := PackedByteArray()
## Células do rio, em ordem da nascente até a foz (índices y * width + x).
var river := PackedInt32Array()

var _layers: Dictionary = {}  # String -> PackedFloat32Array


## Cria uma grade com todas as células iguais a [param initial] (camada -> valor).
func _init(p_width: int = 1, p_height: int = 1, initial: Dictionary = {}) -> void:
	assert(p_width > 0 and p_height > 0, "EcoGrid precisa de tamanho positivo")
	width = p_width
	height = p_height
	for layer in LAYERS:
		var data := PackedFloat32Array()
		data.resize(width * height)
		data.fill(clampf(float(initial.get(layer, 0.0)), 0.0, 1.0))
		_layers[layer] = data
	terrain.resize(width * height)
	terrain.fill(Terrain.SOIL)


## Diz se a célula (x, y) está dentro do mapa.
func in_bounds(x: int, y: int) -> bool:
	return x >= 0 and y >= 0 and x < width and y < height


## Diz se [param layer] é uma camada conhecida.
static func has_layer(layer: String) -> bool:
	return layer in LAYERS


## Lê o valor de uma camada numa célula.
func get_value(layer: String, x: int, y: int) -> float:
	assert(has_layer(layer), "camada desconhecida: %s" % layer)
	assert(in_bounds(x, y), "célula fora do mapa: %d, %d" % [x, y])
	return _layers[layer][y * width + x]


## Escreve um valor, sempre preso entre 0 e 1.
func set_value(layer: String, x: int, y: int, value: float) -> void:
	assert(has_layer(layer), "camada desconhecida: %s" % layer)
	assert(in_bounds(x, y), "célula fora do mapa: %d, %d" % [x, y])
	_layers[layer][y * width + x] = clampf(value, 0.0, 1.0)


## Soma [param delta] ao valor atual (o resultado continua entre 0 e 1).
func add_value(layer: String, x: int, y: int, delta: float) -> void:
	set_value(layer, x, y, get_value(layer, x, y) + delta)


## Índice linear da célula (x, y).
func index(x: int, y: int) -> int:
	return y * width + x


## Diz se a célula é água.
func is_water(x: int, y: int) -> bool:
	return terrain[y * width + x] == Terrain.WATER


## Diz se a célula é rocha (ninguém passa).
func is_blocked(x: int, y: int) -> bool:
	return terrain[y * width + x] == Terrain.ROCK


## Terreno da célula (valor de [enum Terrain]).
func terrain_at(x: int, y: int) -> int:
	return terrain[y * width + x]


## Devolve a camada inteira (cópia barata: só copia se for alterada).
## Para sistemas que percorrem o mapa todo; devolva com [method set_layer].
func get_layer(layer: String) -> PackedFloat32Array:
	return _layers[layer]


## Substitui a camada inteira. Os valores precisam já estar entre 0 e 1.
func set_layer(layer: String, data: PackedFloat32Array) -> void:
	assert(data.size() == width * height, "tamanho errado para a camada %s" % layer)
	_layers[layer] = data


## Média de uma camada nas células de terra (a água não conta).
func land_average(layer: String) -> float:
	var data: PackedFloat32Array = _layers[layer]
	var total := 0.0
	var count := 0
	for i in data.size():
		if terrain[i] == Terrain.SOIL:
			total += data[i]
			count += 1
	return total / float(maxi(count, 1))


## Média de uma camada no mapa inteiro.
func average(layer: String) -> float:
	var data: PackedFloat32Array = _layers[layer]
	var total := 0.0
	for v in data:
		total += v
	return total / float(data.size())


## Converte para dicionário salvável. As camadas viram bytes em base64:
## é compacto e guarda o valor exato (o JSON arredondaria os números).
func to_dict() -> Dictionary:
	var layers := {}
	for layer in LAYERS:
		var data: PackedFloat32Array = _layers[layer]
		layers[layer] = Marshalls.raw_to_base64(data.to_byte_array())
	return {
		"width": width,
		"height": height,
		"layers": layers,
		"terrain": Marshalls.raw_to_base64(terrain),
		"river": Array(river),
	}


## Reconstrói a grade a partir de [method to_dict]. Devolve null se o dado estiver errado.
static func from_dict(d: Dictionary) -> EcoGrid:
	var w := int(d.get("width", 0))
	var h := int(d.get("height", 0))
	var layers: Variant = d.get("layers")
	if w <= 0 or h <= 0 or not layers is Dictionary:
		return null
	var grid := EcoGrid.new(w, h)
	for layer in LAYERS:
		if not layers.has(layer):
			return null
		var data := Marshalls.base64_to_raw(str(layers[layer])).to_float32_array()
		if data.size() != w * h:
			return null
		grid._layers[layer] = data
	var t := Marshalls.base64_to_raw(str(d.get("terrain", "")))
	if t.size() != w * h:
		return null
	grid.terrain = t
	var r: Variant = d.get("river", [])
	if not r is Array:
		return null
	for cell: Variant in r:
		var i := int(cell)
		if i < 0 or i >= w * h:
			return null
		grid.river.append(i)
	return grid
