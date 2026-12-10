class_name Settlements
extends RefCounted
## Lugares do mundo que não são a vila do jogador (B2: Riverfield).
## Ficam numa região pintada; as construções são sólidas (ninguém atravessa)
## e a caravana sai de lá de verdade, anda até a vila, fica e volta.
## Números em assets/data/core/riverfield.json (config.settlements.<id>).
## Sem esse dado, a caravana aparece na vila como antes (testes antigos).

## Estados da caravana (Actor.data.state).
const GOING := "going"
const STAYING := "staying"
const RETURNING := "returning"


static func register(sim: Simulation) -> void:
	stamp_solids(sim)
	sim.register_tick_system(tick)


## Todos os lugares {id: spec}.
static func all(sim: Simulation) -> Dictionary:
	return sim.config.get("settlements", {})


## O lugar de onde vem a caravana ({} se não há).
static func caravan_home(sim: Simulation) -> Dictionary:
	for id: String in all(sim):
		var spec: Dictionary = all(sim)[id]
		if spec.has("caravan"):
			return spec
	return {}


static func _vec2(a: Variant, fallback := Vector2.ZERO) -> Vector2:
	if a is Array and a.size() >= 2:
		return Vector2(float(a[0]), float(a[1]))
	return fallback


## Onde se troca no lugar (posição em células, com fração).
static func trade_spot(spec: Dictionary) -> Vector2:
	return _vec2(spec.get("trade_spot"), _vec2(spec.get("center")))


## Células sólidas de uma construção: as [code]solid[/code] últimas linhas
## do retângulo [code]cell[/code] + [code]size[/code] (o "pé" do prédio).
static func footprint(b: Dictionary) -> Array[Vector2i]:
	var out: Array[Vector2i] = []
	var cell := Vector2i(_vec2(b.get("cell")))
	var size := Vector2i(_vec2(b.get("size"), Vector2.ONE))
	var solid := Vector2i(_vec2(b.get("solid"), Vector2(size.x, mini(size.y, 2))))
	var x0 := cell.x + (size.x - solid.x) / 2
	var y0 := cell.y + size.y - solid.y
	for y in solid.y:
		for x in solid.x:
			out.append(Vector2i(x0 + x, y0 + y))
	return out


## Pés da construção em células (meio da linha de baixo), para a tela.
static func feet(b: Dictionary) -> Vector2:
	var cell := _vec2(b.get("cell"))
	var size := _vec2(b.get("size"), Vector2.ONE)
	return cell + Vector2(size.x / 2.0, size.y)


## Marca as construções como sólidas na grade (não vai para o save; refeito ao abrir).
static func stamp_solids(sim: Simulation) -> void:
	var g := sim.state.grid
	for id: String in all(sim):
		for b: Dictionary in all(sim)[id].get("buildings", []):
			for c in footprint(b):
				g.solids[c] = true


## Onde dá para trocar agora: "village" (caravana na vila), o id do lugar
## (o caído está na barraca de troca) ou "" (em lugar nenhum).
static func trade_place(sim: Simulation) -> String:
	if VillageSystem.trader_here(sim):
		return "village"
	var f := sim.state.field
	var me := f.faller() if f != null else null
	if me == null:
		return ""
	for id: String in all(sim):
		var spec: Dictionary = all(sim)[id]
		if spec.has("trade_spot") and me.pos.distance_to(trade_spot(spec)) <= float(spec.get("trade_reach", 2.5)):
			return id
	return ""


## Em que lugar fica a posição ("" se em nenhum).
static func place_at(sim: Simulation, pos: Vector2) -> String:
	for id: String in all(sim):
		var spec: Dictionary = all(sim)[id]
		if pos.distance_to(_vec2(spec.get("center"))) <= float(spec.get("radius", 12)):
			return id
	return ""


# --- Caravana ----------------------------------------------------------------

## Chamado pelo sistema diário da vila quando é dia de caravana.
## Devolve false se não há lugar de origem (aí a vila faz do jeito antigo).
static func send_caravan(sim: Simulation) -> bool:
	var home := caravan_home(sim)
	if home.is_empty():
		return false
	var f := sim.state.field
	if not f.of_kind(Actor.TRADER).is_empty():
		return true  # já tem uma na estrada
	var t := f.spawn(Actor.TRADER, str(home.get("id", "riverfield")), trade_spot(home))
	t.speed = float(home.caravan.get("speed", 5.0))
	t.data["state"] = GOING
	f.notify("UI_CARAVAN_LEFT")
	return true


## Fim da estadia: a caravana volta para casa.
static func daily(sim: Simulation) -> void:
	var v := sim.state.village
	var f := sim.state.field
	if f == null:
		return
	for t in f.of_kind(Actor.TRADER):
		if str(t.data.get("state", "")) == STAYING and (v == null or sim.state.day > v.trader_until):
			t.data["state"] = RETURNING


static func tick(sim: Simulation) -> void:
	var f := sim.state.field
	if f == null:
		return
	var traders := f.of_kind(Actor.TRADER)
	if traders.is_empty():
		return
	var home := caravan_home(sim)
	var dt := float(sim.config.get("time", {}).get("tick_seconds", 0.05))
	var v := sim.state.village
	for t in traders:
		var state := str(t.data.get("state", ""))
		if state == "" or state == STAYING:
			continue
		if v == null:
			state = RETURNING
			t.data["state"] = RETURNING
		var target := trade_spot(home) if state == RETURNING or v == null else Vector2(v.center) + Vector2(2.0, 0.5)
		if _walk(sim.state.grid, t, target, dt):
			if state == RETURNING:
				f.remove(t)
			else:
				t.data["state"] = STAYING
				var tc: Dictionary = sim.config.village.get("trade", {})
				v.trader_until = sim.state.day + int(tc.get("stays_days", 3)) - 1
				sim.state.add_chronicle("CHRONICLE_TRADER")
				f.notify("CHRONICLE_TRADER")


## Anda um passo até [param target]. Desvia de rocha e prédio deslizando; se
## travar (ou o pedaço não está carregado), passa assim mesmo. True se chegou.
static func _walk(g: EcoWorld, t: Actor, target: Vector2, dt: float) -> bool:
	var to := target - t.pos
	var step := t.speed * dt
	if to.length() <= step:
		t.pos = target
		return true
	var dir := to.normalized()
	t.facing = dir
	var moved := FieldSystem.move_blocked(g, t.pos, dir * step)
	if moved.distance_to(t.pos) < step * 0.3:
		moved = t.pos + dir * step
	t.pos = moved
	return false
