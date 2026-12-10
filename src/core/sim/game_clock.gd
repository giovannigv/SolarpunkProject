class_name GameClock
extends RefCounted
@warning_ignore_start("integer_division")  # divisões inteiras aqui são de propósito (índice -> x, y)
## Relógio do jogo: transforma tempo real em dias de jogo, com velocidades
## (pausa, 1×, 3×, 10×). Não conhece a tela; a cena chama [method advance].

## Multiplicadores disponíveis, na ordem das teclas 1, 2, 3, 4.
var speeds: Array[float] = [0.0, 1.0, 3.0, 10.0]
## Segundos reais que um dia dura em 1×.
var seconds_per_day := 2.0
## Máximo de dias simulados num único quadro (evita travar se o jogo engasgar).
var max_days_per_frame := 4
## Posição atual em [member speeds].
var speed_index := 1
## Segundos de jogo por passo do campo em tempo real (Etapa 2).
var tick_seconds := 0.05

var _accumulated := 0.0
var _tick_accumulated := 0.0
var _speed_before_pause := 1


## Configura a partir de config.time.
func _init(time_config: Dictionary = {}) -> void:
	if time_config.has("speeds"):
		speeds.assign(time_config["speeds"])
	seconds_per_day = float(time_config.get("seconds_per_day", seconds_per_day))
	max_days_per_frame = int(time_config.get("max_days_per_frame", max_days_per_frame))
	speed_index = clampi(int(time_config.get("start_speed", speed_index)), 0, speeds.size() - 1)
	tick_seconds = float(time_config.get("tick_seconds", tick_seconds))


## Multiplicador atual (0 = pausado).
func speed() -> float:
	return speeds[speed_index]


## Diz se está pausado.
func is_paused() -> bool:
	return speed() <= 0.0


## Escolhe a velocidade pela posição na lista.
func set_speed_index(index: int) -> void:
	speed_index = clampi(index, 0, speeds.size() - 1)
	if not is_paused():
		_speed_before_pause = speed_index


## Pausa, ou volta à velocidade de antes da pausa.
func toggle_pause() -> void:
	if is_paused():
		set_speed_index(_speed_before_pause)
	else:
		_speed_before_pause = speed_index
		speed_index = 0


## Soma o tempo real que passou e devolve quantos dias de jogo devem rodar agora.
func advance(delta: float) -> int:
	if is_paused() or seconds_per_day <= 0.0:
		return 0
	_accumulated += delta * speed()
	var days := floori(_accumulated / seconds_per_day)
	if days > max_days_per_frame:
		days = max_days_per_frame
		_accumulated = 0.0  # descarta o atraso em vez de acumular sem fim
	else:
		_accumulated -= days * seconds_per_day
	return days


## Como [method advance], mas em passos (ticks). A simulação passa o dia
## sozinha a cada seconds_per_day / tick_seconds passos.
func advance_ticks(delta: float) -> int:
	if is_paused() or tick_seconds <= 0.0:
		return 0
	_tick_accumulated += delta * speed()
	var ticks := floori(_tick_accumulated / tick_seconds)
	var cap := maxi(roundi(max_days_per_frame * seconds_per_day / tick_seconds), 1)
	if ticks > cap:
		ticks = cap
		_tick_accumulated = 0.0
	else:
		_tick_accumulated -= ticks * tick_seconds
	return ticks


## Ano (começando em 1) de um dia de jogo.
static func year_of(day: int, days_per_year: int) -> int:
	return day / maxi(days_per_year, 1) + 1


## Dia dentro do ano (começando em 1).
static func day_of_year(day: int, days_per_year: int) -> int:
	return day % maxi(days_per_year, 1) + 1
