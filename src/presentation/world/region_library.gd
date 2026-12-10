class_name RegionLibrary
extends RefCounted
## Regiões pintadas à mão (cenas com um TileMapLayer chamado "Chao").
##
## Você pinta o chão no editor, em coordenadas do mundo (a célula 0,0 é a chegada
## dos caídos, perto do centro do pedaço 0,0). Um pedaço com QUALQUER célula pintada
## vira "pedaço pintado": as células sem tile nele contam como terra.
## Pedaços sem nada pintado são feitos pelo gerador procedural ([ChunkGen]).
##
## O terreno de cada tile vem do dado "terreno" do TileSet (0 terra, 1 água, 2 rocha, 3 trilha).

var _layers: Array[TileMapLayer] = []
var _painted: Dictionary = {}  # Vector2i (pedaço) -> índice da camada em _layers
var _chunk_size := 32


## Carrega as cenas das regiões (lista em world.json, world.regions).
func load_regions(paths: Array, chunk_size: int) -> void:
	_chunk_size = chunk_size
	for path: String in paths:
		if not ResourceLoader.exists(path):
			push_warning("RegionLibrary: região não encontrada: %s" % path)
			continue
		var root: Node = (load(path) as PackedScene).instantiate()
		var layer := root.get_node_or_null("Chao") as TileMapLayer
		if layer == null:
			push_warning("RegionLibrary: %s não tem um TileMapLayer chamado Chao" % path)
			root.free()
			continue
		root.remove_child(layer)
		root.free()
		var index := _layers.size()
		_layers.append(layer)
		for cell in layer.get_used_cells():
			_painted[Vector2i(floori(float(cell.x) / chunk_size), floori(float(cell.y) / chunk_size))] = index


## Libera as camadas (chame ao sair).
func free_all() -> void:
	for layer in _layers:
		layer.free()
	_layers.clear()
	_painted.clear()


## Diz se o pedaço tem algo pintado à mão.
func is_painted(key: Vector2i) -> bool:
	return _painted.has(key)


## A camada pintada que cobre o pedaço (ou null).
func layer_for(key: Vector2i) -> TileMapLayer:
	return _layers[_painted[key]] if _painted.has(key) else null


## Terreno das células do pedaço pintado, linha por linha.
func terrain_for(key: Vector2i) -> PackedByteArray:
	var cs := _chunk_size
	var out := PackedByteArray()
	out.resize(cs * cs)
	out.fill(EcoGrid.Terrain.SOIL)
	var layer := layer_for(key)
	var origin := key * cs
	for ly in cs:
		for lx in cs:
			var td := layer.get_cell_tile_data(origin + Vector2i(lx, ly))
			if td != null:
				out[ly * cs + lx] = int(td.get_custom_data("terreno"))
	return out


## Provider para o [EcoWorld]: pedaço pintado vira grade; senão devolve null (usa o gerador).
func make_chunk(world: EcoWorld, key: Vector2i) -> EcoGrid:
	if not is_painted(key):
		return null
	return ChunkGen.grid_from_terrain(world, key, terrain_for(key))
