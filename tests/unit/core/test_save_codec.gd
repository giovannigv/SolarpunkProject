extends GdUnitTestSuite
## Testes do save versionado (ADR-003).


func test_save_and_load_give_the_same_world() -> void:
	var sim := Simulation.new_world(TestFixtures.world_config(), TestFixtures.SEED)
	sim.apply_command(PlantingSystem.command(2, 2))
	sim.advance_day()
	var loaded := SaveCodec.decode(SaveCodec.encode(sim.state))
	assert_bool(loaded.ok).is_true()
	assert_dict(loaded.state.to_dict()).is_equal(sim.state.to_dict())


func test_loaded_world_continues_the_same_random_sequence() -> void:
	var sim := Simulation.new_world(TestFixtures.world_config(), TestFixtures.SEED)
	var loaded: WorldState = SaveCodec.decode(SaveCodec.encode(sim.state)).state
	assert_int(loaded.rng.randi()).is_equal(sim.state.rng.randi())


func test_save_from_newer_version_is_refused() -> void:
	var data: Dictionary = JSON.parse_string(SaveCodec.encode(Simulation.new_world(TestFixtures.world_config(), 1).state))
	data["version"] = SaveCodec.CURRENT_VERSION + 1
	var loaded := SaveCodec.decode(JSON.stringify(data))
	assert_str(loaded.error).is_equal("SAVE_ERR_NEWER_VERSION")


func test_garbage_and_foreign_files_are_refused() -> void:
	assert_str(SaveCodec.decode("isto não é json").error).is_equal("SAVE_ERR_CORRUPT")
	assert_str(SaveCodec.decode('{"game": "outro", "version": 1}').error).is_equal("SAVE_ERR_WRONG_GAME")
	assert_str(SaveCodec.decode('{"game": "solarpunk", "version": 1, "state": {}}').error).is_equal("SAVE_ERR_CORRUPT")


func test_save_from_stage_0_opens_as_land_without_river() -> void:
	# Monta um save no formato da versão 1 (Etapa 0): sem terreno e sem rio.
	var state := Simulation.new_world(TestFixtures.world_with_river_config(), TestFixtures.SEED).state
	var data: Dictionary = JSON.parse_string(SaveCodec.encode(state))
	data["version"] = 1
	# Antes da v5 a grade era um dicionário só (sem pedaços).
	data["state"]["grid"] = data["state"]["grid"]["chunks"][0]["grid"]
	data["state"]["grid"].erase("terrain")
	data["state"]["grid"].erase("river")
	var loaded := SaveCodec.decode(JSON.stringify(data))
	assert_bool(loaded.ok).is_true()
	var grid: EcoGrid = loaded.state.grid.single()
	assert_int(grid.river.size()).is_equal(0)
	for i in grid.terrain.size():
		assert_int(grid.terrain[i]).is_equal(EcoGrid.Terrain.SOIL)
