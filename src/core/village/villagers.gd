class_name Villagers
extends RefCounted
@warning_ignore_start("integer_division")
## Os moradores da vila, com uma "utility AI" simples (como em The Sims):
## cada construção anuncia o que oferece (água, comida, trabalho), e o morador
## escolhe a de maior peso, que cresce com a necessidade dele.


static func register(sim: Simulation) -> void:
	sim.register_tick_system(tick)
	sim.register_daily_system(run_day)


## Um dia: as necessidades sobem, quem passou do limite vai embora,
## e chega gente nova se a vila cresceu.
static func run_day(sim: Simulation) -> void:
	var v := sim.state.village
	var f := sim.state.field
	if v == null or f == null:
		return
	var vc: Dictionary = sim.config.village.get("villagers", {})
	for p in f.of_kind(Actor.VILLAGER):
		p.data["hunger"] = float(p.data.get("hunger", 0.0)) + float(vc.get("hunger_per_day", 0.2))
		p.data["thirst"] = float(p.data.get("thirst", 0.0)) + float(vc.get("thirst_per_day", 0.25))
		var limit := float(vc.get("leave_at", 1.0))
		if float(p.data.hunger) >= limit or float(p.data.thirst) >= limit:
			f.remove(p)
			sim.state.add_chronicle("CHRONICLE_VILLAGER_LEFT", {"name": str(p.data.get("name", ""))})
	var wanted := mini(v.buildings.size() / maxi(int(vc.get("one_per_buildings", 2)), 1), int(vc.get("max", 5)))
	if f.of_kind(Actor.VILLAGER).size() < wanted:
		var names: Array = vc.get("names", ["?"])
		var count := int(sim.state.flags.get("villagers_arrived", 0))
		var p := f.spawn(Actor.VILLAGER, "villager", Vector2(v.center) + Vector2(0.5, 1.5))
		p.speed = float(vc.get("speed", 2.0))
		p.data = {"name": str(names[count % names.size()]), "hunger": 0.0, "thirst": 0.0, "task": "", "target": [p.pos.x, p.pos.y]}
		sim.state.flags["villagers_arrived"] = count + 1
		sim.state.add_chronicle("CHRONICLE_VILLAGER_ARRIVED", {"name": str(p.data.name)})


static func tick(sim: Simulation) -> void:
	var v := sim.state.village
	var f := sim.state.field
	if v == null or f == null or not f.successors.is_empty():
		return
	var dt := float(sim.config.get("time", {}).get("tick_seconds", 0.05))
	for p in f.of_kind(Actor.VILLAGER):
		p.tick_timers(dt)
		if p.timer("rest") > 0.0:
			continue
		if str(p.data.get("task", "")) == "":
			_choose(sim, p)
		var t: Array = p.data.get("target", [p.pos.x, p.pos.y])
		var goal := Vector2(float(t[0]), float(t[1]))
		var step := goal - p.pos
		if step.length() <= 0.6:
			_finish(sim, p)
			p.data["task"] = ""
			p.timers["rest"] = float(sim.config.village.get("villagers", {}).get("rest_seconds", 2.0))
		else:
			p.facing = step.normalized()
			p.pos += p.facing * minf(p.speed * dt, step.length())


## Escolhe a tarefa de maior peso entre o que as construções oferecem.
static func _choose(sim: Simulation, p: Actor) -> void:
	var v := sim.state.village
	var w: Dictionary = sim.config.village.get("villagers", {}).get("weights", {})
	var options: Array[Dictionary] = []
	var cistern := VillageSystem.nearest_building_of(v, p.pos, "cistern")
	if not cistern.is_empty():
		options.append({"task": "drink", "score": float(w.get("drink", 1.0)) * float(p.data.thirst), "cell": Vector2i(int(cistern.x), int(cistern.y))})
	var greenhouse := VillageSystem.nearest_building_of(v, p.pos, "greenhouse")
	if not greenhouse.is_empty() and int(v.stock.get("food", 0)) > 0:
		options.append({"task": "eat", "score": float(w.get("eat", 1.0)) * float(p.data.hunger), "cell": Vector2i(int(greenhouse.x), int(greenhouse.y))})
	if int(v.stock.get("seeds", 0)) > 0:
		var spot := _plant_spot(sim)
		if spot != EcoWorld.NO_CELL:
			options.append({"task": "plant", "score": float(w.get("plant", 0.3)), "cell": spot})
	var workshop := VillageSystem.nearest_building_of(v, p.pos, "workshop")
	if not workshop.is_empty() and int(v.stock.get("tainted_material", 0)) >= 2:
		options.append({"task": "work", "score": float(w.get("work", 0.3)), "cell": Vector2i(int(workshop.x), int(workshop.y))})
	var r := float(v.radius) * 0.6
	var wander := Vector2(v.center) + Vector2(0.5, 0.5) + Vector2.from_angle(sim.state.rng.randf() * TAU) * sim.state.rng.randf_range(1.0, r)
	var best := {"task": "wander", "score": float(w.get("wander", 0.05)), "pos": wander}
	for o in options:
		if float(o.score) > float(best.score):
			best = o
	var target: Vector2 = best.pos if best.has("pos") else Vector2(best.cell) + Vector2(0.5, 0.5)
	p.data["task"] = best.task
	p.data["target"] = [target.x, target.y]
	if best.has("cell"):
		p.data["cell"] = [best.cell.x, best.cell.y]


static func _finish(sim: Simulation, p: Actor) -> void:
	var v := sim.state.village
	var task := str(p.data.get("task", ""))
	var cell: Array = p.data.get("cell", [0, 0])
	match task:
		"drink":
			p.data["thirst"] = 0.0
		"eat":
			if int(v.stock.get("food", 0)) > 0:
				v.stock["food"] = int(v.stock.food) - 1
				p.data["hunger"] = 0.0
		"plant":
			if int(v.stock.get("seeds", 0)) > 0 and PlantingSystem.apply(sim, PlantingSystem.command(int(cell[0]), int(cell[1]))).ok:
				v.stock["seeds"] = int(v.stock.seeds) - 1
		"work":
			# Um turno na oficina: transforma material contaminado em peças.
			var spec: Dictionary = sim.config.village.get("buildings", {}).get("workshop", {})
			var amount := int(spec.get("convert_amount", 2))
			if int(v.stock.get("tainted_material", 0)) >= amount:
				v.stock["tainted_material"] = int(v.stock.tainted_material) - amount
				v.stock["parts"] = int(v.stock.get("parts", 0)) + 1


## Uma célula vazia, de terra e limpa o bastante dentro da vila (ou EcoWorld.NO_CELL).
static func _plant_spot(sim: Simulation) -> Vector2i:
	var v := sim.state.village
	var g := sim.state.grid
	var max_pol := float(sim.config.get("commands", {}).get("plant", {}).get("max_pollution", 0.85))
	var spots: Array[Vector2i] = []
	for y in range(v.center.y - v.radius, v.center.y + v.radius + 1):
		for x in range(v.center.x - v.radius, v.center.x + v.radius + 1):
			if not g.in_bounds(x, y) or not v.contains(x, y) or not g.can_grow(x, y):
				continue
			if Vector2i(x, y) == v.center or not v.building_at(x, y).is_empty():
				continue
			if g.get_value("vegetation", x, y) <= 0.0 and g.get_value("pollution", x, y) <= max_pol:
				spots.append(Vector2i(x, y))
	if spots.is_empty():
		return EcoWorld.NO_CELL
	return spots[sim.state.rng.randi_range(0, spots.size() - 1)]
