extends GdUnitTestSuite
@warning_ignore_start("integer_division")  # divisões inteiras aqui são de propósito (índice -> x, y)
## Testes do gerador de mundo (rio).


func test_river_runs_from_top_to_bottom_without_gaps() -> void:
	var s := WorldGen.generate(TestFixtures.world_with_river_config(), TestFixtures.SEED)
	var g := s.grid
	assert_int(g.river[0] / g.width).is_equal(0)
	assert_int(g.river[g.river.size() - 1] / g.width).is_equal(g.height - 1)
	for k in range(1, g.river.size()):
		var a := g.river[k - 1]
		var b := g.river[k]
		var dist := absi(a % g.width - b % g.width) + absi(a / g.width - b / g.width)
		assert_int(dist).is_equal(1)
		assert_bool(g.terrain[b] == EcoGrid.Terrain.WATER).is_true()


func test_every_row_has_water() -> void:
	var g := WorldGen.generate(TestFixtures.world_with_river_config(), 99).grid
	for y in g.height:
		var found := false
		for x in g.width:
			found = found or g.is_water(x, y)
		assert_bool(found).is_true()


func test_same_seed_same_river() -> void:
	var a := WorldGen.generate(TestFixtures.world_with_river_config(), 5).grid
	var b := WorldGen.generate(TestFixtures.world_with_river_config(), 5).grid
	assert_array(Array(a.river)).is_equal(Array(b.river))
