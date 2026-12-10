class_name EcologySystem
extends RefCounted
@warning_ignore_start("integer_division")  # divisões inteiras aqui são de propósito (índice -> x, y)
## Regras diárias da grade ecológica (Etapa 1). Roda uma vez por dia de jogo.
##
## Em ordem:
## 1. A nascente do rio vaza poluição, e o rio a leva rio abaixo.
## 2. Umidade e poluição se espalham para as vizinhas (difusão).
## 3. A terra recebe um pouco de chuva e evapora (menos à sombra); a água fica sempre molhada.
## 4. Cada célula sustenta até um tanto de vegetação, conforme a sua "saúde";
##    as plantas crescem até lá ou definham até lá.
## 5. Toda planta limpa um pouco o próprio solo; as maduras (árvores) limpam ao redor, seguram a umidade
##    e adubam o solo.
## 6. Árvores espalham mudas para vizinhas limpas o bastante (com sorteio da semente).
## 7. A biodiversidade segue a vegetação, devagar.
## Todos os números vêm de config.ecology (assets/data/core/world.json).


## Registra o sistema na simulação.
static func register(sim: Simulation) -> void:
	sim.register_daily_system(run_day)


## Roda um dia inteiro de ecologia nos pedaços ativos (perto do caído e da vila).
## Os pedaços dormindo fazem um resumo quando acordam ([WorldStreaming]).
static func run_day(sim: Simulation) -> void:
	var world := sim.state.grid
	for key in world.active:
		run_grid(sim, world.chunks[key])
		world.last_day[key] = sim.state.day
	_check_milestones(sim, float(sim.config.get("ecology", {}).get("mature_at", 0.6)))


## Um dia de ecologia numa grade (um pedaço). Nas bordas do pedaço a vizinha
## que falta conta como a própria célula (simplificação: sem troca entre pedaços).
static func run_grid(sim: Simulation, g: EcoGrid) -> void:
	var r: Dictionary = sim.config.get("ecology", {})
	var rng := sim.state.rng
	var w := g.width
	var h := g.height
	var n := w * h
	var terrain := g.terrain
	var water := EcoGrid.Terrain.WATER
	var soil := EcoGrid.Terrain.SOIL
	var water_mixing := float(r.get("water_mixing", 0.0))

	var source_pollution := float(r.get("source_pollution", 0.9))
	var river_flow := float(r.get("river_flow", 0.5))
	var moisture_diffusion := float(r.get("moisture_diffusion", 0.2))
	var pollution_diffusion := float(r.get("pollution_diffusion", 0.05))
	var pollution_decay := float(r.get("pollution_decay", 0.002))
	var evaporation := float(r.get("evaporation", 0.02))
	var shade := float(r.get("shade", 0.6))
	var rain := float(r.get("rain", 0.003))
	var growth_rate := float(r.get("growth_rate", 0.04))
	var health_base := float(r.get("health_base", 0.0))
	var health_moisture := float(r.get("health_moisture", 0.6))
	var health_fertility := float(r.get("health_fertility", 0.6))
	var health_pollution := float(r.get("health_pollution", 0.8))
	var capacity_scale := float(r.get("capacity_scale", 2.0))
	var fertility_cap := float(r.get("tree_fertility_cap", 0.6))
	var death_below := float(r.get("death_below", 0.02))
	var mature := float(r.get("mature_at", 0.6))
	var cleaning := float(r.get("tree_cleaning", 0.01))
	var plant_cleaning := float(r.get("plant_cleaning", 0.003))
	var transpiration := float(r.get("tree_moisture", 0.01))
	var compost := float(r.get("tree_fertility", 0.002))
	var spread_chance := float(r.get("spread_chance", 0.03))
	var seedling := float(r.get("seedling", 0.1))
	var seedling_max_pollution := float(r.get("seedling_max_pollution", 0.6))
	var biodiversity_rate := float(r.get("biodiversity_rate", 0.01))

	var moist := g.get_layer("moisture")
	var pol := g.get_layer("pollution")
	var veg := g.get_layer("vegetation")
	var fert := g.get_layer("fertility")
	var bio := g.get_layer("biodiversity")
	var light := g.get_layer("light")
	# Na sombra da Umbra (Etapa 3) as plantas crescem mais devagar.
	var dark_growth := float(r.get("dark_growth", 0.3))

	# 1. Rio: a nascente vaza, e cada trecho puxa a poluição do trecho de cima.
	# Vai da foz para a nascente, para cada trecho usar o valor "de ontem" do vizinho.
	var river := g.river
	if river.size() > 0:
		pol[river[0]] = maxf(pol[river[0]], source_pollution)
		for k in range(river.size() - 1, 0, -1):
			pol[river[k]] = lerpf(pol[river[k]], pol[river[k - 1]], river_flow)

	# 2. Difusão.
	moist = _diffuse(moist, w, h, moisture_diffusion)
	pol = _diffuse(pol, w, h, pollution_diffusion)
	# A água mistura a sujeira com a água vizinha (rios e lagos sem nascente marcada).
	if water_mixing > 0.0:
		pol = _diffuse_water(pol, terrain, w, h, water_mixing)

	# 3 a 5. Célula por célula.
	for i in n:
		if terrain[i] == water:
			moist[i] = 1.0
			pol[i] -= pol[i] * pollution_decay
			continue
		if terrain[i] != soil:
			# Rocha e trilha: nada cresce, mas a sujeira se desfaz devagar.
			pol[i] -= pol[i] * pollution_decay
			veg[i] = 0.0
			bio[i] = clampf(bio[i] - bio[i] * biodiversity_rate, 0.0, 1.0)
			continue
		var v := veg[i]
		moist[i] += rain - moist[i] * evaporation * (1.0 - v * shade)
		pol[i] -= pol[i] * pollution_decay
		if v > 0.0:
			var health := health_base + health_moisture * moist[i] + health_fertility * fert[i] - health_pollution * pol[i]
			# Cada célula sustenta até um tanto de vegetação ("capacidade"):
			# a planta cresce até lá, ou definha até lá se a célula piorou.
			var capacity := clampf(health * capacity_scale, 0.0, 1.0)
			var rate := growth_rate * lerpf(dark_growth, 1.0, light[i]) if capacity > v else growth_rate
			v += rate * (capacity - v)
			if v < death_below:
				v = 0.0
			veg[i] = clampf(v, 0.0, 1.0)
			# Toda planta limpa um pouco o próprio solo (fitorremediação).
			pol[i] -= plant_cleaning * v
			if v >= mature:
				var x := i % w
				var y := i / w
				var amount := cleaning * v
				pol[i] -= amount
				if x > 0: pol[i - 1] -= amount
				if x < w - 1: pol[i + 1] -= amount
				if y > 0: pol[i - w] -= amount
				if y < h - 1: pol[i + w] -= amount
				moist[i] += transpiration * v
				fert[i] += compost * v * maxf(fertility_cap - fert[i], 0.0)
		bio[i] = clampf(bio[i] + (veg[i] - bio[i]) * biodiversity_rate, 0.0, 1.0)
		moist[i] = clampf(moist[i], 0.0, 1.0)
		fert[i] = clampf(fert[i], 0.0, 1.0)

	# 6. Mudas. Só árvores sorteiam, e o sorteio vem do gerador do mundo.
	for i in n:
		if veg[i] < mature or rng.randf() >= spread_chance:
			continue
		var x := i % w
		var y := i / w
		var target := -1
		match rng.randi_range(0, 3):
			0: target = i - 1 if x > 0 else -1
			1: target = i + 1 if x < w - 1 else -1
			2: target = i - w if y > 0 else -1
			3: target = i + w if y < h - 1 else -1
		if target >= 0 and terrain[target] == soil and veg[target] == 0.0 and pol[target] <= seedling_max_pollution:
			veg[target] = seedling

	# A poluição volta para 0..1 por último, porque as árvores limpam as vizinhas
	# (inclusive as que o laço já tinha passado). As outras camadas já foram presas acima.
	for i in n:
		pol[i] = clampf(pol[i], 0.0, 1.0)

	g.set_layer("moisture", moist)
	g.set_layer("pollution", pol)
	g.set_layer("vegetation", veg)
	g.set_layer("fertility", fert)
	g.set_layer("biodiversity", bio)


## Difusão em 4 vizinhos: cada célula se aproxima da média das vizinhas.
## Nas bordas, a vizinha que falta conta como a própria célula.
static func _diffuse(src: PackedFloat32Array, w: int, h: int, rate: float) -> PackedFloat32Array:
	if rate <= 0.0:
		return src
	var out := src.duplicate()
	for y in h:
		var row := y * w
		for x in w:
			var i := row + x
			var c := src[i]
			var total := (src[i - 1] if x > 0 else c) + (src[i + 1] if x < w - 1 else c)
			total += (src[i - w] if y > 0 else c) + (src[i + w] if y < h - 1 else c)
			out[i] = c + rate * (total * 0.25 - c)
	return out


## Mistura só entre células de água vizinhas (a terra não entra na conta).
static func _diffuse_water(src: PackedFloat32Array, terrain: PackedByteArray, w: int, h: int, rate: float) -> PackedFloat32Array:
	var out := src.duplicate()
	var water := EcoGrid.Terrain.WATER
	for y in h:
		var row := y * w
		for x in w:
			var i := row + x
			if terrain[i] != water:
				continue
			var total := 0.0
			var count := 0
			for j: int in [i - 1 if x > 0 else -1, i + 1 if x < w - 1 else -1, i - w if y > 0 else -1, i + w if y < h - 1 else -1]:
				if j >= 0 and terrain[j] == water:
					total += src[j]
					count += 1
			if count > 0:
				out[i] = src[i] + rate * (total / count - src[i])
	return out


## Marcos da Crônica que a ecologia pode disparar (cada um uma vez só).
static func _check_milestones(sim: Simulation, mature: float) -> void:
	var s := sim.state
	var world := s.grid
	if not s.flags.get("first_tree", false):
		for key in world.active:
			var found := false
			for v in world.chunks[key].get_layer("vegetation"):
				if v >= mature:
					found = true
					break
			if found:
				s.flags["first_tree"] = true
				s.add_chronicle("CHRONICLE_FIRST_TREE")
				break
	if s.flags.get("river_clean", false):
		return
	var threshold := float(sim.config.get("ecology", {}).get("river_clean_below", 0.25))
	if world.bounded:
		var g := world.single()
		if g.river.size() > 0 and g.get_layer("pollution")[g.river[g.river.size() - 1]] < threshold:
			s.flags["river_clean"] = true
			s.add_chronicle("CHRONICLE_RIVER_CLEAN")
		return
	# Mundo infinito: a água dos pedaços ativos, na média, ficou limpa.
	var total := 0.0
	var count := 0
	for key in world.active:
		var g: EcoGrid = world.chunks[key]
		var pol := g.get_layer("pollution")
		for i in g.terrain.size():
			if g.terrain[i] == EcoGrid.Terrain.WATER:
				total += pol[i]
				count += 1
	if count >= 8 and total / count < threshold:
		s.flags["river_clean"] = true
		s.add_chronicle("CHRONICLE_RIVER_CLEAN")
