extends GdUnitTestSuite
## Testes da simulação: comandos, dias e determinismo (ADR-002 e ADR-003).


func _new_sim() -> Simulation:
	return Simulation.new_world(TestFixtures.world_config(), TestFixtures.SEED)


func test_plant_adds_vegetation() -> void:
	var sim := _new_sim()
	var result := sim.apply_command(PlantingSystem.command(2, 3))
	assert_bool(result.ok).is_true()
	assert_float(sim.state.grid.get_value("vegetation", 2, 3)).is_equal_approx(0.35, 0.0001)
	assert_int(sim.command_log.size()).is_equal(1)


func test_first_plant_writes_chronicle_once() -> void:
	var sim := _new_sim()
	sim.apply_command(PlantingSystem.command(0, 0))
	sim.apply_command(PlantingSystem.command(1, 0))
	assert_int(sim.state.chronicle.size()).is_equal(1)
	assert_str(sim.state.chronicle[0].key).is_equal("CHRONICLE_FIRST_SEED")


func test_plant_outside_map_fails_without_changing_anything() -> void:
	var sim := _new_sim()
	var result := sim.apply_command(PlantingSystem.command(99, 0))
	assert_bool(result.ok).is_false()
	assert_str(result.error).is_equal("CMD_ERR_OUT_OF_BOUNDS")
	assert_int(sim.command_log.size()).is_equal(0)


func test_plant_on_too_polluted_soil_fails() -> void:
	var sim := _new_sim()
	sim.state.grid.set_value("pollution", 1, 1, 0.95)
	var result := sim.apply_command(PlantingSystem.command(1, 1))
	assert_str(result.error).is_equal("CMD_ERR_TOO_POLLUTED")


func test_unknown_and_malformed_commands_fail() -> void:
	var sim := _new_sim()
	assert_str(sim.apply_command({"type": "fly"}).error).is_equal("CMD_ERR_UNKNOWN")
	assert_str(sim.apply_command({}).error).is_equal("CMD_ERR_INVALID")
	assert_str(sim.apply_command({"type": "plant", "x": "a", "y": 1}).error).is_equal("CMD_ERR_INVALID")


func test_advance_day_counts_days() -> void:
	var sim := _new_sim()
	sim.advance_day()
	sim.advance_day()
	assert_int(sim.state.day).is_equal(2)


func test_same_seed_and_commands_give_same_world() -> void:
	var a := _new_sim()
	var b := _new_sim()
	for sim in [a, b]:
		sim.apply_command(PlantingSystem.command(1, 2))
		sim.advance_day()
		sim.apply_command(PlantingSystem.command(3, 4))
	assert_dict(a.state.to_dict()).is_equal(b.state.to_dict())


func test_different_seed_gives_different_world() -> void:
	var a := Simulation.new_world(TestFixtures.world_config(), 1)
	var b := Simulation.new_world(TestFixtures.world_config(), 2)
	assert_dict(a.state.grid.to_dict()).is_not_equal(b.state.grid.to_dict())
