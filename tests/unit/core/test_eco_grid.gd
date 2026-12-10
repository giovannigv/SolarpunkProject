extends GdUnitTestSuite
## Testes da grade ecológica (EcoGrid).


func test_new_grid_fills_every_cell_with_initial_value() -> void:
	var grid := EcoGrid.new(4, 3, {"pollution": 0.6})
	for y in 3:
		for x in 4:
			assert_float(grid.get_value("pollution", x, y)).is_equal_approx(0.6, 0.0001)
			assert_float(grid.get_value("vegetation", x, y)).is_equal(0.0)


func test_values_are_clamped_between_zero_and_one() -> void:
	var grid := EcoGrid.new(2, 2)
	grid.set_value("moisture", 0, 0, 1.7)
	grid.set_value("moisture", 1, 0, -0.3)
	grid.add_value("moisture", 1, 1, 0.8)
	grid.add_value("moisture", 1, 1, 0.8)
	assert_float(grid.get_value("moisture", 0, 0)).is_equal(1.0)
	assert_float(grid.get_value("moisture", 1, 0)).is_equal(0.0)
	assert_float(grid.get_value("moisture", 1, 1)).is_equal(1.0)


func test_in_bounds_edges() -> void:
	var grid := EcoGrid.new(5, 4)
	assert_bool(grid.in_bounds(0, 0)).is_true()
	assert_bool(grid.in_bounds(4, 3)).is_true()
	assert_bool(grid.in_bounds(5, 0)).is_false()
	assert_bool(grid.in_bounds(0, -1)).is_false()


func test_round_trip_keeps_exact_values() -> void:
	var grid := EcoGrid.new(3, 2, {"light": 1.0})
	grid.set_value("fertility", 2, 1, 0.123456)
	var copy := EcoGrid.from_dict(grid.to_dict())
	assert_object(copy).is_not_null()
	assert_int(copy.width).is_equal(3)
	assert_int(copy.height).is_equal(2)
	for layer in EcoGrid.LAYERS:
		for y in 2:
			for x in 3:
				assert_float(copy.get_value(layer, x, y)).is_equal(grid.get_value(layer, x, y))


func test_from_dict_rejects_wrong_size() -> void:
	var data := EcoGrid.new(3, 2).to_dict()
	data["width"] = 4
	assert_object(EcoGrid.from_dict(data)).is_null()
