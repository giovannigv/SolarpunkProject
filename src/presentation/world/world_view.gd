class_name WorldView
extends Node2D
@warning_ignore_start("integer_division")
## Desenha o mundo em pedaços: um TileMapLayer por pedaço perto da câmera.
## Pedaços que saem de perto são apagados da tela (a simulação continua com eles).
##
## O chão usa o atlas chao.png: pedaços pintados copiam os tiles da região;
## os gerados escolhem o tile pelos cantos ([ChunkGen], [TileLayout]).
## O shader chao.gdshader mistura morto e vivo pela ecologia de cada célula.
## Só lê a simulação; nunca a altera (ADR-001).

const SHADER := preload("res://src/presentation/world/chao.gdshader")
## Quantos pedaços novos montar por quadro (evita travadinhas).
const BUILD_PER_FRAME := 2

## Tamanho de uma célula em pixels.
var tile_size := 32
## Vegetação a partir da qual a planta é árvore (só visual).
var mature_at := 0.6
## O mundo da simulação.
var world: EcoWorld
## Regiões pintadas (pode ser null).
var regions: RegionLibrary

var _tileset: TileSet
## O chão de todos os pedaços fica aqui; as plantas vão como sprites para o
## grupo "Plantas" do nó Profundidade (ordenadas por y junto com casas e gente).
var _ground_root: Node2D
var _plants: SpritePool
var _plants_dirty := true
var _nodes: Dictionary = {}  # Vector2i -> _Chunk


class _Chunk:
	extends Node2D
	var key: Vector2i
	var layer: TileMapLayer
	var image: Image
	var texture: ImageTexture


func _ready() -> void:
	_tileset = load(TileLayout.TILESET_PATH)
	_ground_root = Node2D.new()
	_ground_root.name = "Chao"
	add_child(_ground_root)


## Troca o mundo (partida nova ou save carregado).
func set_world(p_world: EcoWorld) -> void:
	world = p_world
	for key: Vector2i in _nodes.keys():
		_nodes[key].queue_free()
	_nodes.clear()
	_plants_dirty = true


## Mantém montados só os pedaços que aparecem em [param view_rect] (pixels do mundo), com folga.
func update_visible(view_rect: Rect2) -> void:
	if world == null:
		return
	var cs_px := float(_chunk_cells() * tile_size)
	var r := view_rect.grow(cs_px * 0.5)
	var wanted: Dictionary = {}
	for key: Vector2i in world.chunks.keys():
		var origin := Vector2(world.chunk_origin(key)) * tile_size
		if r.intersects(Rect2(origin, Vector2(cs_px, cs_px))):
			wanted[key] = true
	for key: Vector2i in _nodes.keys():
		if not wanted.has(key):
			_nodes[key].queue_free()
			_nodes.erase(key)
			_plants_dirty = true
	var built := 0
	for key: Vector2i in wanted:
		if _nodes.has(key):
			continue
		if built >= BUILD_PER_FRAME:
			break
		_nodes[key] = _build(key)
		built += 1
	if _plants_dirty:
		_rebuild_plants()


## Atualiza cores e plantas dos pedaços montados (chame quando passa um dia ou muda algo).
func refresh() -> void:
	for key: Vector2i in _nodes:
		_paint_eco(_nodes[key])
	_rebuild_plants()


## Quantos pedaços estão montados na tela agora.
func built_count() -> int:
	return _nodes.size()


func _chunk_cells() -> int:
	return world.bounds.size.x if world.bounded else world.chunk_size


func _build(key: Vector2i) -> _Chunk:
	var c := _Chunk.new()
	c.key = key
	c.name = "Pedaco_%d_%d" % [key.x, key.y]
	var origin := world.chunk_origin(key)
	c.position = Vector2(origin) * tile_size
	var g: EcoGrid = world.chunks[key]
	c.layer = TileMapLayer.new()
	c.layer.tile_set = _tileset
	c.layer.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
	c.add_child(c.layer)
	if regions != null and not world.bounded and regions.is_painted(key):
		var src := regions.layer_for(key)
		for ly in g.height:
			for lx in g.width:
				var at := origin + Vector2i(lx, ly)
				var sid := src.get_cell_source_id(at)
				if sid >= 0:
					c.layer.set_cell(Vector2i(lx, ly), sid, src.get_cell_atlas_coords(at), src.get_cell_alternative_tile(at))
				else:
					c.layer.set_cell(Vector2i(lx, ly), 0, Vector2i(_variant(at), 0))
	else:
		_fill_from_terrain(c, g, origin, key)
	c.image = Image.create(g.width, g.height, false, Image.FORMAT_RGBA8)
	c.texture = ImageTexture.create_from_image(c.image)
	var mat := ShaderMaterial.new()
	mat.shader = SHADER
	mat.set_shader_parameter("eco", c.texture)
	mat.set_shader_parameter("origin_px", c.position)
	mat.set_shader_parameter("tile_px", float(tile_size))
	mat.set_shader_parameter("cells", float(g.width))
	c.layer.material = mat
	_ground_root.add_child(c)
	_plants_dirty = true
	_paint_eco(c)
	return c


## Pedaço gerado: tiles pelos cantos do gerador. No mapa limitado (sem cantos),
## usa o terreno da própria célula como os 4 cantos.
func _fill_from_terrain(c: _Chunk, g: EcoGrid, origin: Vector2i, key: Vector2i) -> void:
	var cs := g.width
	var verts := PackedByteArray()
	if not world.bounded:
		verts = ChunkGen.chunk_vertices(world.world_seed, world.config, key, cs)
	for ly in g.height:
		for lx in g.width:
			var corners: PackedByteArray
			if verts.is_empty():
				var t := g.terrain_at(lx, ly)
				corners = PackedByteArray([t, t, t, t])
			else:
				var i := ly * (cs + 1) + lx
				corners = ChunkGen.resolve_corners(PackedByteArray([verts[i], verts[i + 1], verts[i + cs + 1], verts[i + cs + 2]]))
			c.layer.set_cell(Vector2i(lx, ly), 0, TileLayout.coords_for(corners, _variant(origin + Vector2i(lx, ly))))


func _variant(cell: Vector2i) -> int:
	return posmod(hash(cell), TileLayout.SOIL_VARIANTS)


## Escreve a textura da ecologia: R vida, G poluição, B luz, A água.
func _paint_eco(c: _Chunk) -> void:
	var g: EcoGrid = world.chunks.get(c.key)
	if g == null:
		return
	var fert := g.get_layer("fertility")
	var veg := g.get_layer("vegetation")
	var bio := g.get_layer("biodiversity")
	var pol := g.get_layer("pollution")
	var light := g.get_layer("light")
	var bytes := PackedByteArray()
	bytes.resize(fert.size() * 4)
	for i in fert.size():
		var life: float
		var water := g.terrain[i] == EcoGrid.Terrain.WATER
		match g.terrain[i]:
			EcoGrid.Terrain.WATER:
				life = 1.0 - pol[i] * 1.6
			EcoGrid.Terrain.SOIL:
				life = fert[i] * 1.3 + veg[i] * 0.5 + bio[i] * 0.5 - pol[i] * 0.9
			_:
				life = (0.3 - pol[i]) / 0.3
		bytes[i * 4] = int(clampf(life, 0.0, 1.0) * 255.0)
		bytes[i * 4 + 1] = int(pol[i] * 255.0)
		bytes[i * 4 + 2] = int(light[i] * 255.0)
		bytes[i * 4 + 3] = 255 if water else 0
	c.image.set_data(g.width, g.height, false, Image.FORMAT_RGBA8, bytes)
	c.texture.update(c.image)


## Põe uma muda, arbusto ou árvore em cada célula com vegetação dos pedaços montados.
## Pés no meio da borda de baixo da célula; metade das plantas sai espelhada para variar.
func _rebuild_plants() -> void:
	_plants_dirty = false
	if _plants == null:
		_plants = SpriteUtil.depth_pool(self, "Plantas")
	var tree := SpriteUtil.tex("nature/nature_arvore_adulta.png")
	var bush := SpriteUtil.tex("nature/nature_planta_arbusto.png")
	var sprout := SpriteUtil.tex("nature/nature_planta_muda.png")
	_plants.begin()
	for key: Vector2i in _nodes:
		var g: EcoGrid = world.chunks.get(key)
		if g == null:
			continue
		var origin := Vector2(world.chunk_origin(key)) * tile_size
		var veg := g.get_layer("vegetation")
		for i in veg.size():
			var v := veg[i]
			if v <= 0.0:
				continue
			var x := i % g.width
			var y := i / g.width
			var feet := origin + Vector2(x * tile_size + tile_size / 2, y * tile_size + tile_size)
			var flip := (x * 7 + y * 13) % 2 == 0
			if v >= mature_at:
				if tree != null:
					_plants.put(tree, feet, Color.WHITE, flip)
			elif v >= 0.2:
				if bush != null:
					# O arbusto cresce de 70% a 100% conforme a vegetação.
					var k := lerpf(0.7, 1.0, clampf((v - 0.2) / maxf(mature_at - 0.2, 0.01), 0.0, 1.0))
					_plants.put(bush, feet, Color.WHITE, flip, k)
			elif sprout != null:
				_plants.put(sprout, feet + Vector2(0, -4), Color.WHITE, flip)
	_plants.finish()
