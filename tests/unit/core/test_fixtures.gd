class_name TestFixtures
extends RefCounted
## Dados fixos para os testes (sem ler disco, sem sorteio fora de semente).

const SEED := 12345


## Configuração pequena de mundo, sem rio (para os testes de comando e save).
static func world_config() -> Dictionary:
	return {
		"grid": {"width": 8, "height": 6},
		"initial": {"fertility": 0.2, "moisture": 0.1, "pollution": 0.5, "vegetation": 0.0, "biodiversity": 0.0, "light": 1.0},
		"initial_variation": {"fertility": 0.1, "pollution": 0.1},
		"river": {"enabled": false},
		"commands": {"plant": {"vegetation_added": 0.35, "max_pollution": 0.85, "max_vegetation": 0.9}},
		"ecology": ecology_rules(),
	}


## O mesmo mundo pequeno, mas com rio.
static func world_with_river_config() -> Dictionary:
	var c := world_config()
	c["grid"] = {"width": 12, "height": 10}
	c["river"] = {"enabled": true, "start_margin": 0.3, "wander_chance": 0.5, "water_pollution": 0.8}
	return c


## Regras de ecologia com números redondos, fáceis de raciocinar nos testes.
static func ecology_rules() -> Dictionary:
	return {
		"source_pollution": 0.9, "river_flow": 0.5,
		"moisture_diffusion": 0.0, "pollution_diffusion": 0.0, "pollution_decay": 0.0,
		"evaporation": 0.0, "shade": 0.0, "rain": 0.0,
		"growth_rate": 0.1, "capacity_scale": 2.0,
		"health_base": 0.0, "health_moisture": 0.5, "health_fertility": 0.5, "health_pollution": 0.5,
		"death_below": 0.02, "mature_at": 0.6,
		"plant_cleaning": 0.0, "tree_cleaning": 0.05, "tree_moisture": 0.0, "tree_fertility": 0.0, "tree_fertility_cap": 0.6,
		"spread_chance": 0.0, "seedling": 0.1, "seedling_max_pollution": 0.6,
		"biodiversity_rate": 0.1, "river_clean_below": 0.25,
	}


## Uma simulação sobre uma grade montada à mão (sem gerador de mundo).
static func sim_on_grid(grid: EcoGrid, rules_override: Dictionary = {}) -> Simulation:
	var config := world_config()
	var rules := ecology_rules()
	rules.merge(rules_override, true)
	config["ecology"] = rules
	var state := WorldState.new()
	state.world_seed = SEED
	state.rng.seed = SEED
	state.grid = EcoWorld.from_grid(grid)
	return Simulation.new(config, state)


## Mundo pequeno com o campo da Etapa 2 (números reais de field.json).
static func field_world_config() -> Dictionary:
	var c := world_config()
	c["grid"] = {"width": 24, "height": 16}
	c["initial"]["pollution"] = 0.3
	c["time"] = {"seconds_per_day": 2.0, "tick_seconds": 0.05}
	c["field"] = DataLoader.load_json("res://assets/data/core/field.json")
	return c


## Simulação com campo, com o ninho "dormindo" e sem inimigos (para testes controlados).
static func quiet_field_sim(world_seed: int = SEED) -> Simulation:
	var sim := Simulation.new_world(field_world_config(), world_seed)
	for nest in sim.state.field.of_kind(Actor.NEST):
		nest.timers["spawn"] = 99999.0
	return sim


## Roda [param seconds] segundos de campo.
static func run(sim: Simulation, seconds: float) -> void:
	for i in roundi(seconds / 0.05):
		sim.advance_tick()


## Mundo com campo e vila (números reais de village.json), ninho dormindo.
static func village_sim(world_seed: int = SEED) -> Simulation:
	var c := field_world_config()
	c["village"] = DataLoader.load_json("res://assets/data/core/village.json")
	var sim := Simulation.new_world(c, world_seed)
	for nest in sim.state.field.of_kind(Actor.NEST):
		nest.timers["spawn"] = 99999.0
	return sim


## Como [method village_sim], com a Umbra ligada.
static func umbra_sim(world_seed: int = SEED) -> Simulation:
	var c := field_world_config()
	c["village"] = DataLoader.load_json("res://assets/data/core/village.json")
	c["umbra"] = DataLoader.load_json("res://assets/data/core/umbra.json")
	c["calendar"] = {"days_per_year": 120}
	var sim := Simulation.new_world(c, world_seed)
	for nest in sim.state.field.of_kind(Actor.NEST):
		nest.data["active"] = false
	return sim


## Mundo infinito pequeno (pedaços de 16), com campo e ninho dormindo.
static func infinite_config() -> Dictionary:
	var c := field_world_config()
	c.erase("grid")
	c["world"] = {"chunk_size": 16, "load_radius": 1, "sim_radius": 1, "catch_up_days": 20}
	c["worldgen"] = {"calm_radius": 6}
	return c


## Simulação no mundo infinito, com o ninho dormindo.
static func infinite_sim(world_seed: int = SEED, provider: Callable = Callable()) -> Simulation:
	var sim := Simulation.new_world(infinite_config(), world_seed, provider)
	for nest in sim.state.field.of_kind(Actor.NEST):
		nest.timers["spawn"] = 99999.0
	return sim
