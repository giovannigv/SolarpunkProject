class_name FieldSystem
extends RefCounted
## O campo em tempo real (Etapa 2): o caído anda, luta, planta, colhe,
## lê ruínas, purifica o ninho, morre e é substituído.
##
## Roda em passos fixos ("ticks", config.time.tick_seconds). As decisões dos
## inimigos acontecem a cada config.field.decision_every_ticks (~2 por segundo);
## o resto (movimento, golpes) a cada tick. A tela só manda comandos.
## Sem dados (D16): o acaso fica no sorteio de candidatos, vagar e spawn.


## Registra comandos e sistemas.
static func register(sim: Simulation) -> void:
	sim.register_command("move", _cmd_move)
	sim.register_command("attack", _cmd_attack)
	sim.register_command("dodge", _cmd_dodge)
	sim.register_command("interact", _cmd_interact)
	sim.register_command("faller_plant", _cmd_plant)
	sim.register_command("choose_successor", _cmd_choose)
	sim.register_tick_system(tick)
	sim.register_daily_system(_daily_nests)


# --- Comandos ---------------------------------------------------------------

static func _field_and_faller(sim: Simulation) -> Array:
	var f := sim.state.field
	if f == null:
		return [null, null]
	return [f, f.faller()]


static func _vec(cmd: Dictionary) -> Vector2:
	var v := Vector2(float(cmd.get("dx", 0.0)), float(cmd.get("dy", 0.0)))
	return v.limit_length(1.0)


static func _cmd_move(sim: Simulation, cmd: Dictionary) -> Dictionary:
	var f := sim.state.field
	if f == null:
		return Simulation.fail("CMD_ERR_INVALID")
	f.move_input = _vec(cmd)
	return Simulation.ok()


static func _cmd_attack(sim: Simulation, cmd: Dictionary) -> Dictionary:
	var pair := _field_and_faller(sim)
	var f: FieldState = pair[0]
	var me: Actor = pair[1]
	if me == null:
		return Simulation.fail("CMD_ERR_INVALID")
	var w: Dictionary = sim.config.field.get("weapon", {})
	if me.timer("attack_cd") > 0.0 or me.timer("dodge") > 0.0:
		return Simulation.fail("CMD_ERR_COOLDOWN")
	var stages := clampi(int(cmd.get("stages", 0)), 0, int(w.get("empenho_max_stages", 3)))
	var cost := stages * float(w.get("empenho_stage_cost", 2))
	if cost > me.stamina:
		return Simulation.fail("UI_NO_STAMINA")
	_spend(me, cost, sim.config.field)
	var aim := _vec(cmd)
	if aim != Vector2.ZERO:
		me.facing = aim.normalized()
	me.timers["attack_cd"] = float(w.get("cooldown", 0.45))
	me.timers["swing"] = 0.15
	var reach := float(w.get("reach", 1.4))
	var half_arc := deg_to_rad(float(w.get("arc_degrees", 120))) / 2.0
	for e in f.of_kind(Actor.ENEMY):
		var to := e.pos - me.pos
		if to.length() <= reach and (to.length() < 0.2 or absf(me.facing.angle_to(to)) <= half_arc):
			_hit(e, me.damage, stages)
	return Simulation.ok()


static func _cmd_dodge(sim: Simulation, cmd: Dictionary) -> Dictionary:
	var pair := _field_and_faller(sim)
	var me: Actor = pair[1]
	if me == null:
		return Simulation.fail("CMD_ERR_INVALID")
	var d: Dictionary = sim.config.field.get("dodge", {})
	if me.timer("dodge_cd") > 0.0:
		return Simulation.fail("CMD_ERR_COOLDOWN")
	var cost := float(d.get("cost", 3))
	if cost > me.stamina:
		return Simulation.fail("UI_NO_STAMINA")
	var dir := _vec(cmd)
	if dir == Vector2.ZERO:
		dir = me.facing
	_spend(me, cost, sim.config.field)
	me.data["dodge_dir"] = [dir.normalized().x, dir.normalized().y]
	me.timers["dodge"] = float(d.get("duration", 0.2))
	me.timers["dodge_cd"] = float(d.get("cooldown", 0.6))
	return Simulation.ok()


static func _cmd_plant(sim: Simulation, cmd: Dictionary) -> Dictionary:
	var pair := _field_and_faller(sim)
	var f: FieldState = pair[0]
	var me: Actor = pair[1]
	if me == null:
		return Simulation.fail("CMD_ERR_INVALID")
	var cell := Vector2(int(cmd.get("x", -1)), int(cmd.get("y", -1)))
	if me.pos.distance_to(cell + Vector2(0.5, 0.5)) > float(sim.config.field.get("faller", {}).get("plant_reach", 1.6)):
		return Simulation.fail("UI_TOO_FAR")
	if int(f.backpack.get("seeds", 0)) <= 0:
		return Simulation.fail("UI_NO_SEEDS")
	var result := PlantingSystem.apply(sim, PlantingSystem.command(int(cell.x), int(cell.y)))
	if result.ok:
		f.backpack["seeds"] = int(f.backpack["seeds"]) - 1
	return result


## "interact" com hold=true: ação única (túmulo, ruína, colher sementes) ou
## começa a purificar o ninho; hold=false para de purificar.
static func _cmd_interact(sim: Simulation, cmd: Dictionary) -> Dictionary:
	var pair := _field_and_faller(sim)
	var f: FieldState = pair[0]
	var me: Actor = pair[1]
	if me == null:
		return Simulation.fail("CMD_ERR_INVALID")
	if not cmd.get("hold", true):
		f.purifying = false
		return Simulation.ok()
	var fc: Dictionary = sim.config.field
	var reach := float(fc.get("faller", {}).get("interact_reach", 1.6))
	for grave in f.of_kind(Actor.GRAVE):
		if grave.pos.distance_to(me.pos) <= reach:
			return _recover_grave(f, grave)
	for ruin in f.of_kind(Actor.RUIN):
		if ruin.pos.distance_to(me.pos) <= reach and not ruin.data.get("read", false):
			return _read_ruin(sim, ruin)
	for nest in f.of_kind(Actor.NEST):
		if nest.pos.distance_to(me.pos) <= reach and nest.data.get("active", false):
			f.purifying = true
			return Simulation.ok()
	if VillageSystem.try_deposit(sim, me):
		return Simulation.ok()
	if _harvest(sim, me):
		return Simulation.ok()
	return Simulation.fail("UI_NOTHING_HERE")


static func _cmd_choose(sim: Simulation, cmd: Dictionary) -> Dictionary:
	var f := sim.state.field
	if f == null or f.successors.is_empty():
		return Simulation.fail("CMD_ERR_INVALID")
	var index := int(cmd.get("index", -1))
	if index < 0 or index >= f.successors.size():
		return Simulation.fail("CMD_ERR_INVALID")
	var chosen: Dictionary = f.successors[index]
	f.successors.clear()
	spawn_faller(sim.state, sim.config.field, chosen)
	return Simulation.ok()


# --- Tick -------------------------------------------------------------------

## Um passo do campo.
static func tick(sim: Simulation) -> void:
	var f := sim.state.field
	if f == null or not f.successors.is_empty():
		return
	var fc: Dictionary = sim.config.field
	var dt := float(sim.config.get("time", {}).get("tick_seconds", 0.05))
	var decide := sim.state.tick % maxi(int(fc.get("decision_every_ticks", 10)), 1) == 0
	var me := f.faller()
	if me == null:
		return
	_tick_faller(sim, f, me, dt)
	for e in f.of_kind(Actor.ENEMY):
		_tick_enemy(sim, e, me, dt, decide)
	for nest in f.of_kind(Actor.NEST):
		_tick_nest(sim, f, nest, dt)
	for a in f.of_kind(Actor.ENEMY):
		if a.hp <= 0.0:
			_enemy_died(sim, f, a)
	if me.hp <= 0.0:
		_faller_died(sim, f, me)


static func _tick_faller(sim: Simulation, f: FieldState, me: Actor, dt: float) -> void:
	var fc: Dictionary = sim.config.field
	var base: Dictionary = fc.get("faller", {})
	var g := sim.state.grid
	me.tick_timers(dt)
	var velocity := Vector2.ZERO
	if me.timer("dodge") > 0.0:
		var d: Array = me.data.get("dodge_dir", [0, 1])
		var dodge: Dictionary = fc.get("dodge", {})
		velocity = Vector2(float(d[0]), float(d[1])) * float(dodge.get("distance", 2.2)) / maxf(float(dodge.get("duration", 0.2)), 0.01)
	elif f.move_input != Vector2.ZERO:
		velocity = f.move_input * me.speed
		me.facing = f.move_input.normalized()
	if velocity != Vector2.ZERO:
		var cell := Vector2i(me.pos.floor())
		if g.in_bounds(cell.x, cell.y) and g.is_water(cell.x, cell.y):
			velocity *= float(base.get("water_speed_factor", 0.45))
		me.pos = move_blocked(g, me.pos, velocity * dt)
	# Purificar o ninho: custa Fôlego a cada passo (o Empenho do ninho, §11).
	if f.purifying:
		_tick_purify(sim, f, me, dt)
	# Recuperação.
	if me.timer("since_spent") <= 0.0:
		me.stamina = minf(me.stamina + float(base.get("stamina_regen", 2.5)) * dt, me.max_stamina)
	if me.timer("since_hurt") <= 0.0 and me.hp > 0.0:
		me.hp = minf(me.hp + float(base.get("hp_regen", 0.1)) * dt, me.max_hp)


## Anda [param delta] a partir de [param pos], um eixo de cada vez, sem entrar
## em rocha nem sair do mundo carregado (assim desliza pelas paredes).
static func move_blocked(g: EcoWorld, pos: Vector2, delta: Vector2) -> Vector2:
	var out := pos
	var nx := Vector2(pos.x + delta.x, pos.y)
	if not g.is_blocked(floori(nx.x), floori(nx.y)):
		out = nx
	var ny := Vector2(out.x, pos.y + delta.y)
	if not g.is_blocked(floori(ny.x), floori(ny.y)):
		out = ny
	return out


static func _tick_purify(sim: Simulation, f: FieldState, me: Actor, dt: float) -> void:
	var nc: Dictionary = sim.config.field.get("nest", {})
	var reach := float(sim.config.field.get("faller", {}).get("interact_reach", 1.6))
	var target: Actor = null
	for nest in f.of_kind(Actor.NEST):
		if nest.data.get("active", false) and nest.pos.distance_to(me.pos) <= reach:
			target = nest
	if target == null:
		f.purifying = false
		return
	var cost := float(nc.get("purify_stamina_per_second", 1.5)) * dt
	if me.stamina < cost:
		f.purifying = false
		f.notify("UI_NO_STAMINA")
		return
	_spend(me, cost, sim.config.field)
	var speed_bonus := float(me.data.get("purify_speed", 0.0))
	var progress := float(target.data.get("progress", 0.0)) + dt * (1.0 + speed_bonus)
	target.data["progress"] = progress
	var needed := float(nc.get("purify_seconds", 6.0))
	if progress >= needed:
		target.data["active"] = false
		f.purifying = false
		_clean_around(sim.state.grid, Vector2i(target.pos.floor()), nc)
		_gain_achados(f, int(sim.config.field.get("rewards", {}).get("achados_purify_nest", 5)))
		sim.state.add_chronicle("CHRONICLE_NEST_PURIFIED")
		f.notify("CHRONICLE_NEST_PURIFIED")


static func _tick_enemy(sim: Simulation, e: Actor, me: Actor, dt: float, decide: bool) -> void:
	var spec: Dictionary = sim.config.field.get("enemies", {}).get(e.type_id, {})
	e.tick_timers(dt)
	var dist := e.pos.distance_to(me.pos)
	var reach := float(spec.get("reach", 1.0))
	# Golpe em preparação: avisa antes (o jogador pode sair do alcance ou esquivar).
	if e.data.get("winding", false):
		if e.timer("windup") <= 0.0:
			e.data["winding"] = false
			e.timers["attack_cd"] = float(spec.get("cooldown", 1.0))
			var building_id := int(e.data.get("hit_building", 0))
			if building_id != 0:
				e.data["hit_building"] = 0
				VillageSystem.damage_building(sim, building_id, float(spec.get("damage", 1)))
				return
			if dist <= reach * 1.15 and me.timer("dodge") <= 0.0:
				me.hp -= float(spec.get("damage", 1))
				me.timers["since_hurt"] = float(sim.config.field.get("faller", {}).get("hp_regen_delay", 6.0))
				me.timers["hurt_flash"] = 0.2
			var spit := float(spec.get("spit_pollution", 0.0))
			if spit > 0.0:
				var c := Vector2i(me.pos.floor())
				if sim.state.grid.in_bounds(c.x, c.y):
					sim.state.grid.add_value("pollution", c.x, c.y, spit)
		return
	if decide or e.data.get("mode", "idle") == "idle":
		if dist <= float(spec.get("aggro", 5.0)):
			e.data["mode"] = "chase"
		elif e.data.get("raid", false) and sim.state.village != null:
			e.data["mode"] = "raid"
		else:
			e.data["mode"] = "wander"
			var home: Array = e.data.get("home", [e.pos.x, e.pos.y])
			var angle := sim.state.rng.randf() * TAU
			var r := sim.state.rng.randf_range(0.0, 2.5)
			var t := Vector2(float(home[0]), float(home[1])) + Vector2.from_angle(angle) * r
			e.data["target"] = [t.x, t.y]
	var goal := me.pos
	var speed := float(spec.get("speed", 2.0))
	if e.data.get("mode", "wander") == "chase":
		if dist <= reach and e.timer("attack_cd") <= 0.0:
			e.data["winding"] = true
			e.timers["windup"] = float(spec.get("windup", 0.5))
			e.facing = (me.pos - e.pos).normalized() if dist > 0.01 else e.facing
			return
		if dist <= reach * 0.85:
			return
	elif e.data.get("mode", "wander") == "raid":
		# Ataque à vila: vai na construção mais perto e bate nela.
		var b := VillageSystem.nearest_building(sim.state.village, e.pos)
		if b.is_empty():
			goal = Vector2(sim.state.village.center) + Vector2(0.5, 0.5)
			if e.pos.distance_to(goal) < 1.0:
				e.data["raid"] = false
				e.data["home"] = [goal.x, goal.y]
		else:
			goal = Vector2(int(b.x), int(b.y)) + Vector2(0.5, 0.5)
			if e.pos.distance_to(goal) <= reach + 0.5:
				if e.timer("attack_cd") <= 0.0:
					e.data["winding"] = true
					e.data["hit_building"] = int(b.id)
					e.timers["windup"] = float(spec.get("windup", 0.5))
				return
	else:
		var t: Array = e.data.get("target", [e.pos.x, e.pos.y])
		goal = Vector2(float(t[0]), float(t[1]))
		speed *= 0.4
	var step := goal - e.pos
	if step.length() > 0.05:
		e.facing = step.normalized()
		var g := sim.state.grid
		var c := Vector2i(e.pos.floor())
		if g.in_bounds(c.x, c.y) and g.is_water(c.x, c.y):
			speed *= 0.5
		e.pos = move_blocked(g, e.pos, e.facing * minf(speed * dt, step.length()))


static func _tick_nest(sim: Simulation, f: FieldState, nest: Actor, dt: float) -> void:
	if not nest.data.get("active", false):
		return
	var nc: Dictionary = sim.config.field.get("nest", {})
	nest.tick_timers(dt)
	if nest.timer("spawn") > 0.0:
		return
	var c := Vector2i(nest.pos.floor())
	var pollution := sim.state.grid.get_value("pollution", c.x, c.y)
	nest.timers["spawn"] = float(nc.get("spawn_every", 9.0)) / (1.0 + float(nc.get("polluted_spawn_bonus", 0.5)) * pollution)
	var alive := 0
	for e in f.of_kind(Actor.ENEMY):
		if int(e.data.get("nest", 0)) == nest.id:
			alive += 1
	if alive >= int(nc.get("max_alive", 4)):
		return
	var table: Array = nc.get("spawn_table", ["rust_rat"])
	var type_id := str(table[sim.state.rng.randi_range(0, table.size() - 1)])
	var offset := Vector2.from_angle(sim.state.rng.randf() * TAU) * 0.8
	spawn_enemy(sim, type_id, nest.pos + offset, nest.id)


## Os ninhos ativos mantêm a área poluída (rodam 1x por dia).
static func _daily_nests(sim: Simulation) -> void:
	var f := sim.state.field
	if f == null:
		return
	for nest in f.of_kind(Actor.NEST):
		if nest.data.get("active", false):
			FieldGen.pollute_around(sim.state.grid, Vector2i(nest.pos.floor()), sim.config.field.get("nest", {}))


# --- Criar, ferir, morrer ---------------------------------------------------

## Põe um caído no ponto de chegada, com os números da frase.
static func spawn_faller(state: WorldState, field_config: Dictionary, sentence: Dictionary) -> Actor:
	var f := state.field
	var st := Fallers.stats(field_config, sentence)
	var me := f.spawn(Actor.FALLER, "faller", f.landing)
	me.max_hp = st.max_hp
	me.hp = st.max_hp
	me.max_stamina = st.max_stamina
	me.stamina = st.max_stamina
	me.speed = st.speed
	me.damage = st.damage
	me.data = {"purify_speed": st.purify_speed, "achados_bonus": st.achados_bonus}
	f.faller_id = me.id
	f.faller_sentence = sentence.duplicate()
	f.backpack = field_config.get("faller", {}).get("start_backpack", {}).duplicate()
	for key: String in f.backpack:
		f.backpack[key] = int(f.backpack[key])
	f.achados = 0
	f.move_input = Vector2.ZERO
	f.purifying = false
	state.add_chronicle("CHRONICLE_FALLER_LANDED", {"sentence": sentence.duplicate()})
	return me


## Cria um inimigo.
static func spawn_enemy(sim: Simulation, type_id: String, pos: Vector2, nest_id: int = 0) -> Actor:
	var spec: Dictionary = sim.config.field.get("enemies", {}).get(type_id, {})
	var e := sim.state.field.spawn(Actor.ENEMY, type_id, pos)
	e.max_hp = float(spec.get("max_hp", 3))
	e.hp = e.max_hp
	e.grau = int(spec.get("grau", 0))
	e.speed = float(spec.get("speed", 2.0))
	e.data = {"nest": nest_id, "home": [pos.x, pos.y], "mode": "idle", "target": [pos.x, pos.y]}
	return e


## Dano com Grau (D16): cada estágio de Empenho baixa 1 Grau do alvo.
static func damage_after_grau(base_damage: float, grau: int, stages: int) -> float:
	return maxf(base_damage - maxi(grau - stages, 0), 0.0)


static func _hit(e: Actor, base_damage: float, stages: int) -> void:
	e.hp -= damage_after_grau(base_damage, e.grau, stages)
	e.timers["hurt_flash"] = 0.15
	# Golpe forte interrompe a preparação do inimigo.
	if stages > 0 and e.data.get("winding", false):
		e.data["winding"] = false
		e.timers["attack_cd"] = 0.4


static func _spend(me: Actor, amount: float, field_config: Dictionary) -> void:
	if amount <= 0.0:
		return
	me.stamina = maxf(me.stamina - amount, 0.0)
	me.timers["since_spent"] = float(field_config.get("faller", {}).get("stamina_regen_delay", 0.8))


static func _enemy_died(sim: Simulation, f: FieldState, e: Actor) -> void:
	f.remove(e)
	# Matar não dá Achados, só materiais (pilar 2).
	var spec: Dictionary = sim.config.field.get("enemies", {}).get(e.type_id, {})
	var loot: Dictionary = spec.get("loot", {})
	for key: String in loot:
		f.backpack[key] = int(f.backpack.get(key, 0)) + int(loot[key])
		f.notify("UI_LOOT", {"n": int(loot[key])})


static func _faller_died(sim: Simulation, f: FieldState, me: Actor) -> void:
	var keep := float(sim.config.field.get("rewards", {}).get("death_keep_fraction", 0.5))
	# D18: os Achados não gastos perdem metade; a outra metade vai para o túmulo.
	var grave := f.spawn(Actor.GRAVE, "grave", me.pos)
	grave.data = {"backpack": f.backpack.duplicate(), "achados": floori(f.achados * keep), "sentence": f.faller_sentence.duplicate()}
	sim.state.add_chronicle("CHRONICLE_FALLER_DIED", {"sentence": f.faller_sentence.duplicate()})
	f.remove(me)
	f.faller_id = 0
	f.deaths += 1
	f.backpack = {}
	f.achados = 0
	f.purifying = false
	f.move_input = Vector2.ZERO
	f.successors = Fallers.candidates(sim.config.field, sim.state.rng)


static func _recover_grave(f: FieldState, grave: Actor) -> Dictionary:
	var stored: Dictionary = grave.data.get("backpack", {})
	for key: String in stored:
		f.backpack[key] = int(f.backpack.get(key, 0)) + int(stored[key])
	var n := int(grave.data.get("achados", 0))
	f.achados += n
	f.remove(grave)
	f.notify("UI_GRAVE_RECOVERED", {"n": n})
	return Simulation.ok()


static func _read_ruin(sim: Simulation, ruin: Actor) -> Dictionary:
	var f := sim.state.field
	ruin.data["read"] = true
	_gain_achados(f, int(sim.config.field.get("rewards", {}).get("achados_read_ruin", 3)))
	var c := Vector2i(ruin.pos.floor())
	f.diary.append({"key": "DIARY_RUIN", "args": {"x": c.x, "y": c.y}})
	sim.state.add_chronicle("CHRONICLE_RUIN_READ")
	f.notify("CHRONICLE_RUIN_READ")
	return Simulation.ok()


static func _gain_achados(f: FieldState, n: int) -> void:
	var me := f.faller()
	var bonus := int(me.data.get("achados_bonus", 0)) if me != null else 0
	f.achados += n + bonus
	f.notify("UI_ACHADOS_GAINED", {"n": n + bonus})


## Colhe sementes de uma árvore madura ao alcance (com espera em dias por árvore).
static func _harvest(sim: Simulation, me: Actor) -> bool:
	var c := _harvestable_cell(sim, me)
	if c == EcoWorld.NO_CELL:
		return false
	var f := sim.state.field
	f.harvested[EcoWorld.cell_key(c.x, c.y)] = sim.state.day
	var n := int(sim.config.field.get("seeds", {}).get("harvest_from_mature", 1))
	f.backpack["seeds"] = int(f.backpack.get("seeds", 0)) + n
	f.notify("UI_SEEDS_GAINED", {"n": n})
	return true


## Uma árvore madura ao alcance que já pode dar sementes, ou [constant EcoWorld.NO_CELL].
static func _harvestable_cell(sim: Simulation, me: Actor) -> Vector2i:
	var f := sim.state.field
	var g := sim.state.grid
	var sc: Dictionary = sim.config.field.get("seeds", {})
	var mature := float(sim.config.get("ecology", {}).get("mature_at", 0.6))
	var reach := float(sim.config.field.get("faller", {}).get("interact_reach", 1.6))
	var center := Vector2i(me.pos.floor())
	for dy in range(-1, 2):
		for dx in range(-1, 2):
			var c := center + Vector2i(dx, dy)
			if not g.in_bounds(c.x, c.y) or g.get_value("vegetation", c.x, c.y) < mature:
				continue
			if me.pos.distance_to(Vector2(c) + Vector2(0.5, 0.5)) > reach:
				continue
			var key := EcoWorld.cell_key(c.x, c.y)
			if f.harvested.has(key) and sim.state.day - int(f.harvested[key]) < int(sc.get("harvest_cooldown_days", 3)):
				continue
			return c
	return EcoWorld.NO_CELL


## O que "interagir" faria agora, sem fazer nada (para a tela mostrar a dica).
## Devolve {"key": chave de tradução, "pos": posição em células} ou {}.
static func interact_hint(sim: Simulation) -> Dictionary:
	var f := sim.state.field
	var me := f.faller() if f != null else null
	if me == null:
		return {}
	var reach := float(sim.config.field.get("faller", {}).get("interact_reach", 1.6))
	for grave in f.of_kind(Actor.GRAVE):
		if grave.pos.distance_to(me.pos) <= reach:
			return {"key": "HINT_GRAVE", "pos": grave.pos}
	for ruin in f.of_kind(Actor.RUIN):
		if ruin.pos.distance_to(me.pos) <= reach and not ruin.data.get("read", false):
			return {"key": "HINT_RUIN", "pos": ruin.pos}
	for nest in f.of_kind(Actor.NEST):
		if nest.pos.distance_to(me.pos) <= reach and nest.data.get("active", false):
			return {"key": "HINT_NEST", "pos": nest.pos}
	for id: String in Settlements.all(sim):
		var spec: Dictionary = Settlements.all(sim)[id]
		if spec.has("trade_spot") and me.pos.distance_to(Settlements.trade_spot(spec)) <= float(spec.get("trade_reach", 2.5)):
			return {"key": "HINT_TRADE_PLACE", "pos": Settlements.trade_spot(spec), "cap": "G"}
	var v := sim.state.village
	if v != null:
		var heart := Vector2(v.center) + Vector2(0.5, 0.5)
		if me.pos.distance_to(heart) <= reach:
			return {"key": "HINT_HEART", "pos": heart}
	var c := _harvestable_cell(sim, me)
	if c != EcoWorld.NO_CELL:
		return {"key": "HINT_TREE", "pos": Vector2(c) + Vector2(0.5, 0.5)}
	return {}


static func _clean_around(g: EcoWorld, cell: Vector2i, nest_config: Dictionary) -> void:
	var r := int(nest_config.get("purify_radius", 4))
	var amount := float(nest_config.get("purify_cleaning", 0.5))
	for y in range(cell.y - r, cell.y + r + 1):
		for x in range(cell.x - r, cell.x + r + 1):
			if g.in_bounds(x, y) and Vector2(x, y).distance_to(Vector2(cell)) <= r:
				g.add_value("pollution", x, y, -amount)
