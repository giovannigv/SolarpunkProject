extends GdUnitTestSuite
## Testes do mundo em pedaços (EcoWorld, ChunkGen, WorldStreaming, regiões pintadas).


func _as_saved(state: WorldState) -> Dictionary:
	return JSON.parse_string(SaveCodec.encode(state))


func test_chunk_is_the_same_whatever_the_order() -> void:
	var c := TestFixtures.infinite_config()
	var a := EcoWorld.infinite(16, 7, c)
	var b := EcoWorld.infinite(16, 7, c)
	a.ensure_chunk(Vector2i(3, -2))
	a.ensure_chunk(Vector2i(0, 0))
	b.ensure_chunk(Vector2i(0, 0))
	b.ensure_chunk(Vector2i(3, -2))
	assert_dict(a.chunks[Vector2i(3, -2)].to_dict()).is_equal(b.chunks[Vector2i(3, -2)].to_dict())


func test_negative_cells_map_to_the_right_chunk() -> void:
	var w := EcoWorld.infinite(16, 1, TestFixtures.infinite_config())
	assert_object(w.chunk_of(-1, -1)).is_equal(Vector2i(-1, -1))
	assert_object(w.chunk_of(-16, 15)).is_equal(Vector2i(-1, 0))
	assert_object(w.chunk_of(16, 0)).is_equal(Vector2i(1, 0))
	w.ensure_chunk(Vector2i(-1, -1))
	w.set_value("vegetation", -1, -1, 0.5)
	assert_float(w.chunks[Vector2i(-1, -1)].get_value("vegetation", 15, 15)).is_equal_approx(0.5, 0.0001)


func test_cell_terrain_follows_the_majority_of_corners() -> void:
	var W := EcoGrid.Terrain.WATER
	var S := EcoGrid.Terrain.SOIL
	var R := EcoGrid.Terrain.ROCK
	assert_int(ChunkGen.cell_from_corners(PackedByteArray([W, W, W, S]))).is_equal(W)
	assert_int(ChunkGen.cell_from_corners(PackedByteArray([W, W, S, S]))).is_equal(S)
	# Água e rocha na mesma célula: fica só a rocha.
	var r := ChunkGen.resolve_corners(PackedByteArray([W, R, R, W]))
	assert_array(Array(r)).is_equal([S, R, R, S])


func test_walking_far_creates_and_wakes_new_chunks() -> void:
	var sim := TestFixtures.infinite_sim()
	var w := sim.state.grid
	var me := sim.state.field.faller()
	var count_before := w.chunks.size()
	me.pos = Vector2(16 * 6 + 8, 8)
	sim.advance_tick()
	assert_int(w.chunks.size()).is_greater(count_before)
	assert_bool(Vector2i(6, 0) in w.active).is_true()
	assert_bool(Vector2i(0, 0) in w.active).is_false()


func test_sleeping_chunk_catches_up_when_it_wakes() -> void:
	var sim := TestFixtures.infinite_sim()
	var w := sim.state.grid
	var me := sim.state.field.faller()
	var home := Vector2i(me.pos.floor())
	var spot := _soil_near(w, home)
	w.set_value("pollution", spot.x, spot.y, 0.0)
	w.set_value("fertility", spot.x, spot.y, 0.8)
	w.set_value("moisture", spot.x, spot.y, 0.8)
	assert_bool(sim.apply_command(PlantingSystem.command(spot.x, spot.y)).ok).is_true()
	var planted := w.get_value("vegetation", spot.x, spot.y)
	# Vai para longe: o pedaço de casa dorme e não cresce.
	me.pos = Vector2(16 * 8 + 8, 8)
	sim.advance_tick()
	for d in 10:
		sim.advance_day()
	assert_float(w.get_value("vegetation", spot.x, spot.y)).is_equal(planted)
	# Volta: o pedaço acorda e recupera os 10 dias de uma vez.
	me.pos = Vector2(home) + Vector2(0.5, 0.5)
	sim.advance_tick()
	assert_float(w.get_value("vegetation", spot.x, spot.y)).is_greater(planted)
	assert_int(int(w.last_day[w.chunk_of(spot.x, spot.y)])).is_equal(sim.state.day)


func test_rock_blocks_walking_and_planting() -> void:
	var sim := TestFixtures.infinite_sim()
	var w := sim.state.grid
	var me := sim.state.field.faller()
	var c := Vector2i(me.pos.floor())
	w.set_terrain(c.x + 1, c.y, EcoGrid.Terrain.ROCK)
	me.pos = Vector2(c) + Vector2(0.9, 0.5)
	var moved := FieldSystem.move_blocked(w, me.pos, Vector2(0.5, 0.0))
	assert_float(moved.x).is_equal(me.pos.x)
	assert_str(sim.apply_command(PlantingSystem.command(c.x + 1, c.y)).error).is_equal("CMD_ERR_BLOCKED")
	w.set_terrain(c.x + 1, c.y, EcoGrid.Terrain.TRAIL)
	assert_str(sim.apply_command(PlantingSystem.command(c.x + 1, c.y)).error).is_equal("CMD_ERR_BLOCKED")


func test_infinite_world_save_round_trip() -> void:
	var sim := TestFixtures.infinite_sim()
	sim.state.field.faller().pos = Vector2(-40, -40)
	sim.advance_tick()
	sim.advance_day()
	var loaded := SaveCodec.decode(SaveCodec.encode(sim.state))
	assert_bool(loaded.ok).is_true()
	assert_dict(_as_saved(loaded.state)).is_equal(_as_saved(sim.state))
	# E continua igual depois de mais um dia nos dois.
	var again := Simulation.new(TestFixtures.infinite_config(), loaded.state)
	sim.advance_day()
	again.advance_day()
	assert_dict(_as_saved(again.state)).is_equal(_as_saved(sim.state))


func test_stage_three_save_becomes_a_bounded_world() -> void:
	var sim := TestFixtures.village_sim()
	var data: Dictionary = _as_saved(sim.state)
	data["version"] = 4
	data["state"]["grid"] = data["state"]["grid"]["chunks"][0]["grid"]
	var loaded := SaveCodec.decode(JSON.stringify(data))
	assert_bool(loaded.ok).is_true()
	assert_bool(loaded.state.grid.bounded).is_true()
	assert_int(loaded.state.grid.width).is_equal(24)


func test_painted_region_feeds_the_simulation() -> void:
	var lib := RegionLibrary.new()
	lib.load_regions(["res://world/regioes/inicio.tscn"], 32)
	assert_bool(lib.is_painted(Vector2i(0, 0))).is_true()
	assert_bool(lib.is_painted(Vector2i(5, 5))).is_false()
	var c := TestFixtures.infinite_config()
	c["world"]["chunk_size"] = 32
	var sim := Simulation.new_world(c, 3, lib.make_chunk)
	var w := sim.state.grid
	# O rio pintado passa por x = 33..35 perto de y = 0.
	var water := 0
	for x in range(28, 42):
		if w.is_water(x, 0):
			water += 1
	assert_int(water).is_greater(1)
	# O terreno bate com o dado "terreno" do tile pintado.
	var layer := lib.layer_for(Vector2i(0, 0))
	for cell: Vector2i in [Vector2i(34, 0), Vector2i(0, 0), Vector2i(10, 16)]:
		assert_int(w.terrain_at(cell.x, cell.y)).is_equal(int(layer.get_cell_tile_data(cell).get_custom_data("terreno")))
	lib.free_all()


func _soil_near(w: EcoWorld, from: Vector2i) -> Vector2i:
	for r in 8:
		for dy in range(-r, r + 1):
			for dx in range(-r, r + 1):
				if w.can_grow(from.x + dx, from.y + dy):
					return from + Vector2i(dx, dy)
	return from
