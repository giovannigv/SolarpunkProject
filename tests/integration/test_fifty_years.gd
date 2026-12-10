extends GdUnitTestSuite
@warning_ignore_start("integer_division")  # divisões inteiras aqui são de propósito (índice -> x, y)
## Teste da Etapa 1: 50 anos de simulação sem janela, com os números reais
## de assets/data/core/world.json, num mapa menor para rodar rápido.

const YEARS := 50
const MAP := {"width": 32, "height": 24}


func _config() -> Dictionary:
	var c := DataLoader.load_json("res://assets/data/core/world.json")
	c["grid"] = MAP
	return c


func _run_years(sim: Simulation, years: int) -> void:
	var days_per_year := int(sim.config.get("calendar", {}).get("days_per_year", 120))
	for d in years * days_per_year:
		sim.advance_day()


func _plant_cluster_by_river(sim: Simulation) -> void:
	var g := sim.state.grid
	var mid := g.river[g.river.size() / 2]
	var mx := mid % g.width
	var my := mid / g.width
	for dx in [-3, -2, 2, 3]:
		for dy in [-1, 0, 1]:
			sim.apply_command(PlantingSystem.command(mx + dx, my + dy))


func test_fifty_years_keep_values_sane_and_not_all_green() -> void:
	var sim := Simulation.new_world(_config(), 2026)
	_plant_cluster_by_river(sim)
	_run_years(sim, YEARS)
	var g := sim.state.grid
	for layer in EcoGrid.LAYERS:
		for v in g.get_layer(layer):
			assert_bool(is_nan(v)).is_false()
			assert_float(v).is_between(0.0, 1.0)
	var land := 0
	var trees := 0
	var veg := g.get_layer("vegetation")
	for i in veg.size():
		if g.terrain[i] == EcoGrid.Terrain.SOIL:
			land += 1
			if veg[i] >= 0.6:
				trees += 1
	assert_int(trees).is_greater(0)                 # não morreu tudo
	assert_int(trees).is_less(int(land * 0.95))      # nem ficou tudo verde


func test_valley_does_not_heal_by_itself() -> void:
	var sim := Simulation.new_world(_config(), 2026)
	_run_years(sim, YEARS)
	assert_float(sim.state.grid.land_average("vegetation")).is_equal(0.0)
