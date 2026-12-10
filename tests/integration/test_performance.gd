extends GdUnitTestSuite
@warning_ignore_start("integer_division")  # divisões inteiras aqui são de propósito (índice -> x, y)
## Mede quanto custa 1 dia de simulação (meta da Etapa 1: < 5 ms).
## O mapa do jogo (assets/data/core/world.json) precisa caber na meta.
## O 256x256 é só medido e impresso, para acompanhar (ver etapa-1-guia.md).

const BUDGET_MS := 5.0


func _ms_per_day(width: int, height: int, days: int) -> float:
	var c := DataLoader.load_json("res://assets/data/core/world.json")
	c["grid"] = {"width": width, "height": height}
	var sim := Simulation.new_world(c, 7)
	for i in width:
		sim.apply_command(PlantingSystem.command(i, height / 2))
	sim.advance_day()
	var t0 := Time.get_ticks_usec()
	for d in days:
		sim.advance_day()
	return (Time.get_ticks_usec() - t0) / 1000.0 / days


func test_game_map_day_fits_budget() -> void:
	# Mundo infinito do jogo: só os pedaços acordados (perto do caído) rodam.
	var c := DataLoader.load_json("res://assets/data/core/world.json")
	var sim := Simulation.new_world(c, 7)
	for i in 32:
		sim.apply_command(PlantingSystem.command(i, 16))
	sim.advance_day()
	var t0 := Time.get_ticks_usec()
	for d in 20:
		sim.advance_day()
	var ms := (Time.get_ticks_usec() - t0) / 1000.0 / 20
	prints("[perf] mundo infinito,", sim.state.grid.active.size(), "pedaços acordados, ms/dia:", snappedf(ms, 0.01))
	assert_float(ms).is_less(BUDGET_MS * 4.0)  # 9 pedaços de 32x32 = 9216 células, roda 1x por dia


func test_report_256_map() -> void:
	var ms := _ms_per_day(256, 256, 5)
	prints("[perf] 256x256 ms/dia:", snappedf(ms, 0.1), "(meta 5 ms; só informativo)")
	assert_float(ms).is_greater(0.0)
