class_name VillageSystem
extends RefCounted
## A vila: fundar, depositar a mochila, construir e o que as construções
## fazem por dia (energia solar, oficina, cisterna, estufa, filtro).
## Números em assets/data/core/village.json (config.village).


static func register(sim: Simulation) -> void:
	sim.register_command("found_village", _cmd_found)
	sim.register_command("build", _cmd_build)
	sim.register_command("teach", _cmd_teach)
	sim.register_command("trade", _cmd_trade)
	sim.register_daily_system(run_day)
	sim.register_daily_system(_daily_raids)
	sim.register_daily_system(_daily_trader)


## Comando para construir (para quem chama não errar o formato).
static func build_command(type: String, x: int, y: int) -> Dictionary:
	return {"type": "build", "building": type, "x": x, "y": y}


static func _cmd_found(sim: Simulation, _cmd: Dictionary) -> Dictionary:
	if sim.state.village != null:
		return Simulation.fail("VILLAGE_ERR_EXISTS")
	var f := sim.state.field
	var me := f.faller() if f != null else null
	if me == null:
		return Simulation.fail("CMD_ERR_INVALID")
	var vc: Dictionary = sim.config.village.get("found", {})
	var cell := Vector2i(me.pos.floor())
	if sim.state.grid.is_water(cell.x, cell.y):
		return Simulation.fail("CMD_ERR_WATER")
	for nest in f.of_kind(Actor.NEST):
		if nest.data.get("active", false) and nest.pos.distance_to(me.pos) < float(vc.get("min_distance_from_nest", 8)):
			return Simulation.fail("VILLAGE_ERR_NEAR_NEST")
	var v := VillageState.new()
	v.center = cell
	v.radius = int(vc.get("radius", 6))
	for key: String in vc.get("start_stock", {}):
		v.stock[key] = int(vc.start_stock[key])
	sim.state.village = v
	sim.state.flags["village_founded_day"] = sim.state.day
	sim.state.add_chronicle("CHRONICLE_VILLAGE_FOUNDED")
	f.notify("CHRONICLE_VILLAGE_FOUNDED")
	return Simulation.ok()


## Diz se dá para construir [param type] em (x, y) agora, sem construir.
## Devolve [method Simulation.ok] ou [method Simulation.fail] com o motivo.
static func can_build(sim: Simulation, type: String, x: int, y: int) -> Dictionary:
	var v := sim.state.village
	if v == null:
		return Simulation.fail("VILLAGE_ERR_NONE")
	var spec: Dictionary = sim.config.village.get("buildings", {}).get(type, {})
	if spec.is_empty():
		return Simulation.fail("CMD_ERR_INVALID")
	var g := sim.state.grid
	if not g.in_bounds(x, y):
		return Simulation.fail("CMD_ERR_OUT_OF_BOUNDS")
	if g.is_water(x, y):
		return Simulation.fail("CMD_ERR_WATER")
	if g.is_blocked(x, y):
		return Simulation.fail("CMD_ERR_BLOCKED")
	if not v.contains(x, y):
		return Simulation.fail("VILLAGE_ERR_OUTSIDE")
	if Vector2i(x, y) == v.center or not v.building_at(x, y).is_empty():
		return Simulation.fail("VILLAGE_ERR_OCCUPIED")
	var me := sim.state.field.faller() if sim.state.field != null else null
	if me == null or me.pos.distance_to(Vector2(x, y) + Vector2(0.5, 0.5)) > float(sim.config.village.get("build_reach", 2.5)):
		return Simulation.fail("UI_TOO_FAR")
	var cost: Dictionary = spec.get("cost", {})
	for key: String in cost:
		if int(v.stock.get(key, 0)) < int(cost[key]):
			return Simulation.fail("VILLAGE_ERR_COST")
	return Simulation.ok()


static func _cmd_build(sim: Simulation, cmd: Dictionary) -> Dictionary:
	var type := str(cmd.get("building", ""))
	var x := int(cmd.get("x", -1))
	var y := int(cmd.get("y", -1))
	var check := can_build(sim, type, x, y)
	if not check.ok:
		return check
	var v := sim.state.village
	var g := sim.state.grid
	var spec: Dictionary = sim.config.village.buildings[type]
	var cost: Dictionary = spec.get("cost", {})
	for key: String in cost:
		v.stock[key] = int(v.stock[key]) - int(cost[key])
	v.buildings.append({"id": v.next_id, "type": type, "x": x, "y": y, "hp": float(spec.get("max_hp", 10)), "powered": false})
	v.next_id += 1
	# Uma construção ocupa a célula: o que havia ali some.
	g.set_value("vegetation", x, y, 0.0)
	if v.count(type) == 1:
		sim.state.add_chronicle("CHRONICLE_FIRST_BUILDING", {"name_key": str(spec.get("name_key", ""))})
	return Simulation.ok()


## Perto do coração da vila: guarda os materiais da mochila no estoque e pega
## as sementes da estufa. Devolve true se havia vila ao alcance.
static func try_deposit(sim: Simulation, me: Actor) -> bool:
	var v := sim.state.village
	if v == null:
		return false
	if me.pos.distance_to(Vector2(v.center) + Vector2(0.5, 0.5)) > float(sim.config.field.get("faller", {}).get("interact_reach", 1.6)):
		return false
	var f := sim.state.field
	var moved := 0
	for key: String in sim.config.village.get("deposit_keys", []):
		var n := int(f.backpack.get(key, 0))
		if n > 0:
			v.stock[key] = int(v.stock.get(key, 0)) + n
			f.backpack.erase(key)
			moved += n
	var seeds := int(v.stock.get("seeds", 0))
	if seeds > 0:
		f.backpack["seeds"] = int(f.backpack.get("seeds", 0)) + seeds
		v.stock.erase("seeds")
	f.notify("UI_DEPOSITED", {"n": moved, "seeds": seeds})
	return true


## Um dia na vila. Ordem: painéis geram, depois cada construção gasta e age.
static func run_day(sim: Simulation) -> void:
	var v := sim.state.village
	if v == null:
		return
	var g := sim.state.grid
	var specs: Dictionary = sim.config.village.get("buildings", {})
	var cap := float(sim.config.village.get("energy_cap", 10.0))
	for b in v.buildings:
		var spec: Dictionary = specs.get(b.type, {})
		if spec.has("energy_output"):
			# A luz da célula manda: na sombra da Umbra o painel quase não gera.
			var output := float(spec.energy_output) * (1.5 if v.knows("solar_tuning") else 1.0)
			v.energy = minf(v.energy + output * g.get_value("light", int(b.x), int(b.y)), cap)
	for b in v.buildings:
		var spec: Dictionary = specs.get(b.type, {})
		var use := float(spec.get("energy_use", 0.0))
		b.powered = use <= 0.0 or v.energy >= use
		if not b.powered:
			continue
		v.energy -= use
		var cell := Vector2i(int(b.x), int(b.y))
		match str(b.type):
			"workshop":
				var from := str(spec.get("convert_from", "tainted_material"))
				var amount := int(spec.get("convert_amount", 2))
				if int(v.stock.get(from, 0)) >= amount:
					v.stock[from] = int(v.stock[from]) - amount
					var to := str(spec.get("convert_to", "parts"))
					v.stock[to] = int(v.stock.get(to, 0)) + 1
				else:
					v.energy += use  # sem material, não gasta
					b.powered = false
			"cistern":
				var r := int(spec.get("radius", 3)) + (1 if v.knows("water_wisdom") else 0)
				_around(g, cell, r, "moisture", float(spec.get("moisture", 0.03)))
			"greenhouse":
				var compost := v.knows("composting")
				v.stock["seeds"] = int(v.stock.get("seeds", 0)) + int(spec.get("seeds_per_day", 1)) + (1 if compost else 0)
				v.stock["food"] = int(v.stock.get("food", 0)) + int(spec.get("food_per_day", 2))
				_around(g, cell, int(spec.get("radius", 1)), "fertility", float(spec.get("fertility", 0.01)) * (2.0 if compost else 1.0))
			"filter":
				_around(g, cell, int(spec.get("radius", 3)), "pollution", -float(spec.get("cleaning", 0.02)))


static func _around(g: EcoWorld, cell: Vector2i, r: int, layer: String, amount: float) -> void:
	for y in range(cell.y - r, cell.y + r + 1):
		for x in range(cell.x - r, cell.x + r + 1):
			if g.in_bounds(x, y) and Vector2(x, y).distance_to(Vector2(cell)) <= r:
				g.add_value(layer, x, y, amount)


## A construção mais perto de um ponto ({} se não houver).
static func nearest_building(v: VillageState, from: Vector2) -> Dictionary:
	var best := {}
	var best_d := INF
	if v == null:
		return best
	for b in v.buildings:
		var d := from.distance_to(Vector2(int(b.x), int(b.y)) + Vector2(0.5, 0.5))
		if d < best_d:
			best_d = d
			best = b
	return best


## A construção de um tipo mais perto de um ponto ({} se não houver).
static func nearest_building_of(v: VillageState, from: Vector2, type: String) -> Dictionary:
	var best := {}
	var best_d := INF
	for b in v.buildings:
		if b.type != type:
			continue
		var d := from.distance_to(Vector2(int(b.x), int(b.y)) + Vector2(0.5, 0.5))
		if d < best_d:
			best_d = d
			best = b
	return best


## Dano numa construção; com vida zero ela cai.
static func damage_building(sim: Simulation, building_id: int, amount: float) -> void:
	var v := sim.state.village
	if v == null:
		return
	for b in v.buildings:
		if int(b.id) == building_id:
			if b.type == "wall" and v.knows("stone_walls"):
				amount *= 0.5
			b.hp = float(b.hp) - amount
			if float(b.hp) <= 0.0:
				v.buildings.erase(b)
				var spec: Dictionary = sim.config.village.get("buildings", {}).get(b.type, {})
				sim.state.add_chronicle("CHRONICLE_BUILDING_LOST", {"name_key": str(spec.get("name_key", ""))})
			return


## A fauna do ninho ativo ataca a vila de tempos em tempos.
## Mais bichos se a vila estiver poluída. Ninho purificado = fim dos ataques.
static func _daily_raids(sim: Simulation) -> void:
	var v := sim.state.village
	var f := sim.state.field
	if v == null or f == null or not f.successors.is_empty():
		return
	var rc: Dictionary = sim.config.village.get("raids", {})
	var every := maxi(int(rc.get("every_days", 8)), 1)
	var since := sim.state.day - int(sim.state.flags.get("village_founded_day", sim.state.day))
	if since < int(rc.get("first_after_days", 6)) or (since - int(rc.get("first_after_days", 6))) % every != 0:
		return
	var nest: Actor = null
	for n in f.of_kind(Actor.NEST):
		if n.data.get("active", false):
			nest = n
	if nest == null:
		return
	var pollution := _average_around(sim.state.grid, v.center, v.radius, "pollution")
	var count := int(rc.get("base_count", 2)) + roundi(pollution * float(rc.get("pollution_bonus", 3)))
	var table: Array = rc.get("table", ["rust_rat"])
	for i in count:
		var type_id := str(table[sim.state.rng.randi_range(0, table.size() - 1)])
		var e := FieldSystem.spawn_enemy(sim, type_id, nest.pos + Vector2.from_angle(sim.state.rng.randf() * TAU) * 1.0)
		e.data["raid"] = true
		e.data["mode"] = "raid"
	sim.state.add_chronicle("CHRONICLE_RAID", {"n": count})
	f.notify("UI_RAID", {"n": count})


static func _average_around(g: EcoWorld, cell: Vector2i, r: int, layer: String) -> float:
	var total := 0.0
	var n := 0
	for y in range(cell.y - r, cell.y + r + 1):
		for x in range(cell.x - r, cell.x + r + 1):
			if g.in_bounds(x, y) and Vector2(x, y).distance_to(Vector2(cell)) <= r:
				total += g.get_value(layer, x, y)
				n += 1
	return total / maxf(n, 1)



## Perto do coração: o caído gasta Achados para ensinar uma habilidade à vila.
static func _cmd_teach(sim: Simulation, cmd: Dictionary) -> Dictionary:
	var v := sim.state.village
	if v == null:
		return Simulation.fail("VILLAGE_ERR_NONE")
	var skill := str(cmd.get("skill", ""))
	var spec: Dictionary = sim.config.village.get("skills", {}).get(skill, {})
	if spec.is_empty():
		return Simulation.fail("CMD_ERR_INVALID")
	if v.knows(skill):
		return Simulation.fail("VILLAGE_ERR_KNOWN")
	var f := sim.state.field
	var me := f.faller() if f != null else null
	if me == null or not _near_heart(sim, me):
		return Simulation.fail("VILLAGE_ERR_GO_HEART")
	var cost := int(spec.get("cost", 1))
	if f.achados < cost:
		return Simulation.fail("VILLAGE_ERR_ACHADOS")
	f.achados -= cost
	v.skills.append(skill)
	sim.state.add_chronicle("CHRONICLE_TAUGHT", {"name_key": str(spec.get("name_key", "")), "sentence": f.faller_sentence.duplicate()})
	return Simulation.ok()


## Troca com a caravana de Riverfield (usa o estoque da vila).
static func _cmd_trade(sim: Simulation, cmd: Dictionary) -> Dictionary:
	var v := sim.state.village
	if v == null:
		return Simulation.fail("VILLAGE_ERR_NONE")
	if Settlements.trade_place(sim) == "":
		return Simulation.fail("VILLAGE_ERR_NO_TRADER")
	var deals: Array = sim.config.village.get("trade", {}).get("deals", [])
	var index := int(cmd.get("deal", -1))
	if index < 0 or index >= deals.size():
		return Simulation.fail("CMD_ERR_INVALID")
	var me := sim.state.field.faller()
	if me == null:
		return Simulation.fail("CMD_ERR_INVALID")
	# Na barraca de Riverfield troca-se direto; com a caravana, no coração da vila.
	if Settlements.trade_place(sim) == "village" and not _near_heart(sim, me, 3.0):
		return Simulation.fail("VILLAGE_ERR_GO_HEART")
	var give: Dictionary = deals[index].get("give", {})
	for key: String in give:
		if int(v.stock.get(key, 0)) < int(give[key]):
			return Simulation.fail("VILLAGE_ERR_COST")
	for key: String in give:
		v.stock[key] = int(v.stock[key]) - int(give[key])
	var get_items: Dictionary = deals[index].get("get", {})
	for key: String in get_items:
		v.stock[key] = int(v.stock.get(key, 0)) + int(get_items[key])
	return Simulation.ok()


## Diz se a caravana de Riverfield está na vila hoje.
static func trader_here(sim: Simulation) -> bool:
	var v := sim.state.village
	return v != null and sim.state.day <= v.trader_until


static func _near_heart(sim: Simulation, me: Actor, reach: float = -1.0) -> bool:
	if reach < 0.0:
		reach = float(sim.config.field.get("faller", {}).get("interact_reach", 1.6))
	return me.pos.distance_to(Vector2(sim.state.village.center) + Vector2(0.5, 0.5)) <= reach


## A caravana chega de tempos em tempos e fica alguns dias.
static func _daily_trader(sim: Simulation) -> void:
	var v := sim.state.village
	var f := sim.state.field
	if v == null or f == null:
		return
	var tc: Dictionary = sim.config.village.get("trade", {})
	var since := sim.state.day - int(sim.state.flags.get("village_founded_day", sim.state.day))
	var first := int(tc.get("first_after_days", 4))
	var from_home := not Settlements.caravan_home(sim).is_empty()
	if from_home:
		Settlements.daily(sim)
	elif sim.state.day > v.trader_until:
		for t in f.of_kind(Actor.TRADER):
			f.remove(t)
	if since >= first and (since - first) % maxi(int(tc.get("every_days", 10)), 1) == 0:
		# Com Riverfield no mapa, a caravana sai de lá e anda até aqui.
		if from_home:
			Settlements.send_caravan(sim)
			return
		v.trader_until = sim.state.day + int(tc.get("stays_days", 3)) - 1
		if f.of_kind(Actor.TRADER).is_empty():
			f.spawn(Actor.TRADER, "riverfield", Vector2(v.center) + Vector2(2.0, 0.5))
		sim.state.add_chronicle("CHRONICLE_TRADER")
		f.notify("CHRONICLE_TRADER")
