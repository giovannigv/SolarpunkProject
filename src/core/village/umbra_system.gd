class_name UmbraSystem
extends RefCounted
## A passagem da Umbra: uma vez por ano, a sombra do reino de Solenne cruza
## o vale. Solenne é levada pelos ventos (P2 = B), então a data varia um pouco
## e a direção é sorteada a cada ano. Na sombra, os painéis quase não geram e
## as plantas crescem devagar: energia limpa não é energia justa.
## Números em assets/data/core/umbra.json (config.umbra).


static func register(sim: Simulation) -> void:
	sim.register_daily_system(run_day)


## O plano do ano: {"start": dia absoluto, "dir": [x, y]}. Sorteado no 1º dia do ano.
static func plan_for_year(sim: Simulation, year: int) -> Dictionary:
	var key := "umbra_%d" % year
	if not sim.state.flags.has(key):
		var uc: Dictionary = sim.config.umbra
		var days_per_year := int(sim.config.get("calendar", {}).get("days_per_year", 120))
		var variation := int(uc.get("day_variation", 12))
		var start := (year - 1) * days_per_year + int(uc.get("base_day_of_year", 60)) + sim.state.rng.randi_range(-variation, variation)
		var dir := Vector2.from_angle(sim.state.rng.randf() * TAU)
		sim.state.flags[key] = {"start": start, "dir": [dir.x, dir.y]}
	return sim.state.flags[key]


## Quanto da passagem já foi (0 a 1), ou -1 se a Umbra não está passando.
static func progress(sim: Simulation) -> float:
	var days_per_year := int(sim.config.get("calendar", {}).get("days_per_year", 120))
	var year := GameClock.year_of(sim.state.day, days_per_year)
	var plan := plan_for_year(sim, year)
	var duration := maxi(int(sim.config.umbra.get("duration_days", 8)), 1)
	var p := float(sim.state.day - int(plan.start)) / duration
	return p if p >= 0.0 and p <= 1.0 else -1.0


## Dias até a próxima passagem (0 = está passando, -1 = já passou este ano).
static func days_until(sim: Simulation) -> int:
	var days_per_year := int(sim.config.get("calendar", {}).get("days_per_year", 120))
	var plan := plan_for_year(sim, GameClock.year_of(sim.state.day, days_per_year))
	var d := int(plan.start) - sim.state.day
	if d >= 0:
		return d
	return 0 if progress(sim) >= 0.0 else -1


static func run_day(sim: Simulation) -> void:
	var world := sim.state.grid
	var uc: Dictionary = sim.config.umbra
	var p := progress(sim)
	if p < 0.0:
		if sim.state.flags.get("umbra_dark", false):
			for key in world.sorted_keys():
				var light: PackedFloat32Array = world.chunks[key].get_layer("light")
				light.fill(1.0)
				world.chunks[key].set_layer("light", light)
			sim.state.flags["umbra_dark"] = false
		var until := days_until(sim)
		if until == int(uc.get("warning_days", 3)) and sim.state.field != null:
			sim.state.field.notify("UI_UMBRA_SOON", {"n": until})
		return
	if not sim.state.flags.get("umbra_dark", false):
		sim.state.flags["umbra_dark"] = true
		sim.state.add_chronicle("CHRONICLE_UMBRA")
	var days_per_year := int(sim.config.get("calendar", {}).get("days_per_year", 120))
	var plan := plan_for_year(sim, GameClock.year_of(sim.state.day, days_per_year))
	var dir := Vector2(float(plan.dir[0]), float(plan.dir[1]))
	# A faixa de sombra atravessa a região na direção do vento.
	# Mapa limitado: centrada no mapa. Mundo infinito: centrada na vila (ou na chegada).
	var center: Vector2
	var half: Vector2
	if world.bounded:
		half = Vector2(world.bounds.size) / 2.0
		center = Vector2(world.bounds.position) + half
	else:
		var r := float(uc.get("reach_cells", 48))
		half = Vector2(r, r)
		center = Vector2(sim.state.village.center) if sim.state.village != null else (sim.state.field.landing if sim.state.field != null else Vector2.ZERO)
	var reach := absf(dir.x) * half.x + absf(dir.y) * half.y
	var band_center := lerpf(-reach * 1.4, reach * 1.4, p)
	var band := float(uc.get("band_width", 0.45)) * reach * 2.0
	var min_light := float(uc.get("min_light", 0.15))
	# Só os pedaços perto da região (o resto do mundo infinito fica como está).
	var region := Rect2(center - half * 1.6, half * 3.2)
	for key in world.sorted_keys():
		var g: EcoGrid = world.chunks[key]
		var origin := Vector2(world.chunk_origin(key))
		if not world.bounded and not region.intersects(Rect2(origin, Vector2(g.width, g.height))):
			continue
		var light := g.get_layer("light")
		for y in g.height:
			for x in g.width:
				var along := (origin + Vector2(x + 0.5, y + 0.5) - center).dot(dir)
				var shade := clampf(1.0 - absf(along - band_center) / maxf(band / 2.0, 0.01), 0.0, 1.0)
				light[y * g.width + x] = lerpf(1.0, min_light, smoothstep(0.0, 1.0, shade * 1.6))
		g.set_layer("light", light)
