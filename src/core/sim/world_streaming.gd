class_name WorldStreaming
extends RefCounted
@warning_ignore_start("integer_division")
## Decide quais pedaços do mundo existem e quais estão "acordados".
##
## - Carregar: cria os pedaços num raio (config.world.load_radius) em volta do
##   caído e da vila, para sempre haver chão por onde andar.
## - Acordados (ativos): os pedaços num raio menor (sim_radius) rodam a ecologia
##   todo dia, em detalhe.
## - Dormindo: os outros guardam o último dia em que rodaram. Quando acordam,
##   fazem um resumo: rodam os dias perdidos de uma vez, até catch_up_days.
##
## Só vale no mundo infinito. No mapa limitado (testes) o único pedaço está sempre ativo.


## Registra o sistema na simulação (antes da ecologia).
static func register(sim: Simulation) -> void:
	sim.register_tick_system(tick)


## A cada passo: se o caído mudou de pedaço, recalcula.
static func tick(sim: Simulation) -> void:
	var world := sim.state.grid
	if world.bounded:
		return
	var sig := _signature(sim)
	if world.has_meta("anchors") and world.get_meta("anchors") == sig:
		return
	refresh(sim)


## Recalcula pedaços carregados e acordados. Seguro chamar a qualquer hora.
static func refresh(sim: Simulation) -> void:
	var world := sim.state.grid
	if world.bounded:
		world.active = [Vector2i.ZERO]
		return
	var wc: Dictionary = sim.config.get("world", {})
	var load_radius := int(wc.get("load_radius", 2))
	var sim_radius := int(wc.get("sim_radius", 1))
	var wanted: Dictionary = {}
	for cell in anchors(sim):
		world.ensure_around(cell, load_radius, sim.state.day)
		var c := world.chunk_of(cell.x, cell.y)
		for dy in range(-sim_radius, sim_radius + 1):
			for dx in range(-sim_radius, sim_radius + 1):
				wanted[c + Vector2i(dx, dy)] = true
	var next: Array[Vector2i] = []
	for key in world.sorted_keys():
		if wanted.has(key):
			next.append(key)
	for key in next:
		if not key in world.active:
			catch_up(sim, key)
	world.active = next
	world.set_meta("anchors", _signature(sim))


## Resumo de um pedaço que dormiu: roda os dias perdidos (até catch_up_days).
static func catch_up(sim: Simulation, key: Vector2i) -> void:
	var world := sim.state.grid
	var missed := sim.state.day - int(world.last_day.get(key, sim.state.day))
	var n := mini(missed, int(sim.config.get("world", {}).get("catch_up_days", 20)))
	for i in n:
		EcologySystem.run_grid(sim, world.chunks[key])
	world.last_day[key] = sim.state.day


## Células que mantêm o mundo acordado: o caído (ou o túmulo/chegada) e o coração da vila.
static func anchors(sim: Simulation) -> Array[Vector2i]:
	var list: Array[Vector2i] = []
	var f := sim.state.field
	var cs := sim.state.grid.chunk_size
	if f != null:
		var me := f.faller()
		if me != null:
			list.append(Vector2i(me.pos.floor()))
		else:
			list.append(Vector2i(f.landing.floor()))
	else:
		list.append(Vector2i(cs / 2, cs / 2))
	if sim.state.village != null:
		list.append(sim.state.village.center)
	return list


static func _signature(sim: Simulation) -> Array:
	var world := sim.state.grid
	var sig := []
	for cell in anchors(sim):
		sig.append(world.chunk_of(cell.x, cell.y))
	return sig
