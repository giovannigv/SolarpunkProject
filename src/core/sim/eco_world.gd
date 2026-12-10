class_name EcoWorld
extends RefCounted
## O mundo como pedaços (chunks) de grade ecológica.
##
## Cada pedaço é uma [EcoGrid] de chunk_size × chunk_size células. As células
## usam coordenadas do mundo (podem ser negativas): o pedaço (cx, cy) cobre
## x de cx*chunk_size até cx*chunk_size + chunk_size - 1, e o mesmo para y.
##
## Dois modos:
## - Infinito (o jogo): pedaços são criados sob demanda pelo [member provider]
##   (região pintada à mão ou gerador procedural). Só os pedaços "ativos"
##   (perto do caído e da vila) rodam a ecologia em detalhe; os outros dormem
##   e fazem um resumo quando acordam (ver [WorldStreaming]).
## - Limitado (testes e saves antigos): um pedaço só, do tamanho do mapa,
##   sempre ativo. Funciona igual à grade de antes.
##
## Dado puro (ADR-001): o provider é um Callable que a tela pode trocar,
## mas o que ele devolve vira dado salvo, então o save não depende da cena.

## Lado de um pedaço, em células (modo infinito).
var chunk_size: int = 32
## true = mapa limitado de um pedaço só (ver [member bounds]).
var bounded := false
## Área do mapa limitado, em células. Sem uso no modo infinito.
var bounds := Rect2i()
## Pedaços criados até agora: Vector2i -> EcoGrid.
var chunks: Dictionary = {}
## Último dia em que cada pedaço rodou a ecologia: Vector2i -> int.
var last_day: Dictionary = {}
## Pedaços ativos agora, em ordem fixa (não vai para o save; recalculado).
var active: Array[Vector2i] = []
## Quem cria um pedaço novo: Callable(EcoWorld, Vector2i) -> EcoGrid.
## Não vai para o save. Se estiver vazio, usa o [ChunkGen].
var provider: Callable
## Semente e config usados pelo gerador padrão (não vão para o save: vêm da partida).
var world_seed: int = 0
var config: Dictionary = {}
## Células sólidas que não são rocha (prédios de Riverfield). Não vai para o save:
## [Settlements] marca de novo ao abrir.
var solids: Dictionary = {}


## Mundo limitado de um pedaço só, a partir de uma grade pronta.
static func from_grid(grid: EcoGrid) -> EcoWorld:
	var w := EcoWorld.new()
	w.bounded = true
	w.bounds = Rect2i(0, 0, grid.width, grid.height)
	w.chunks[Vector2i.ZERO] = grid
	w.last_day[Vector2i.ZERO] = 0
	w.active = [Vector2i.ZERO]
	return w


## Mundo infinito vazio (os pedaços aparecem com [method ensure_chunk]).
static func infinite(p_chunk_size: int, p_seed: int, p_config: Dictionary) -> EcoWorld:
	var w := EcoWorld.new()
	w.chunk_size = maxi(p_chunk_size, 4)
	w.world_seed = p_seed
	w.config = p_config
	return w


# --- Coordenadas -------------------------------------------------------------

## Pedaço que contém a célula (x, y).
func chunk_of(x: int, y: int) -> Vector2i:
	if bounded:
		return Vector2i.ZERO
	return Vector2i(floori(float(x) / chunk_size), floori(float(y) / chunk_size))


## Primeira célula (canto de cima, à esquerda) do pedaço.
func chunk_origin(key: Vector2i) -> Vector2i:
	if bounded:
		return bounds.position
	return key * chunk_size


func _local(x: int, y: int) -> Vector2i:
	if bounded:
		return Vector2i(x - bounds.position.x, y - bounds.position.y)
	return Vector2i(posmod(x, chunk_size), posmod(y, chunk_size))


## Diz se a célula existe agora (pedaço já criado / dentro do mapa limitado).
func in_bounds(x: int, y: int) -> bool:
	if bounded:
		return bounds.has_point(Vector2i(x, y))
	return chunks.has(chunk_of(x, y))


## A grade do pedaço da célula (ou null se o pedaço ainda não existe).
func grid_at(x: int, y: int) -> EcoGrid:
	if bounded:
		return chunks[Vector2i.ZERO] if bounds.has_point(Vector2i(x, y)) else null
	return chunks.get(chunk_of(x, y))


# --- Leitura e escrita por célula (mesma interface da EcoGrid) ---------------

## Lê o valor de uma camada numa célula.
func get_value(layer: String, x: int, y: int) -> float:
	var g := grid_at(x, y)
	assert(g != null, "célula fora do mundo carregado: %d, %d" % [x, y])
	var l := _local(x, y)
	return g.get_value(layer, l.x, l.y)


## Escreve um valor, sempre preso entre 0 e 1.
func set_value(layer: String, x: int, y: int, value: float) -> void:
	var g := grid_at(x, y)
	assert(g != null, "célula fora do mundo carregado: %d, %d" % [x, y])
	var l := _local(x, y)
	g.set_value(layer, l.x, l.y, value)


## Soma [param delta] ao valor atual.
func add_value(layer: String, x: int, y: int, delta: float) -> void:
	set_value(layer, x, y, get_value(layer, x, y) + delta)


## Diz se a célula é água.
func is_water(x: int, y: int) -> bool:
	return terrain_at(x, y) == EcoGrid.Terrain.WATER


## Diz se a célula bloqueia a passagem (rocha, ou pedaço que ainda não existe).
func is_blocked(x: int, y: int) -> bool:
	if not in_bounds(x, y):
		return true
	if not solids.is_empty() and solids.has(Vector2i(x, y)):
		return true
	return terrain_at(x, y) == EcoGrid.Terrain.ROCK


## Terreno da célula (valor de [enum EcoGrid.Terrain]).
func terrain_at(x: int, y: int) -> int:
	var g := grid_at(x, y)
	assert(g != null, "célula fora do mundo carregado: %d, %d" % [x, y])
	var l := _local(x, y)
	return g.terrain_at(l.x, l.y)


## Muda o terreno de uma célula (ferramentas e testes).
func set_terrain(x: int, y: int, t: int) -> void:
	var g := grid_at(x, y)
	var l := _local(x, y)
	g.terrain[g.index(l.x, l.y)] = t


## Diz se dá para plantar na célula (terra comum).
func can_grow(x: int, y: int) -> bool:
	if not solids.is_empty() and solids.has(Vector2i(x, y)):
		return false
	return in_bounds(x, y) and terrain_at(x, y) == EcoGrid.Terrain.SOIL


## "Nenhuma célula": as coordenadas podem ser negativas, então -1 não serve de aviso.
const NO_CELL := Vector2i(-2147483647, -2147483647)


## Chave de texto de uma célula, para dicionários salvos ("x,y").
static func cell_key(x: int, y: int) -> String:
	return "%d,%d" % [x, y]


# --- Pedaços -----------------------------------------------------------------

## Garante que o pedaço existe (cria pelo provider se preciso). Devolve a grade.
func ensure_chunk(key: Vector2i, day: int = 0) -> EcoGrid:
	if bounded:
		return chunks.get(Vector2i.ZERO)
	if chunks.has(key):
		return chunks[key]
	var g: EcoGrid
	if provider.is_valid():
		g = provider.call(self, key)
	if g == null:
		g = ChunkGen.make_chunk(self, key)
	chunks[key] = g
	last_day[key] = day
	return g


## Garante os pedaços num raio (em pedaços) em volta da célula.
func ensure_around(cell: Vector2i, radius: int, day: int = 0) -> void:
	if bounded:
		return
	var c := chunk_of(cell.x, cell.y)
	for dy in range(-radius, radius + 1):
		for dx in range(-radius, radius + 1):
			ensure_chunk(c + Vector2i(dx, dy), day)


## Pedaços criados, em ordem fixa (y, depois x). Importa para o sorteio ser igual.
func sorted_keys() -> Array[Vector2i]:
	var keys: Array[Vector2i] = []
	for k: Vector2i in chunks.keys():
		keys.append(k)
	keys.sort_custom(func(a: Vector2i, b: Vector2i) -> bool: return a.y < b.y or (a.y == b.y and a.x < b.x))
	return keys


# --- Compatibilidade com a grade única (modo limitado) -----------------------
# Os testes e ferramentas antigas leem a grade como um todo. Só valem no modo limitado.

## A grade inteira (só no modo limitado).
func single() -> EcoGrid:
	assert(bounded, "single() só existe no mapa limitado")
	return chunks[Vector2i.ZERO]


var width: int:
	get: return bounds.size.x if bounded else 0
var height: int:
	get: return bounds.size.y if bounded else 0
var terrain: PackedByteArray:
	get: return single().terrain
var river: PackedInt32Array:
	get: return single().river


func index(x: int, y: int) -> int:
	return single().index(x, y)


func get_layer(layer: String) -> PackedFloat32Array:
	return single().get_layer(layer)


func set_layer(layer: String, data: PackedFloat32Array) -> void:
	single().set_layer(layer, data)


## Média de uma camada nas células de terra de todos os pedaços ativos.
func land_average(layer: String) -> float:
	var total := 0.0
	var count := 0
	for key in (active if not active.is_empty() else sorted_keys()):
		var g: EcoGrid = chunks[key]
		var data := g.get_layer(layer)
		for i in data.size():
			if g.terrain[i] != EcoGrid.Terrain.WATER:
				total += data[i]
				count += 1
	return total / float(maxi(count, 1))


## Média de uma camada em todos os pedaços ativos.
func average(layer: String) -> float:
	var total := 0.0
	var count := 0
	for key in (active if not active.is_empty() else sorted_keys()):
		var data: PackedFloat32Array = chunks[key].get_layer(layer)
		for v in data:
			total += v
		count += data.size()
	return total / float(maxi(count, 1))


# --- Save ----------------------------------------------------------------------

## Converte para dicionário salvável. Salva todos os pedaços já criados.
func to_dict() -> Dictionary:
	if bounded:
		return {
			"bounded": true,
			"bounds": [bounds.position.x, bounds.position.y, bounds.size.x, bounds.size.y],
			"chunks": [{"x": 0, "y": 0, "last_day": int(last_day.get(Vector2i.ZERO, 0)), "grid": single().to_dict()}],
		}
	var list := []
	for key in sorted_keys():
		list.append({"x": key.x, "y": key.y, "last_day": int(last_day.get(key, 0)), "grid": chunks[key].to_dict()})
	return {"bounded": false, "chunk_size": chunk_size, "chunks": list}


## Reconstrói a partir de [method to_dict]. Devolve null se o dado estiver errado.
static func from_dict(d: Dictionary) -> EcoWorld:
	var list: Variant = d.get("chunks")
	if not list is Array:
		return null
	var w := EcoWorld.new()
	w.bounded = bool(d.get("bounded", false))
	w.chunk_size = int(d.get("chunk_size", 32))
	for entry: Variant in list:
		if not entry is Dictionary or not entry.get("grid") is Dictionary:
			return null
		var g := EcoGrid.from_dict(entry.grid)
		if g == null:
			return null
		var key := Vector2i(int(entry.get("x", 0)), int(entry.get("y", 0)))
		if not w.bounded and (g.width != w.chunk_size or g.height != w.chunk_size):
			return null
		w.chunks[key] = g
		w.last_day[key] = int(entry.get("last_day", 0))
	if w.bounded:
		var b: Variant = d.get("bounds")
		if not b is Array or b.size() != 4 or not w.chunks.has(Vector2i.ZERO):
			return null
		w.bounds = Rect2i(int(b[0]), int(b[1]), int(b[2]), int(b[3]))
		if w.bounds.size != Vector2i(w.single().width, w.single().height):
			return null
		w.active = [Vector2i.ZERO]
	return w
