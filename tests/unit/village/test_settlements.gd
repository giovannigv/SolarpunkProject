extends GdUnitTestSuite
## B2: Riverfield no mapa (prédios sólidos, caravana que anda, troca na barraca).


func _sim_with_place() -> Simulation:
	var sim := TestFixtures.village_sim()
	for nest in sim.state.field.of_kind(Actor.NEST):
		nest.data["active"] = false
		nest.pos = Vector2(22, 1)
	sim.state.field.faller().pos = Vector2(18.5, 8.5)
	assert_bool(sim.apply_command({"type": "found_village"}).ok).is_true()
	for k in ["tainted_material", "parts", "food", "seeds"]:
		sim.state.village.stock[k] = 50
	sim.config["settlements"] = {"rf": {
		"id": "rf", "name_key": "PLACE_RIVERFIELD", "center": [3, 8], "radius": 4,
		"trade_spot": [3.0, 12.5], "trade_reach": 2.0, "caravan": {"speed": 6.0},
		"buildings": [{"type": "rf_casa_1", "cell": [2, 9], "size": [3, 3]}],
	}}
	Settlements.register(sim)
	return sim


func test_footprint_is_the_bottom_rows() -> void:
	var cells := Settlements.footprint({"cell": [2, 9], "size": [3, 3]})
	assert_int(cells.size()).is_equal(6)
	assert_bool(cells.has(Vector2i(2, 10))).is_true()
	assert_bool(cells.has(Vector2i(4, 11))).is_true()
	assert_bool(cells.has(Vector2i(2, 9))).is_false()
	assert_int(Settlements.footprint({"cell": [0, 0], "size": [4, 2], "solid": [0, 0]}).size()).is_equal(0)
	assert_object(Settlements.feet({"cell": [2, 9], "size": [3, 3]})).is_equal(Vector2(3.5, 12))


func test_buildings_block_walking_and_planting() -> void:
	var sim := _sim_with_place()
	assert_bool(sim.state.grid.is_blocked(3, 10)).is_true()
	var moved := FieldSystem.move_blocked(sim.state.grid, Vector2(3.5, 12.5), Vector2(0, -1.0))
	assert_float(moved.y).is_greater_equal(12.0)
	assert_str(sim.apply_command(PlantingSystem.command(3, 10)).error).is_equal("CMD_ERR_BLOCKED")


func test_trade_at_the_stall_without_caravan() -> void:
	var sim := _sim_with_place()
	var me := sim.state.field.faller()
	assert_str(Settlements.trade_place(sim)).is_equal("")
	assert_str(sim.apply_command({"type": "trade", "deal": 0}).error).is_equal("VILLAGE_ERR_NO_TRADER")
	me.pos = Vector2(3.0, 13.0)
	assert_str(Settlements.trade_place(sim)).is_equal("rf")
	assert_str(FieldSystem.interact_hint(sim).get("key", "")).is_equal("HINT_TRADE_PLACE")
	assert_bool(sim.apply_command({"type": "trade", "deal": 0}).ok).is_true()
	assert_int(int(sim.state.village.stock.parts)).is_equal(51)


func test_caravan_walks_from_home_stays_and_returns() -> void:
	var sim := _sim_with_place()
	var f := sim.state.field
	var first := int(sim.config.village.trade.get("first_after_days", 4))
	for i in first:
		sim.advance_day()
	var traders := f.of_kind(Actor.TRADER)
	assert_int(traders.size()).is_equal(1)
	var t: Actor = traders[0]
	assert_str(str(t.data.state)).is_equal(Settlements.GOING)
	assert_bool(VillageSystem.trader_here(sim)).is_false()
	# ~16 células a 6 por segundo: chega em uns 3 s.
	TestFixtures.run(sim, 4.0)
	assert_str(str(t.data.state)).is_equal(Settlements.STAYING)
	assert_bool(VillageSystem.trader_here(sim)).is_true()
	for i in 4:
		sim.advance_day()
	assert_str(str(t.data.state)).is_equal(Settlements.RETURNING)
	TestFixtures.run(sim, 5.0)
	assert_int(f.of_kind(Actor.TRADER).size()).is_equal(0)


func test_caravan_survives_save_and_load() -> void:
	var sim := _sim_with_place()
	for i in int(sim.config.village.trade.get("first_after_days", 4)):
		sim.advance_day()
	var loaded := SaveCodec.decode(SaveCodec.encode(sim.state))
	assert_bool(loaded.ok).is_true()
	var t: Actor = loaded.state.field.of_kind(Actor.TRADER)[0]
	assert_str(str(t.data.state)).is_equal(Settlements.GOING)
