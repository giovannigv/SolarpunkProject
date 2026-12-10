class_name FieldGen
extends RefCounted
## Põe no mapa o que a Etapa 2 precisa: o ponto de chegada dos caídos,
## um ninho de fauna mutada, uma ruína dos Strata e o primeiro caído.
## Usa o gerador do mundo, então mesma semente = mesmo campo.
@warning_ignore_start("integer_division")


## Cria o campo no estado (se a config tiver "field").
static func populate(state: WorldState, config: Dictionary) -> void:
	var fc: Dictionary = config.get("field", {})
	if fc.is_empty():
		return
	var g := state.grid
	var f := FieldState.new()
	state.field = f
	var area := _search_area(g)
	var center := area.get_center()
	f.landing = _nearest_land(g, area, center)
	var near := float(fc.get("placement", {}).get("max_distance", 22.0))
	var nest_cell: Vector2i
	if g.bounded:
		nest_cell = _pick_land(state, area, func(c: Vector2i) -> bool:
			return c.y < maxi(g.height / 3, 3) and Vector2(c).distance_to(f.landing) >= minf(10.0, g.height * 0.4))
	else:
		nest_cell = _pick_land(state, area, func(c: Vector2i) -> bool:
			var d := Vector2(c).distance_to(f.landing)
			return d >= 10.0 and d <= near)
	var nest := f.spawn(Actor.NEST, "nest", Vector2(nest_cell) + Vector2(0.5, 0.5))
	nest.grau = int(fc.get("nest", {}).get("grau", 3))
	nest.data = {"active": true, "progress": 0.0}
	nest.timers["spawn"] = float(fc.get("nest", {}).get("spawn_every", 9.0))
	pollute_around(g, nest_cell, fc.get("nest", {}))
	var spread := minf(8.0, g.width * 0.25) if g.bounded else 8.0
	var far := INF if g.bounded else near
	var ruin_cell := _pick_land(state, area, func(c: Vector2i) -> bool:
		return Vector2(c).distance_to(f.landing) >= spread and Vector2(c).distance_to(f.landing) <= far and Vector2(c).distance_to(Vector2(nest_cell)) >= spread)
	var ruin := f.spawn(Actor.RUIN, "strata_ruin", Vector2(ruin_cell) + Vector2(0.5, 0.5))
	ruin.data = {"read": false}
	FieldSystem.spawn_faller(state, fc, Fallers.first(fc, state.rng))


## Deixa a área do ninho poluída (o ninho nasce da poluição, §11).
static func pollute_around(g: EcoWorld, cell: Vector2i, nest_config: Dictionary) -> void:
	var r := int(nest_config.get("pollution_radius", 3))
	var level := float(nest_config.get("pollution_level", 0.75))
	for y in range(cell.y - r, cell.y + r + 1):
		for x in range(cell.x - r, cell.x + r + 1):
			if g.in_bounds(x, y) and Vector2(x, y).distance_to(Vector2(cell)) <= r:
				g.set_value("pollution", x, y, maxf(g.get_value("pollution", x, y), level))


## Onde procurar lugares: o mapa limitado inteiro, ou os pedaços em volta da origem.
static func _search_area(g: EcoWorld) -> Rect2i:
	if g.bounded:
		return g.bounds
	var cs := g.chunk_size
	return Rect2i(-cs, -cs, cs * 3, cs * 3)


static func _is_land(g: EcoWorld, c: Vector2i) -> bool:
	return g.in_bounds(c.x, c.y) and not g.is_water(c.x, c.y) and not g.is_blocked(c.x, c.y)


static func _nearest_land(g: EcoWorld, area: Rect2i, from: Vector2i) -> Vector2:
	for radius in maxi(area.size.x, area.size.y):
		for dy in range(-radius, radius + 1):
			for dx in range(-radius, radius + 1):
				var c := from + Vector2i(dx, dy)
				if _is_land(g, c):
					return Vector2(c) + Vector2(0.5, 0.5)
	return Vector2(from)


## Sorteia uma célula de terra que passe no filtro (ou qualquer terra, se nenhuma passar).
static func _pick_land(state: WorldState, area: Rect2i, ok: Callable) -> Vector2i:
	var g := state.grid
	var good: Array[Vector2i] = []
	var any: Array[Vector2i] = []
	for y in range(area.position.y, area.end.y):
		for x in range(area.position.x, area.end.x):
			var c := Vector2i(x, y)
			if not _is_land(g, c):
				continue
			any.append(c)
			if ok.call(c):
				good.append(c)
	var pool := good if not good.is_empty() else any
	return pool[state.rng.randi_range(0, pool.size() - 1)]
