extends GdUnitTestSuite
## Testes das regras diárias (EcologySystem).


## Grade 5x5 de solo com um rio reto na coluna 2, de cima para baixo.
func _grid_with_straight_river() -> EcoGrid:
	var g := EcoGrid.new(5, 5, {"fertility": 0.5, "moisture": 0.5, "pollution": 0.0, "light": 1.0})
	for y in 5:
		var i := g.index(2, y)
		g.terrain[i] = EcoGrid.Terrain.WATER
		g.river.append(i)
		g.set_value("moisture", 2, y, 1.0)
	return g


func test_river_carries_pollution_downstream() -> void:
	var sim := TestFixtures.sim_on_grid(_grid_with_straight_river())
	var g := sim.state.grid
	sim.advance_day()
	var after_one := g.get_value("pollution", 2, 4)
	for d in 10:
		sim.advance_day()
	assert_float(g.get_value("pollution", 2, 0)).is_equal_approx(0.9, 0.0001)
	assert_float(g.get_value("pollution", 2, 4)).is_greater(after_one)
	assert_float(g.get_value("pollution", 2, 4)).is_greater(0.5)


func test_plant_on_good_soil_grows() -> void:
	var g := EcoGrid.new(3, 3, {"fertility": 0.6, "moisture": 0.6, "pollution": 0.0})
	g.set_value("vegetation", 1, 1, 0.2)
	var sim := TestFixtures.sim_on_grid(g)
	for d in 30:
		sim.advance_day()
	assert_float(g.get_value("vegetation", 1, 1)).is_greater(0.6)


func test_plant_on_dry_polluted_soil_dies() -> void:
	var g := EcoGrid.new(3, 3, {"fertility": 0.1, "moisture": 0.05, "pollution": 0.7})
	g.set_value("vegetation", 1, 1, 0.35)
	var sim := TestFixtures.sim_on_grid(g)
	for d in 60:
		sim.advance_day()
	assert_float(g.get_value("vegetation", 1, 1)).is_equal(0.0)


func test_tree_cleans_itself_and_neighbours() -> void:
	var g := EcoGrid.new(3, 3, {"fertility": 0.8, "moisture": 0.8, "pollution": 0.5})
	g.set_value("vegetation", 1, 1, 0.9)
	var sim := TestFixtures.sim_on_grid(g)
	sim.advance_day()
	assert_float(g.get_value("pollution", 1, 1)).is_less(0.5)
	assert_float(g.get_value("pollution", 0, 1)).is_less(0.5)
	assert_float(g.get_value("pollution", 0, 0)).is_equal_approx(0.5, 0.0001)  # diagonal não conta


func test_trees_spread_seedlings_to_clean_land_only() -> void:
	var g := EcoGrid.new(3, 1, {"fertility": 0.8, "moisture": 0.8, "pollution": 0.0})
	g.set_value("vegetation", 1, 0, 0.9)
	g.terrain[g.index(0, 0)] = EcoGrid.Terrain.WATER
	var sim := TestFixtures.sim_on_grid(g, {"spread_chance": 1.0, "tree_cleaning": 0.0})
	for d in 40:
		sim.advance_day()
	assert_float(g.get_value("vegetation", 2, 0)).is_greater(0.0)
	assert_float(g.get_value("vegetation", 0, 0)).is_equal(0.0)


func test_no_seedling_on_too_polluted_land() -> void:
	var g := EcoGrid.new(2, 1, {"fertility": 1.0, "moisture": 1.0, "pollution": 0.0})
	g.set_value("vegetation", 0, 0, 0.9)
	g.set_value("pollution", 1, 0, 0.95)
	var sim := TestFixtures.sim_on_grid(g, {"spread_chance": 1.0, "tree_cleaning": 0.0})
	for d in 20:
		sim.advance_day()
	assert_float(g.get_value("vegetation", 1, 0)).is_equal(0.0)


func test_first_tree_and_clean_river_go_to_chronicle_once() -> void:
	var g := _grid_with_straight_river()
	g.set_value("vegetation", 0, 0, 0.9)
	var sim := TestFixtures.sim_on_grid(g, {"source_pollution": 0.0})
	for d in 5:
		sim.advance_day()
	var keys := sim.state.chronicle.map(func(e: Dictionary) -> String: return e.key)
	assert_array(keys).contains_exactly(["CHRONICLE_FIRST_TREE", "CHRONICLE_RIVER_CLEAN"])


func test_cannot_plant_on_water() -> void:
	var sim := TestFixtures.sim_on_grid(_grid_with_straight_river())
	assert_str(sim.apply_command(PlantingSystem.command(2, 2)).error).is_equal("CMD_ERR_WATER")
