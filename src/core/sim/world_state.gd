class_name WorldState
extends RefCounted
## Todo o estado do mundo que precisa ir para o save.
##
## Regra (ADR-003): se não está aqui, não sobrevive ao save. A aleatoriedade
## também mora aqui (semente + estado do gerador), para que
## mesma semente + mesmos comandos = mesmo mundo.

## Semente do mundo, escolhida ao criar a partida.
var world_seed: int = 0
## Dia de jogo atual (começa em 0).
var day: int = 0
## Passo de tempo real atual (Etapa 2). Um dia = config.time.seconds_per_day / tick_seconds passos.
var tick: int = 0
## A grade ecológica, em pedaços (ver [EcoWorld]).
var grid: EcoWorld
## Único gerador de números aleatórios da simulação. Nunca use randi()/randf() soltos.
var rng := RandomNumberGenerator.new()
## Crônica: lista de entradas {"day": int, "key": String, "args": Dictionary}.
## Guarda chaves de tradução, não texto pronto, para funcionar em PT e EN.
var chronicle: Array[Dictionary] = []
## Marcos já registrados (para cada entrada única da Crônica sair uma vez só).
var flags: Dictionary = {}
## O campo em tempo real (caído, inimigos, ninho...). null se o jogo não tiver campo.
var field: FieldState = null
## A vila do jogador (Etapa 3). null até ser fundada.
var village: VillageState = null


## Acrescenta uma entrada à Crônica.
func add_chronicle(key: String, args: Dictionary = {}) -> void:
	chronicle.append({"day": day, "key": key, "args": args})


## Converte para dicionário salvável. Inteiros de 64 bits vão como texto,
## porque o JSON os transformaria em números com perda de precisão.
func to_dict() -> Dictionary:
	return {
		"world_seed": str(world_seed),
		"day": day,
		"rng_state": str(rng.state),
		"grid": grid.to_dict(),
		"chronicle": chronicle.duplicate(true),
		"flags": flags.duplicate(true),
		"tick": tick,
		"field": _field_dict(),
		"village": village.to_dict() if village != null else {},
	}


func _field_dict() -> Variant:
	if field == null:
		return null
	return field.to_dict()


## Reconstrói o estado a partir de [method to_dict]. Devolve null se o dado estiver errado.
static func from_dict(d: Dictionary) -> WorldState:
	var grid_data: Variant = d.get("grid")
	if not grid_data is Dictionary:
		return null
	var parsed_grid := EcoWorld.from_dict(grid_data)
	if parsed_grid == null:
		return null
	var s := WorldState.new()
	s.world_seed = str(d.get("world_seed", "0")).to_int()
	s.day = int(d.get("day", 0))
	s.rng.seed = s.world_seed
	s.rng.state = str(d.get("rng_state", "0")).to_int()
	s.grid = parsed_grid
	for entry: Variant in d.get("chronicle", []):
		if entry is Dictionary:
			s.chronicle.append({
				"day": int(entry.get("day", 0)),
				"key": str(entry.get("key", "")),
				"args": entry.get("args", {}),
			})
	var f: Variant = d.get("flags", {})
	if f is Dictionary:
		s.flags = f
	s.tick = int(d.get("tick", 0))
	var fd: Variant = d.get("field")
	if fd is Dictionary:
		s.field = FieldState.from_dict(fd)
	var vd: Variant = d.get("village")
	if vd is Dictionary and not vd.is_empty():
		s.village = VillageState.from_dict(vd)
	return s
