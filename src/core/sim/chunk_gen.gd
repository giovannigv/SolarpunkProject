class_name ChunkGen
extends RefCounted
@warning_ignore_start("integer_division")  # índice -> x, y
## Gerador procedural de pedaços do mundo infinito.
##
## O terreno nasce nos CANTOS das células (vértices), igual ao modo
## "Match Corners" dos Terrains do Godot: cada vértice é terra, água, trilha
## ou rocha. A tela escolhe o tile pelos 4 cantos; a simulação decide o
## terreno da célula pela maioria dos cantos ([method cell_from_corners]).
## Assim os pedaços gerados e os pintados à mão seguem a mesma regra.
##
## Tudo depende só da semente e da posição: o pedaço (5, -3) sai igual não
## importa a ordem em que os pedaços são criados.

const SOIL := EcoGrid.Terrain.SOIL
const WATER := EcoGrid.Terrain.WATER
const ROCK := EcoGrid.Terrain.ROCK
const TRAIL := EcoGrid.Terrain.TRAIL

static var _noise_cache: Dictionary = {}  # semente -> [rio, rocha, lago]


## Cria a grade de um pedaço novo (camadas iniciais + terreno procedural).
static func make_chunk(world: EcoWorld, key: Vector2i) -> EcoGrid:
	var cs := world.chunk_size
	var v := chunk_vertices(world.world_seed, world.config, key, cs)
	var terrain := PackedByteArray()
	terrain.resize(cs * cs)
	var vw := cs + 1
	for ly in cs:
		for lx in cs:
			var i := ly * vw + lx
			var corners := PackedByteArray([v[i], v[i + 1], v[i + vw], v[i + vw + 1]])
			terrain[ly * cs + lx] = cell_from_corners(resolve_corners(corners))
	return grid_from_terrain(world, key, terrain)


## Os (cs+1) × (cs+1) vértices de um pedaço, linha por linha (a tela usa para escolher os tiles).
static func chunk_vertices(world_seed: int, config: Dictionary, key: Vector2i, cs: int) -> PackedByteArray:
	var origin := key * cs
	var prm := _params(world_seed, config)
	var out := PackedByteArray()
	out.resize((cs + 1) * (cs + 1))
	for vy in cs + 1:
		for vx in cs + 1:
			out[vy * (cs + 1) + vx] = _vertex(prm, origin.x + vx, origin.y + vy)
	return out


## Monta a grade de um pedaço a partir do terreno (procedural ou pintado à mão).
## As camadas começam com config.initial + variação sorteada pela semente do pedaço.
static func grid_from_terrain(world: EcoWorld, key: Vector2i, terrain: PackedByteArray) -> EcoGrid:
	var cs := world.chunk_size
	var c := world.config
	var g := EcoGrid.new(cs, cs, c.get("initial", {}))
	var rng := RandomNumberGenerator.new()
	rng.seed = hash([world.world_seed, key.x, key.y])
	var variation: Dictionary = c.get("initial_variation", {})
	for layer in EcoGrid.LAYERS:
		if not variation.has(layer):
			continue
		var amount := float(variation[layer])
		var data := g.get_layer(layer)
		for i in data.size():
			data[i] = clampf(data[i] + rng.randf_range(-amount, amount), 0.0, 1.0)
		g.set_layer(layer, data)
	g.terrain = terrain
	var water_pollution := float(c.get("river", {}).get("water_pollution", 0.8))
	for i in terrain.size():
		match terrain[i]:
			WATER:
				var x := i % cs
				var y := i / cs
				g.set_value("moisture", x, y, 1.0)
				g.set_value("pollution", x, y, water_pollution)
				g.set_value("fertility", x, y, 0.0)
			ROCK:
				var x := i % cs
				var y := i / cs
				g.set_value("fertility", x, y, 0.0)
	return g


## Terreno de um vértice (canto de célula) no mundo infinito.
static func vertex_terrain(world_seed: int, config: Dictionary, x: int, y: int) -> int:
	return _vertex(_params(world_seed, config), x, y)


static func _vertex(prm: Array, x: int, y: int) -> int:
	var p := Vector2(x, y)
	# A área de chegada (em volta da origem) fica livre de rocha e de lago.
	var in_calm: bool = p.distance_to(Vector2(16, 16)) < float(prm[3])
	if not in_calm and (prm[1] as FastNoiseLite).get_noise_2dv(p) > float(prm[4]):
		return ROCK
	if absf((prm[0] as FastNoiseLite).get_noise_2dv(p)) < float(prm[5]):
		return WATER
	if not in_calm and (prm[2] as FastNoiseLite).get_noise_2dv(p) < float(prm[6]):
		return WATER
	return SOIL


## Os 4 cantos da célula (x, y), na ordem: cima-esq, cima-dir, baixo-esq, baixo-dir.
static func cell_corners(world_seed: int, config: Dictionary, x: int, y: int) -> PackedByteArray:
	return PackedByteArray([
		vertex_terrain(world_seed, config, x, y),
		vertex_terrain(world_seed, config, x + 1, y),
		vertex_terrain(world_seed, config, x, y + 1),
		vertex_terrain(world_seed, config, x + 1, y + 1),
	])


## Terreno da célula (x, y) no mundo procedural.
static func cell_terrain(world_seed: int, config: Dictionary, x: int, y: int) -> int:
	return cell_from_corners(resolve_corners(cell_corners(world_seed, config, x, y)))


## Se a célula tem cantos de dois terrenos diferentes além da terra
## (ex.: água e rocha), fica só o mais forte; os outros viram terra.
## Prioridade: rocha > água > trilha. Assim todo tile é um par "terra + X".
static func resolve_corners(corners: PackedByteArray) -> PackedByteArray:
	var main := SOIL
	for t in [ROCK, WATER, TRAIL]:
		if t in corners:
			main = t
			break
	var out := corners.duplicate()
	for i in 4:
		if out[i] != main:
			out[i] = SOIL
	return out


## Terreno da célula pelos cantos: vira X se 3 ou 4 cantos forem X; senão é terra.
## (Uma margem com metade água continua sendo chão firme.)
static func cell_from_corners(corners: PackedByteArray) -> int:
	for t in [ROCK, WATER, TRAIL]:
		var count := 0
		for c in corners:
			if c == t:
				count += 1
		if count >= 3:
			return t
	return SOIL


## [ruído do rio, da rocha, do lago, calm_radius, rock_above, river_width, lake_below], guardado por semente.
static func _params(world_seed: int, config: Dictionary) -> Array:
	var rules: Dictionary = config.get("worldgen", {})
	var cache_key := hash([world_seed, rules])
	if _noise_cache.has(cache_key):
		return _noise_cache[cache_key]
	var river := FastNoiseLite.new()
	river.noise_type = FastNoiseLite.TYPE_SIMPLEX_SMOOTH
	river.seed = world_seed
	river.frequency = float(rules.get("river_frequency", 0.012))
	river.fractal_type = FastNoiseLite.FRACTAL_NONE
	var rock := FastNoiseLite.new()
	rock.noise_type = FastNoiseLite.TYPE_SIMPLEX_SMOOTH
	rock.seed = world_seed + 1
	rock.frequency = float(rules.get("rock_frequency", 0.035))
	var lake := FastNoiseLite.new()
	lake.noise_type = FastNoiseLite.TYPE_SIMPLEX_SMOOTH
	lake.seed = world_seed + 2
	lake.frequency = float(rules.get("lake_frequency", 0.02))
	var list := [river, rock, lake, float(rules.get("calm_radius", 12.0)), float(rules.get("rock_above", 0.42)),
		float(rules.get("river_width", 0.06)), float(rules.get("lake_below", -0.55))]
	_noise_cache[cache_key] = list
	return list
