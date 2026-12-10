extends GdUnitTestSuite
## Testes da Etapa 3: fundar a vila, depositar, construir e o dia das construções.


func _founded() -> Simulation:
	var sim := TestFixtures.village_sim()
	assert_bool(sim.apply_command({"type": "found_village"}).ok).is_true()
	return sim


func _me(sim: Simulation) -> Actor:
	return sim.state.field.faller()


func _build(sim: Simulation, type: String, d: Vector2i) -> Dictionary:
	var c := Vector2i(_me(sim).pos.floor()) + d
	return sim.apply_command(VillageSystem.build_command(type, c.x, c.y))


func test_found_once_with_start_stock() -> void:
	var sim := _founded()
	var v := sim.state.village
	assert_object(v).is_not_null()
	assert_int(int(v.stock.tainted_material)).is_equal(3)
	assert_str(sim.apply_command({"type": "found_village"}).error).is_equal("VILLAGE_ERR_EXISTS")


func test_cannot_found_next_to_an_active_nest() -> void:
	var sim := TestFixtures.village_sim()
	var nest: Actor = sim.state.field.of_kind(Actor.NEST)[0]
	_me(sim).pos = nest.pos + Vector2(2, 0)
	assert_str(sim.apply_command({"type": "found_village"}).error).is_equal("VILLAGE_ERR_NEAR_NEST")


func test_build_needs_village_stock_and_reach() -> void:
	var sim := TestFixtures.village_sim()
	assert_str(_build(sim, "solar_panel", Vector2i(1, 0)).error).is_equal("VILLAGE_ERR_NONE")
	sim.apply_command({"type": "found_village"})
	assert_str(_build(sim, "workshop", Vector2i(1, 0)).error).is_equal("VILLAGE_ERR_COST")
	assert_bool(_build(sim, "solar_panel", Vector2i(1, 0)).ok).is_true()
	assert_int(int(sim.state.village.stock.tainted_material)).is_equal(0)
	sim.state.village.stock["tainted_material"] = 9
	assert_str(_build(sim, "wall", Vector2i(1, 0)).error).is_equal("VILLAGE_ERR_OCCUPIED")
	assert_str(_build(sim, "wall", Vector2i(0, 0)).error).is_equal("VILLAGE_ERR_OCCUPIED")  # o coração
	assert_str(_build(sim, "wall", Vector2i(4, 0)).error).is_equal("UI_TOO_FAR")
	_me(sim).pos += Vector2(9, 0)
	assert_str(_build(sim, "wall", Vector2i(0, 0)).error).is_equal("VILLAGE_ERR_OUTSIDE")


func test_deposit_moves_materials_and_takes_seeds() -> void:
	var sim := _founded()
	var f := sim.state.field
	f.backpack["tainted_material"] = 5
	sim.state.village.stock["seeds"] = 2
	assert_bool(sim.apply_command({"type": "interact", "hold": true}).ok).is_true()
	assert_int(int(sim.state.village.stock.tainted_material)).is_equal(8)
	assert_int(int(f.backpack.get("tainted_material", 0))).is_equal(0)
	assert_int(int(f.backpack.seeds)).is_equal(8)


func test_solar_power_runs_the_workshop() -> void:
	var sim := _founded()
	var v := sim.state.village
	v.stock["tainted_material"] = 20
	_build(sim, "solar_panel", Vector2i(1, 0))
	_build(sim, "workshop", Vector2i(-1, 0))
	sim.advance_day()
	assert_int(int(v.stock.get("parts", 0))).is_equal(1)
	assert_int(int(v.stock.tainted_material)).is_equal(20 - 3 - 4 - 2)
	assert_float(v.energy).is_equal_approx(1.0, 0.001)


func test_no_light_no_power() -> void:
	var sim := _founded()
	var v := sim.state.village
	v.stock["tainted_material"] = 20
	_build(sim, "solar_panel", Vector2i(1, 0))
	_build(sim, "workshop", Vector2i(-1, 0))
	var g := sim.state.grid
	var dark := PackedFloat32Array()
	dark.resize(g.width * g.height)
	g.set_layer("light", dark)
	sim.advance_day()
	assert_int(int(v.stock.get("parts", 0))).is_equal(0)


func test_filter_cleans_and_greenhouse_makes_seeds() -> void:
	var sim := _founded()
	var v := sim.state.village
	v.stock["tainted_material"] = 30
	v.stock["parts"] = 10
	_build(sim, "solar_panel", Vector2i(1, 0))
	_build(sim, "solar_panel", Vector2i(1, 1))
	_build(sim, "filter", Vector2i(-1, 0))
	_build(sim, "greenhouse", Vector2i(0, 1))
	var c := Vector2i(_me(sim).pos.floor()) + Vector2i(-2, 0)
	var pollution_before := sim.state.grid.get_value("pollution", c.x, c.y)
	for i in 5:
		sim.advance_day()
	assert_float(sim.state.grid.get_value("pollution", c.x, c.y)).is_less(pollution_before - 0.05)
	assert_int(int(v.stock.get("seeds", 0))).is_equal(5)


func test_village_survives_death_and_save() -> void:
	var sim := _founded()
	_build(sim, "solar_panel", Vector2i(1, 0))
	_me(sim).hp = 0.0
	sim.advance_tick()
	sim.apply_command({"type": "choose_successor", "index": 0})
	assert_int(sim.state.village.buildings.size()).is_equal(1)
	var loaded := SaveCodec.decode(SaveCodec.encode(sim.state))
	assert_bool(loaded.ok).is_true()
	assert_dict(JSON.parse_string(SaveCodec.encode(loaded.state))).is_equal(JSON.parse_string(SaveCodec.encode(sim.state)))


func test_stage_two_save_opens_without_village() -> void:
	var sim := TestFixtures.quiet_field_sim()
	var data: Dictionary = JSON.parse_string(SaveCodec.encode(sim.state))
	data["version"] = 3
	data["state"].erase("village")
	data["state"]["grid"] = data["state"]["grid"]["chunks"][0]["grid"]
	var loaded := SaveCodec.decode(JSON.stringify(data))
	assert_bool(loaded.ok).is_true()
	assert_object(loaded.state.village).is_null()


func test_raids_come_from_the_nest_and_hit_buildings() -> void:
	var sim := _founded()
	var v := sim.state.village
	v.stock["tainted_material"] = 10
	_build(sim, "wall", Vector2i(1, 0))
	_me(sim).pos += Vector2(-20, 0)  # longe: os bichos vão na vila, não no caído
	_me(sim).pos = _me(sim).pos.clamp(Vector2(0.5, 0.5), Vector2(23.5, 15.5))
	_me(sim).hp = 9999.0
	for i in 6:
		sim.advance_day()
	var raiders := sim.state.field.of_kind(Actor.ENEMY).filter(func(e: Actor) -> bool: return e.data.get("raid", false))
	assert_int(raiders.size()).is_greater_equal(2)
	TestFixtures.run(sim, 40.0)
	assert_float(float(v.buildings[0].hp) if not v.buildings.is_empty() else 0.0).is_less(12.0)


func test_purified_nest_means_no_raids() -> void:
	var sim := _founded()
	for nest in sim.state.field.of_kind(Actor.NEST):
		nest.data["active"] = false
	for i in 20:
		sim.advance_day()
	assert_int(sim.state.field.of_kind(Actor.ENEMY).size()).is_equal(0)


func _rich(sim: Simulation) -> VillageState:
	var v := sim.state.village
	v.stock["tainted_material"] = 50
	v.stock["parts"] = 20
	return v


func test_teaching_spends_achados_once_and_survives_death() -> void:
	var sim := _founded()
	var f := sim.state.field
	f.achados = 4
	assert_str(sim.apply_command({"type": "teach", "skill": "solar_tuning"}).error).is_equal("VILLAGE_ERR_ACHADOS")
	assert_bool(sim.apply_command({"type": "teach", "skill": "water_wisdom"}).ok).is_true()
	assert_int(f.achados).is_equal(1)
	f.achados = 10
	assert_str(sim.apply_command({"type": "teach", "skill": "water_wisdom"}).error).is_equal("VILLAGE_ERR_KNOWN")
	_me(sim).hp = 0.0
	sim.advance_tick()
	assert_bool(sim.state.village.knows("water_wisdom")).is_true()


func test_solar_tuning_makes_more_energy() -> void:
	var sim := _founded()
	var v := _rich(sim)
	_build(sim, "solar_panel", Vector2i(1, 0))
	sim.state.field.achados = 5
	sim.apply_command({"type": "teach", "skill": "solar_tuning"})
	sim.advance_day()
	assert_float(v.energy).is_equal_approx(3.0, 0.001)


func test_stone_walls_halve_damage() -> void:
	var sim := _founded()
	var v := _rich(sim)
	_build(sim, "wall", Vector2i(1, 0))
	var wall: Dictionary = v.buildings[0]
	VillageSystem.damage_building(sim, int(wall.id), 2.0)
	sim.state.field.achados = 6
	sim.apply_command({"type": "teach", "skill": "stone_walls"})
	VillageSystem.damage_building(sim, int(wall.id), 2.0)
	assert_float(float(wall.hp)).is_equal(12.0 - 2.0 - 1.0)


func test_trader_comes_stays_and_trades() -> void:
	var sim := _founded()
	var v := _rich(sim)
	assert_str(sim.apply_command({"type": "trade", "deal": 0}).error).is_equal("VILLAGE_ERR_NO_TRADER")
	for i in 4:
		sim.advance_day()
	assert_bool(VillageSystem.trader_here(sim)).is_true()
	assert_int(sim.state.field.of_kind(Actor.TRADER).size()).is_equal(1)
	assert_bool(sim.apply_command({"type": "trade", "deal": 0}).ok).is_true()
	assert_int(int(v.stock.tainted_material)).is_equal(47)
	assert_int(int(v.stock.parts)).is_equal(21)
	for i in 3:
		sim.advance_day()
	assert_bool(VillageSystem.trader_here(sim)).is_false()
	assert_int(sim.state.field.of_kind(Actor.TRADER).size()).is_equal(0)


func test_villagers_arrive_drink_eat_and_plant() -> void:
	var sim := _founded()
	_rich(sim)
	for nest in sim.state.field.of_kind(Actor.NEST):
		nest.data["active"] = false
	_build(sim, "solar_panel", Vector2i(1, 0))
	_build(sim, "solar_panel", Vector2i(1, 1))
	_build(sim, "cistern", Vector2i(-1, 0))
	_build(sim, "greenhouse", Vector2i(0, 1))
	sim.advance_day()
	var people := sim.state.field.of_kind(Actor.VILLAGER)
	assert_int(people.size()).is_equal(1)
	var veg_before := sim.state.grid.land_average("vegetation")
	# 20 dias com tudo funcionando: ninguém vai embora e a vila fica mais verde.
	for d in 20:
		TestFixtures.run(sim, 2.0)
	assert_int(sim.state.field.of_kind(Actor.VILLAGER).size()).is_greater_equal(1)
	assert_float(sim.state.grid.land_average("vegetation")).is_greater(veg_before)


func test_villager_leaves_without_water() -> void:
	var sim := _founded()
	_rich(sim)
	for nest in sim.state.field.of_kind(Actor.NEST):
		nest.data["active"] = false
	_build(sim, "solar_panel", Vector2i(1, 0))
	_build(sim, "wall", Vector2i(2, 0))
	sim.advance_day()
	assert_int(sim.state.field.of_kind(Actor.VILLAGER).size()).is_equal(1)
	for d in 5:
		TestFixtures.run(sim, 2.0)
	var left := sim.state.chronicle.filter(func(e: Dictionary) -> bool: return e.key == "CHRONICLE_VILLAGER_LEFT")
	assert_int(left.size()).is_greater_equal(1)


func test_umbra_passes_once_a_year_and_darkens_panels() -> void:
	var sim := TestFixtures.umbra_sim()
	sim.apply_command({"type": "found_village"})
	_rich(sim)
	_build(sim, "solar_panel", Vector2i(1, 0))
	var plan := UmbraSystem.plan_for_year(sim, 1)
	var start := int(plan.start)
	assert_int(start).is_between(48, 72)
	var darkest := 1.0
	var c := sim.state.village.center
	var umbra_entries := 0
	for d in 120:
		sim.advance_day()
		darkest = minf(darkest, sim.state.grid.get_value("light", c.x, c.y))
	for e in sim.state.chronicle:
		if e.key == "CHRONICLE_UMBRA":
			umbra_entries += 1
	assert_int(umbra_entries).is_equal(1)
	assert_float(darkest).is_less(0.5)
	assert_float(sim.state.grid.get_value("light", c.x, c.y)).is_equal(1.0)


func test_umbra_date_varies_with_the_seed() -> void:
	var starts := {}
	for s in [1, 2, 3, 4, 5]:
		var sim := TestFixtures.umbra_sim(s)
		starts[int(UmbraSystem.plan_for_year(sim, 1).start)] = true
	assert_int(starts.size()).is_greater(1)
