extends GdUnitTestSuite
## Testes da Etapa 2: o caído, o combate, o ninho, a morte e a sucessão.


func _me(sim: Simulation) -> Actor:
	return sim.state.field.faller()


func test_new_world_has_faller_nest_and_ruin() -> void:
	var sim := TestFixtures.quiet_field_sim()
	var f := sim.state.field
	assert_object(f.faller()).is_not_null()
	assert_int(f.of_kind(Actor.NEST).size()).is_equal(1)
	assert_int(f.of_kind(Actor.RUIN).size()).is_equal(1)
	# O primeiro caído é sempre o guarda lutador.
	assert_str(f.faller_sentence.origin).is_equal("guard")
	assert_str(f.faller_sentence.oficio).is_equal("fighter")
	assert_int(int(f.backpack.seeds)).is_equal(6)


func test_faller_walks_and_is_slower_in_water() -> void:
	var sim := TestFixtures.quiet_field_sim()
	var me := _me(sim)
	me.pos = Vector2(5.5, 8.5)
	sim.apply_command({"type": "move", "dx": 1, "dy": 0})
	TestFixtures.run(sim, 1.0)
	var on_land := me.pos.x - 5.5
	assert_float(on_land).is_equal_approx(me.speed, 0.1)
	# Agora o mesmo trecho vira água.
	for x in range(0, 24):
		sim.state.grid.set_terrain(x, 8, EcoGrid.Terrain.WATER)
	me.pos = Vector2(5.5, 8.5)
	TestFixtures.run(sim, 1.0)
	assert_float(me.pos.x - 5.5).is_less(on_land * 0.6)


func test_grau_and_empenho() -> void:
	# Sem Empenho, Grau 2 tira 2 do dano; cada estágio baixa 1 Grau.
	assert_float(FieldSystem.damage_after_grau(3, 2, 0)).is_equal(1.0)
	assert_float(FieldSystem.damage_after_grau(3, 2, 1)).is_equal(2.0)
	assert_float(FieldSystem.damage_after_grau(3, 2, 3)).is_equal(3.0)
	assert_float(FieldSystem.damage_after_grau(1, 5, 0)).is_equal(0.0)


func test_empenho_costs_stamina_and_hits_harder() -> void:
	var sim := TestFixtures.quiet_field_sim()
	var me := _me(sim)
	var boar := FieldSystem.spawn_enemy(sim, "sludge_boar", me.pos + Vector2(1, 0))
	var weak := boar.max_hp
	sim.apply_command({"type": "attack", "dx": 1, "dy": 0, "stages": 0})
	var plain_damage := weak - boar.hp
	TestFixtures.run(sim, 0.5)
	var hp_before := boar.hp
	var stamina_before := me.stamina
	assert_bool(sim.apply_command({"type": "attack", "dx": 1, "dy": 0, "stages": 2}).ok).is_true()
	assert_float(hp_before - boar.hp).is_equal(plain_damage + 2.0)
	assert_float(stamina_before - me.stamina).is_equal(4.0)


func test_attack_misses_behind_and_respects_cooldown() -> void:
	var sim := TestFixtures.quiet_field_sim()
	var me := _me(sim)
	var rat := FieldSystem.spawn_enemy(sim, "rust_rat", me.pos + Vector2(-1, 0))
	sim.apply_command({"type": "attack", "dx": 1, "dy": 0})
	assert_float(rat.hp).is_equal(rat.max_hp)
	assert_str(sim.apply_command({"type": "attack", "dx": -1, "dy": 0}).error).is_equal("CMD_ERR_COOLDOWN")


func test_not_enough_stamina_refuses_empenho() -> void:
	var sim := TestFixtures.quiet_field_sim()
	var me := _me(sim)
	me.stamina = 1.0
	assert_str(sim.apply_command({"type": "attack", "dx": 1, "dy": 0, "stages": 2}).error).is_equal("UI_NO_STAMINA")


func test_enemy_winds_up_before_hitting_and_can_be_dodged() -> void:
	var sim := TestFixtures.quiet_field_sim()
	var me := _me(sim)
	var boar := FieldSystem.spawn_enemy(sim, "sludge_boar", me.pos + Vector2(1, 0))
	TestFixtures.run(sim, 0.1)
	assert_bool(boar.data.get("winding", false)).is_true()
	assert_float(me.hp).is_equal(me.max_hp)  # ainda não bateu: deu para ver o aviso
	TestFixtures.run(sim, 0.8)
	assert_float(me.hp).is_equal(me.max_hp - 3.0)
	# Segunda vez: esquiva para longe durante a preparação.
	TestFixtures.run(sim, 1.5)
	assert_bool(boar.data.get("winding", false)).is_true()
	assert_bool(sim.apply_command({"type": "dodge", "dx": -1, "dy": 0}).ok).is_true()
	TestFixtures.run(sim, 0.6)
	assert_bool(boar.data.get("winding", false)).is_false()
	assert_float(me.hp).is_equal(me.max_hp - 3.0)


func test_killing_gives_tainted_material_not_achados() -> void:
	var sim := TestFixtures.quiet_field_sim()
	var me := _me(sim)
	FieldSystem.spawn_enemy(sim, "rust_rat", me.pos + Vector2(1, 0))
	sim.apply_command({"type": "attack", "dx": 1, "dy": 0})
	sim.advance_tick()
	var f := sim.state.field
	assert_int(f.of_kind(Actor.ENEMY).size()).is_equal(0)
	assert_int(int(f.backpack.get("tainted_material", 0))).is_equal(1)
	assert_int(f.achados).is_equal(0)


func test_nest_spawns_up_to_its_cap() -> void:
	var sim := Simulation.new_world(TestFixtures.field_world_config(), TestFixtures.SEED)
	var me := _me(sim)
	me.hp = 99999.0
	me.max_hp = 99999.0
	TestFixtures.run(sim, 120.0)
	var cap := int(sim.config.field.nest.max_alive)
	assert_int(sim.state.field.of_kind(Actor.ENEMY).size()).is_between(1, cap)


func test_purifying_the_nest_takes_time_stamina_and_gives_achados() -> void:
	var sim := TestFixtures.quiet_field_sim()
	var f := sim.state.field
	var me := _me(sim)
	var nest: Actor = f.of_kind(Actor.NEST)[0]
	var cell := Vector2i(nest.pos.floor())
	var pollution_before := sim.state.grid.get_value("pollution", cell.x, cell.y)
	me.pos = nest.pos + Vector2(1, 0)
	assert_bool(sim.apply_command({"type": "interact", "hold": true}).ok).is_true()
	TestFixtures.run(sim, 3.0)
	assert_bool(nest.data.active).is_true()
	assert_float(me.stamina).is_less(me.max_stamina)
	TestFixtures.run(sim, 3.5)
	assert_bool(nest.data.active).is_false()
	assert_int(f.achados).is_equal(5)
	assert_float(sim.state.grid.get_value("pollution", cell.x, cell.y)).is_less(pollution_before)
	# Ninho purificado não gera mais nada.
	nest.timers["spawn"] = 0.0
	TestFixtures.run(sim, 20.0)
	assert_int(f.of_kind(Actor.ENEMY).size()).is_equal(0)


func test_letting_go_stops_purifying() -> void:
	var sim := TestFixtures.quiet_field_sim()
	var f := sim.state.field
	var nest: Actor = f.of_kind(Actor.NEST)[0]
	_me(sim).pos = nest.pos + Vector2(1, 0)
	sim.apply_command({"type": "interact", "hold": true})
	TestFixtures.run(sim, 1.0)
	sim.apply_command({"type": "interact", "hold": false})
	var progress := float(nest.data.progress)
	TestFixtures.run(sim, 2.0)
	assert_float(float(nest.data.progress)).is_equal(progress)


func test_reading_the_ruin_once() -> void:
	var sim := TestFixtures.quiet_field_sim()
	var f := sim.state.field
	var ruin: Actor = f.of_kind(Actor.RUIN)[0]
	_me(sim).pos = ruin.pos + Vector2(0.5, 0)
	assert_bool(sim.apply_command({"type": "interact", "hold": true}).ok).is_true()
	assert_int(f.achados).is_equal(3)
	assert_int(f.diary.size()).is_equal(1)
	sim.apply_command({"type": "interact", "hold": true})
	assert_int(f.achados).is_equal(3)


func test_planting_uses_a_seed_and_must_be_close() -> void:
	var sim := TestFixtures.quiet_field_sim()
	var f := sim.state.field
	var me := _me(sim)
	var c := Vector2i(me.pos.floor())
	sim.state.grid.set_value("pollution", c.x, c.y, 0.2)
	assert_bool(sim.apply_command({"type": "faller_plant", "x": c.x, "y": c.y}).ok).is_true()
	assert_int(int(f.backpack.seeds)).is_equal(5)
	assert_str(sim.apply_command({"type": "faller_plant", "x": c.x + 6, "y": c.y}).error).is_equal("UI_TOO_FAR")
	f.backpack["seeds"] = 0
	assert_str(sim.apply_command({"type": "faller_plant", "x": c.x + 1, "y": c.y}).error).is_equal("UI_NO_SEEDS")


func test_harvesting_seeds_from_a_tree_waits_between_days() -> void:
	var sim := TestFixtures.quiet_field_sim()
	var f := sim.state.field
	var me := _me(sim)
	var c := Vector2i(me.pos.floor())
	sim.state.grid.set_value("vegetation", c.x + 1, c.y, 0.9)
	assert_bool(sim.apply_command({"type": "interact", "hold": true}).ok).is_true()
	assert_int(int(f.backpack.seeds)).is_equal(7)
	assert_str(sim.apply_command({"type": "interact", "hold": true}).error).is_equal("UI_NOTHING_HERE")
	for i in 3:
		sim.advance_day()
	assert_bool(sim.apply_command({"type": "interact", "hold": true}).ok).is_true()


func test_death_leaves_a_grave_with_half_the_achados_and_offers_three_successors() -> void:
	var sim := TestFixtures.quiet_field_sim()
	var f := sim.state.field
	var me := _me(sim)
	f.achados = 7
	f.backpack["tainted_material"] = 2
	me.hp = 0.0
	sim.advance_tick()
	assert_object(f.faller()).is_null()
	assert_int(f.deaths).is_equal(1)
	assert_int(f.successors.size()).is_equal(3)
	var grave: Actor = f.of_kind(Actor.GRAVE)[0]
	assert_int(int(grave.data.achados)).is_equal(3)
	assert_int(int(grave.data.backpack.tainted_material)).is_equal(2)
	# Escolhe o 2º; ele chega com mochila nova e volta ao túmulo.
	var chosen: Dictionary = f.successors[1]
	assert_bool(sim.apply_command({"type": "choose_successor", "index": 1}).ok).is_true()
	assert_dict(f.faller_sentence).is_equal(chosen)
	assert_int(f.successors.size()).is_equal(0)
	_me(sim).pos = grave.pos
	sim.apply_command({"type": "interact", "hold": true})
	assert_int(f.achados).is_equal(3)
	assert_int(int(f.backpack.tainted_material)).is_equal(2)
	assert_int(f.of_kind(Actor.GRAVE).size()).is_equal(0)


func test_world_waits_while_choosing_a_successor() -> void:
	var sim := TestFixtures.quiet_field_sim()
	_me(sim).hp = 0.0
	sim.advance_tick()
	var rat := FieldSystem.spawn_enemy(sim, "rust_rat", Vector2(3, 3))
	var pos := rat.pos
	TestFixtures.run(sim, 2.0)
	assert_vector(rat.pos).is_equal(pos)


func test_successor_stats_come_from_the_sentence() -> void:
	var fc: Dictionary = TestFixtures.field_world_config().field
	var guard := Fallers.stats(fc, {"jeito": "curious", "oficio": "fighter", "origin": "guard"})
	assert_float(guard.max_hp).is_equal(13.0)
	assert_float(guard.damage).is_equal(5.0)
	var wanderer := Fallers.stats(fc, {"jeito": "curious", "oficio": "wanderer", "origin": "storm"})
	assert_float(wanderer.speed).is_greater(guard.speed)


func test_successors_are_distinct_and_deterministic() -> void:
	var fc: Dictionary = TestFixtures.field_world_config().field
	var a := RandomNumberGenerator.new()
	a.seed = 7
	var b := RandomNumberGenerator.new()
	b.seed = 7
	var ca := Fallers.candidates(fc, a)
	assert_array(ca).is_equal(Fallers.candidates(fc, b))
	assert_int(ca.size()).is_equal(3)
	assert_bool(ca[0] != ca[1] and ca[1] != ca[2] and ca[0] != ca[2]).is_true()


func test_ticks_make_days_pass() -> void:
	var sim := TestFixtures.quiet_field_sim()
	assert_int(sim.ticks_per_day()).is_equal(40)
	for i in 80:
		sim.advance_tick()
	assert_int(sim.state.day).is_equal(2)


func test_same_seed_and_commands_give_same_field() -> void:
	var runs: Array[Dictionary] = []
	for r in 2:
		var sim := Simulation.new_world(TestFixtures.field_world_config(), 99)
		sim.apply_command({"type": "move", "dx": 0, "dy": -1})
		TestFixtures.run(sim, 10.0)
		sim.apply_command({"type": "attack", "dx": 0, "dy": -1, "stages": 1})
		TestFixtures.run(sim, 20.0)
		runs.append(sim.state.to_dict())
	assert_dict(runs[0]).is_equal(runs[1])


func test_field_survives_save_and_load() -> void:
	var sim := Simulation.new_world(TestFixtures.field_world_config(), TestFixtures.SEED)
	sim.apply_command({"type": "move", "dx": 1, "dy": 1})
	TestFixtures.run(sim, 15.0)
	var loaded := SaveCodec.decode(SaveCodec.encode(sim.state))
	assert_bool(loaded.ok).is_true()
	assert_dict(_as_saved(loaded.state)).is_equal(_as_saved(sim.state))
	# E continua igual depois de carregar.
	var again := Simulation.new(sim.config, loaded.state)
	TestFixtures.run(sim, 5.0)
	TestFixtures.run(again, 5.0)
	assert_dict(_as_saved(again.state)).is_equal(_as_saved(sim.state))


## O estado como fica no arquivo (no JSON, 1 e 1.0 são o mesmo número).
func _as_saved(state: WorldState) -> Dictionary:
	return JSON.parse_string(SaveCodec.encode(state))


func test_stage_one_save_opens_with_a_new_field() -> void:
	var old := Simulation.new_world(TestFixtures.world_config(), TestFixtures.SEED)
	var data: Dictionary = JSON.parse_string(SaveCodec.encode(old.state))
	data["version"] = 2
	data["state"].erase("tick")
	data["state"].erase("field")
	data["state"]["grid"] = data["state"]["grid"]["chunks"][0]["grid"]
	var loaded := SaveCodec.decode(JSON.stringify(data))
	assert_bool(loaded.ok).is_true()
	assert_object(loaded.state.field).is_null()
	var sim := Simulation.new(TestFixtures.field_world_config(), loaded.state)
	assert_object(sim.state.field.faller()).is_not_null()
