class_name PlantingSystem
extends RefCounted
## Comando "plant": plantar numa célula.
##
## Põe uma muda na célula. Crescer, definhar e espalhar é com o
## [EcologySystem], que roda uma vez por dia.

## Tipo do comando.
const TYPE := "plant"


## Registra o comando na simulação.
static func register(sim: Simulation) -> void:
	sim.register_command(TYPE, apply)


## Monta o comando, para quem chama não errar o formato.
static func command(x: int, y: int) -> Dictionary:
	return {"type": TYPE, "x": x, "y": y}


## Aplica o comando. Os números vêm de config.commands.plant (assets/data/core/world.json).
static func apply(sim: Simulation, cmd: Dictionary) -> Dictionary:
	if not (cmd.get("x") is int or cmd.get("x") is float) or not (cmd.get("y") is int or cmd.get("y") is float):
		return Simulation.fail("CMD_ERR_INVALID")
	var x := int(cmd["x"])
	var y := int(cmd["y"])
	var grid := sim.state.grid
	if not grid.in_bounds(x, y):
		return Simulation.fail("CMD_ERR_OUT_OF_BOUNDS")
	if grid.is_water(x, y):
		return Simulation.fail("CMD_ERR_WATER")
	if not grid.can_grow(x, y):
		return Simulation.fail("CMD_ERR_BLOCKED")
	var rules: Dictionary = sim.config.get("commands", {}).get(TYPE, {})
	if grid.get_value("pollution", x, y) > float(rules.get("max_pollution", 1.0)):
		return Simulation.fail("CMD_ERR_TOO_POLLUTED")
	if grid.get_value("vegetation", x, y) >= float(rules.get("max_vegetation", 1.0)):
		return Simulation.fail("CMD_ERR_ALREADY_GROWN")
	grid.add_value("vegetation", x, y, float(rules.get("vegetation_added", 0.25)))
	if not sim.state.flags.get("first_seed", false):
		sim.state.flags["first_seed"] = true
		sim.state.add_chronicle("CHRONICLE_FIRST_SEED")
	return Simulation.ok()
