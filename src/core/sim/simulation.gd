class_name Simulation
extends RefCounted
## O mundo em movimento: recebe comandos e avança os dias.
##
## Toda ação do jogador (e, no futuro, de moradores e de outros jogadores no
## co-op) chega aqui como um comando: um dicionário como
## {"type": "plant", "x": 10, "y": 5} (ADR-002). Sistemas e camadas futuras
## se registram com [method register_command] e [method register_daily_system],
## sem mexer nesta classe.

## Emitido depois de um comando aceito.
signal command_applied(command: Dictionary)
## Emitido depois que um dia passa.
signal day_advanced(day: int)

## O estado atual do mundo.
var state: WorldState
## A configuração carregada de assets/data (somente leitura).
var config: Dictionary
## Comandos aceitos, em ordem: {"day": int, "tick": int, "command": Dictionary}.
## Serve para reproduzir bugs (mesma semente + mesmos comandos).
var command_log: Array[Dictionary] = []

var _handlers: Dictionary = {}  # String -> Callable(Simulation, Dictionary) -> Dictionary
var _daily_systems: Array[Callable] = []  # Callable(Simulation) -> void
var _tick_systems: Array[Callable] = []  # Callable(Simulation) -> void


## Cria uma simulação a partir de um estado já existente (partida nova ou save).
## Já registra os sistemas do núcleo.
func _init(p_config: Dictionary, p_state: WorldState) -> void:
	config = p_config
	state = p_state
	if not state.grid.bounded:
		# O gerador de pedaços precisa da semente e dos números (não vão no save).
		state.grid.world_seed = state.world_seed
		state.grid.config = config
	CoreSystems.register_all(self)
	if config.has("field") and state.field == null:
		FieldGen.populate(state, config)
	WorldStreaming.refresh(self)


## Atalho: gera um mundo novo e devolve a simulação pronta.
## [param provider] troca o gerador de pedaços (ver [EcoWorld.provider]).
static func new_world(p_config: Dictionary, world_seed: int, provider: Callable = Callable()) -> Simulation:
	return Simulation.new(p_config, WorldGen.generate(p_config, world_seed, provider))


## Registra quem trata um tipo de comando. [param handler] recebe
## (simulação, comando) e devolve [method ok] ou [method fail].
func register_command(type: String, handler: Callable) -> void:
	assert(not _handlers.has(type), "comando já registrado: %s" % type)
	_handlers[type] = handler


## Registra um sistema que roda uma vez por dia de jogo, na ordem de registro.
func register_daily_system(system: Callable) -> void:
	_daily_systems.append(system)


## Registra um sistema que roda a cada passo (tick) do campo em tempo real.
func register_tick_system(system: Callable) -> void:
	_tick_systems.append(system)


## Passos por dia de jogo: seconds_per_day / tick_seconds (ex.: 2 s / 0,05 s = 40).
func ticks_per_day() -> int:
	var t: Dictionary = config.get("time", {})
	var tick_s := float(t.get("tick_seconds", 0.05))
	return maxi(roundi(float(t.get("seconds_per_day", 2.0)) / maxf(tick_s, 0.0001)), 1)


## Um passo de tempo real. A cada [method ticks_per_day] passos, passa um dia.
func advance_tick() -> void:
	state.tick += 1
	for system in _tick_systems:
		system.call(self)
	if state.tick % ticks_per_day() == 0:
		advance_day()


## Diz se há alguém tratando o tipo de comando.
func has_command(type: String) -> bool:
	return _handlers.has(type)


## Aplica um comando. Devolve {"ok": true} ou {"ok": false, "error": "CHAVE_DE_TRADUCAO"}.
func apply_command(command: Dictionary) -> Dictionary:
	var type: Variant = command.get("type")
	if not type is String:
		return fail("CMD_ERR_INVALID")
	if not _handlers.has(type):
		return fail("CMD_ERR_UNKNOWN")
	var result: Dictionary = _handlers[type].call(self, command)
	if result.get("ok", false):
		command_log.append({"day": state.day, "tick": state.tick, "command": command.duplicate(true)})
		command_applied.emit(command)
	return result


## Passa um dia de jogo e roda os sistemas diários.
func advance_day() -> void:
	state.day += 1
	for system in _daily_systems:
		system.call(self)
	day_advanced.emit(state.day)


## Resultado de sucesso para um comando.
static func ok() -> Dictionary:
	return {"ok": true}


## Resultado de falha para um comando, com a chave de tradução do motivo.
static func fail(error_key: String) -> Dictionary:
	return {"ok": false, "error": error_key}
