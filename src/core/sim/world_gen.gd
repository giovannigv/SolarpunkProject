class_name WorldGen
extends RefCounted
@warning_ignore_start("integer_division")
## Cria o mundo inicial a partir da configuração e de uma semente.
##
## Etapa 1: um vale morto, com um pouco de variação sorteada no solo, e um rio
## que desce do norte para o sul vindo de uma nascente poluída (a ruína dos Strata
## que ainda vaza). Mesma config + mesma semente = mesmo mundo.


## Gera um [WorldState] novo.
##
## Se a config tiver "grid" (largura e altura), o mapa é limitado, de um pedaço só
## (testes). Senão o mundo é infinito, em pedaços ([EcoWorld], [ChunkGen]):
## [param provider] pode trocar o gerador (ex.: regiões pintadas à mão).
static func generate(config: Dictionary, world_seed: int, provider: Callable = Callable()) -> WorldState:
	var s := WorldState.new()
	s.world_seed = world_seed
	s.rng.seed = world_seed
	if not config.has("grid"):
		var wc: Dictionary = config.get("world", {})
		s.grid = EcoWorld.infinite(int(wc.get("chunk_size", 32)), world_seed, config)
		s.grid.provider = provider
		var cs := s.grid.chunk_size
		s.grid.ensure_around(Vector2i(cs / 2, cs / 2), int(wc.get("load_radius", 2)))
		return s
	var size: Dictionary = config.get("grid", {})
	var grid := EcoGrid.new(int(size.get("width", 32)), int(size.get("height", 32)), config.get("initial", {}))
	# A ordem dos sorteios faz parte do resultado: variação primeiro, rio depois.
	_apply_variation(s, grid, config.get("initial_variation", {}))
	_carve_river(s, grid, config.get("river", {}))
	s.grid = EcoWorld.from_grid(grid)
	return s


static func _apply_variation(s: WorldState, grid: EcoGrid, variation: Dictionary) -> void:
	for layer in EcoGrid.LAYERS:
		if not variation.has(layer):
			continue
		var amount := float(variation[layer])
		for y in grid.height:
			for x in grid.width:
				grid.add_value(layer, x, y, s.rng.randf_range(-amount, amount))


## Abre o rio de cima para baixo, serpenteando. Cada passo para o lado também
## marca a célula do meio, para o rio nunca ficar "furado" na diagonal.
static func _carve_river(s: WorldState, g: EcoGrid, rules: Dictionary) -> void:
	if not rules.get("enabled", true):
		return
	var margin := maxi(1, int(g.width * float(rules.get("start_margin", 0.3))))
	var x := s.rng.randi_range(margin, g.width - 1 - margin)
	var wander := float(rules.get("wander_chance", 0.35))
	var pollution := float(rules.get("water_pollution", 0.8))
	for y in g.height:
		if y > 0 and s.rng.randf() < wander:
			var step := -1 if s.rng.randf() < 0.5 else 1
			var nx := clampi(x + step, 1, g.width - 2)
			if nx != x:
				_mark_water(g, x, y, pollution)
				x = nx
		_mark_water(g, x, y, pollution)


static func _mark_water(g: EcoGrid, x: int, y: int, pollution: float) -> void:
	var i := g.index(x, y)
	if g.terrain[i] == EcoGrid.Terrain.WATER:
		return
	g.terrain[i] = EcoGrid.Terrain.WATER
	g.river.append(i)
	g.set_value("moisture", x, y, 1.0)
	g.set_value("pollution", x, y, pollution)
	g.set_value("fertility", x, y, 0.0)
