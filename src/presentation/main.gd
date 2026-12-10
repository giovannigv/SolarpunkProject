extends Node2D
## Cena principal: liga a simulação à tela. A interface fica no [Hud].
##
## Controles provisórios (vão para o InputMap quando houver menu de teclas):
## WASD = andar, clique = golpear (segure para carregar o Empenho),
## botão direito = plantar (ou colocar construção), E = interagir
## (segure perto do ninho para purificar), Espaço = esquiva, F = fundar a vila,
## B / T / G = painéis de construir / ensinar / trocar (números escolhem, Esc sai),
## P = pausa, 1–4 = velocidade, Tab = mapa de calor, roda = zoom,
## F1 = teclas, F5/F9 = salvar/carregar, F2 = idioma.

const CONFIG_PATH := "res://assets/data/core/world.json"
const FIELD_PATH := "res://assets/data/core/field.json"
const VILLAGE_PATH := "res://assets/data/core/village.json"
const UMBRA_PATH := "res://assets/data/core/umbra.json"
const SETTLEMENTS_PATH := "res://assets/data/core/riverfield.json"
const _NUMBER_KEYS := [KEY_1, KEY_2, KEY_3, KEY_4, KEY_5, KEY_6]
## Com um painel aberto o tempo anda devagar (não pausa: o mundo segue vivo).
const MENU_TIME_SCALE := 0.25

var _sim: Simulation
var _config: Dictionary
var _clock: GameClock
var _chronicle_seen := 0
var _last_move := Vector2.ZERO
var _charge_start := -1.0
## Painel aberto: "" (nenhum), "build", "teach" ou "trade".
var _mode := ""
var _selected_building := ""

@onready var _grid_view: GridView = $GridView
@onready var _world_view: WorldView = $WorldView
var _regions := RegionLibrary.new()
var _cam_pos := Vector2.ZERO
@onready var _field_view: FieldView = $FieldView
@onready var _village_view: VillageView = $VillageView
@onready var _places_view: SettlementView = $SettlementView
## Lugar onde o caído estava no último quadro (para avisar quando chega).
var _last_place := ""
@onready var _camera: Camera2D = $Camera2D
@onready var _hud: Hud = $Hud
var _menu: GameMenu


## As opções (idioma!) valem antes do HUD montar os textos.
func _enter_tree() -> void:
	GameSettings.load_and_apply()


func _ready() -> void:
	_config = DataLoader.load_json(CONFIG_PATH)
	_config["field"] = DataLoader.load_json(FIELD_PATH)
	_config["village"] = DataLoader.load_json(VILLAGE_PATH)
	_config["umbra"] = DataLoader.load_json(UMBRA_PATH)
	var places := DataLoader.load_json(SETTLEMENTS_PATH)
	places.erase("_comment")
	_config["settlements"] = places
	_grid_view.tile_size = int(_config.get("view", {}).get("tile_size", 32))
	_grid_view.mature_at = float(_config.get("ecology", {}).get("mature_at", 0.6))
	_field_view.tile_size = _grid_view.tile_size
	_field_view.field_config = _config.field
	_village_view.tile_size = _grid_view.tile_size
	_world_view.tile_size = _grid_view.tile_size
	_world_view.mature_at = _grid_view.mature_at
	var wc: Dictionary = _config.get("world", {})
	_regions.load_regions(wc.get("regions", []), int(wc.get("chunk_size", 32)))
	_world_view.regions = _regions
	_places_view.tile_size = _grid_view.tile_size
	_places_view.settlements = _config.settlements
	_clock = GameClock.new(_config.get("time", {}))
	_menu = GameMenu.new()
	add_child(_menu)
	_menu.set_days_per_year(int(_config.get("calendar", {}).get("days_per_year", 120)))
	_menu.chosen.connect(_on_menu)
	# Atrás do menu inicial roda um mundo de fundo (parado).
	_attach(Simulation.new_world(_config, int(_config.get("default_seed", 1)), _regions.make_chunk))
	_menu.show_page("title")


func _process(delta: float) -> void:
	# Com o menu aberto o mundo fica parado.
	if not _menu.is_open():
		_send_move()
		var ticks := _clock.advance_ticks(delta * (MENU_TIME_SCALE if _mode != "" else 1.0))
		for i in ticks:
			_sim.advance_tick()
	if _mode != "" and _sim.state.village == null:
		_mode = ""
	if _mode == "trade" and Settlements.trade_place(_sim) == "":
		_mode = ""
	_drain_events()
	_check_place()
	_follow_faller(delta)
	var view := _view_rect()
	_world_view.update_visible(view)
	_grid_view.view_rect = view
	_field_view.charging_stages = _charge_stages()
	_village_view.village = _sim.state.village
	_village_view.ghost_type = _selected_building if _mode == "build" else ""
	_village_view.ghost_cell = _grid_view.cell_at(get_global_mouse_position())
	_hud.refresh(_sim, _config, {
		"mode": _mode, "selected": _selected_building,
		"mouse_cell": _grid_view.cell_at(get_global_mouse_position()),
		"paused": _clock.is_paused(), "speed": _clock.speed(),
	}, delta)


## Manda o movimento só quando muda (o registro de comandos fica pequeno).
func _send_move() -> void:
	var dir := Vector2.ZERO
	if Input.is_physical_key_pressed(KEY_A) or Input.is_physical_key_pressed(KEY_LEFT): dir.x -= 1
	if Input.is_physical_key_pressed(KEY_D) or Input.is_physical_key_pressed(KEY_RIGHT): dir.x += 1
	if Input.is_physical_key_pressed(KEY_W) or Input.is_physical_key_pressed(KEY_UP): dir.y -= 1
	if Input.is_physical_key_pressed(KEY_S) or Input.is_physical_key_pressed(KEY_DOWN): dir.y += 1
	dir = dir.limit_length(1.0)
	if dir != _last_move:
		_last_move = dir
		_sim.apply_command({"type": "move", "dx": dir.x, "dy": dir.y})


func _follow_faller(delta: float) -> void:
	var me := _sim.state.field.faller()
	var target := _sim.state.field.landing * _grid_view.tile_size
	if me != null:
		target = me.pos * _grid_view.tile_size
	elif not _sim.state.field.of_kind(Actor.GRAVE).is_empty():
		target = _sim.state.field.of_kind(Actor.GRAVE).back().pos * _grid_view.tile_size
	# A posição suave fica guardada em float; a câmera anda de pixel em pixel (sem tremer o pixel art).
	_cam_pos = _cam_pos.lerp(target, clampf(delta * 8.0, 0.0, 1.0))
	_camera.position = _cam_pos.round()


func _aim() -> Vector2:
	var me := _sim.state.field.faller()
	if me == null:
		return Vector2.DOWN
	var to := get_global_mouse_position() - me.pos * _grid_view.tile_size
	return to.normalized() if to.length() > 1.0 else me.facing


func _charge_stages() -> int:
	if _charge_start < 0.0:
		return 0
	var w: Dictionary = _config.field.get("weapon", {})
	var held := Time.get_ticks_msec() / 1000.0 - _charge_start
	return mini(floori(held / float(w.get("empenho_stage_seconds", 0.35))), int(w.get("empenho_max_stages", 3)))


func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventKey and event.pressed and not event.echo and event.physical_keycode == KEY_ESCAPE:
		if _menu.is_open():
			_menu.back()
		elif _mode != "":
			_mode = ""
		else:
			_pause_menu()
		get_viewport().set_input_as_handled()
		return
	if _menu.is_open():
		return
	var field := _sim.state.field
	if event is InputEventMouseButton:
		if event.pressed and event.button_index in [MOUSE_BUTTON_WHEEL_UP, MOUSE_BUTTON_WHEEL_DOWN]:
			_zoom(1 if event.button_index == MOUSE_BUTTON_WHEEL_UP else -1)
		elif event.button_index == MOUSE_BUTTON_LEFT:
			if event.pressed:
				_charge_start = Time.get_ticks_msec() / 1000.0
			elif _charge_start >= 0.0:
				var aim := _aim()
				_report(_sim.apply_command({"type": "attack", "dx": aim.x, "dy": aim.y, "stages": _charge_stages()}))
				_charge_start = -1.0
		elif event.pressed and event.button_index == MOUSE_BUTTON_RIGHT:
			var cell := _grid_view.cell_at(get_global_mouse_position())
			if _mode == "build":
				_report(_sim.apply_command(VillageSystem.build_command(_selected_building, cell.x, cell.y)), "UI_BUILT", {"name": tr(_building_name(_selected_building))}, "good")
			else:
				_report(_sim.apply_command({"type": "faller_plant", "x": cell.x, "y": cell.y}), "UI_PLANTED", {"x": cell.x, "y": cell.y})
		return
	if not (event is InputEventKey) or event.echo:
		return
	var key: int = event.physical_keycode
	if key == KEY_E:
		if event.pressed:
			_report(_sim.apply_command({"type": "interact", "hold": true}))
		else:
			_sim.apply_command({"type": "interact", "hold": false})
		return
	if not event.pressed:
		return
	if key in _NUMBER_KEYS:
		var n := _NUMBER_KEYS.find(key)
		if not field.successors.is_empty():
			_report(_sim.apply_command({"type": "choose_successor", "index": n}))
		elif _mode != "":
			_pick(n)
		elif n < 4:
			_clock.set_speed_index(n)
		return
	match key:
		KEY_SPACE:
			var dir := _last_move if _last_move != Vector2.ZERO else _aim()
			_report(_sim.apply_command({"type": "dodge", "dx": dir.x, "dy": dir.y}))
		KEY_P:
			_clock.toggle_pause()
		KEY_F:
			_report(_sim.apply_command({"type": "found_village"}))
		KEY_B:
			_open("build")
		KEY_T:
			_open("teach")
		KEY_G:
			if Settlements.trade_place(_sim) != "":
				_open("trade")
			else:
				_report(Simulation.fail("VILLAGE_ERR_NO_TRADER"))
		KEY_F1:
			_hud.toggle_help()
		KEY_N:
			_sim.advance_day()
		KEY_TAB:
			_grid_view.cycle_view()
		KEY_F5:
			_save_slot(1)
		KEY_F9:
			_load_slot(1)
		KEY_F2:
			GameSettings.next_locale()
			_hud.toast(tr("UI_LANGUAGE"))


## Abre um painel (ou fecha, se já estava aberto).
func _open(mode: String) -> void:
	if _sim.state.village == null:
		_report(Simulation.fail("VILLAGE_ERR_NONE"))
		return
	_mode = "" if _mode == mode else mode
	if _mode == "build" and _selected_building == "":
		_selected_building = str(_config.village.get("build_order", [""])[0])


## Número apertado com um painel aberto.
func _pick(n: int) -> void:
	match _mode:
		"build":
			var order: Array = _config.village.get("build_order", [])
			if n < order.size():
				_selected_building = str(order[n])
		"teach":
			var skills: Array = _config.village.get("skill_order", [])
			if n < skills.size():
				var skill := str(skills[n])
				_report(_sim.apply_command({"type": "teach", "skill": skill}), "UI_TAUGHT", {"name": tr(str(_config.village.skills[skill].name_key))}, "good")
		"trade":
			_report(_sim.apply_command({"type": "trade", "deal": n}), "UI_TRADED", {}, "good")


func _building_name(type: String) -> String:
	return str(_config.village.get("buildings", {}).get(type, {}).get("name_key", type))


func _report(result: Dictionary, ok_key: String = "", args: Dictionary = {}, kind: String = "info") -> void:
	if result.ok:
		if ok_key != "":
			_hud.toast(tr(ok_key).format(args), kind)
	elif result.error != "CMD_ERR_COOLDOWN":
		_hud.toast(tr(result.error), "error")


## Aproxima (+1) ou afasta (-1) a câmera, em degraus inteiros para o pixel art não borrar.
func _zoom(step: int) -> void:
	var levels: Array = _config.get("view", {}).get("zoom_levels", [0.25, 0.5, 1.0, 2.0])
	var current := levels.find(_camera.zoom.x)
	if current < 0:
		current = levels.find(1.0)
	_camera.zoom = Vector2.ONE * float(levels[clampi(current + step, 0, levels.size() - 1)])


func _attach(sim: Simulation) -> void:
	_sim = sim
	_chronicle_seen = sim.state.chronicle.size()
	_last_move = Vector2(INF, INF)
	_charge_start = -1.0
	_mode = ""
	_grid_view.grid = _sim.state.grid
	_world_view.set_world(_sim.state.grid)
	_field_view.field = _sim.state.field
	_sim.day_advanced.connect(func(_d: int) -> void: _redraw_world())
	_sim.command_applied.connect(func(_c: Dictionary) -> void: _redraw_world())
	# Mundo infinito: a câmera não tem borda.
	var me := _sim.state.field.faller()
	_cam_pos = me.pos * _grid_view.tile_size if me != null else _sim.state.field.landing * _grid_view.tile_size
	_camera.position = _cam_pos.round()


func _redraw_world() -> void:
	_grid_view.queue_redraw()
	_world_view.refresh()


## Pedaço da tela visível agora, em pixels do mundo.
func _view_rect() -> Rect2:
	var size := get_viewport_rect().size / _camera.zoom
	return Rect2(_camera.get_screen_center_position() - size / 2.0, size)


## Avisos da simulação e da Crônica viram avisos na pilha da esquerda.
func _drain_events() -> void:
	var field := _sim.state.field
	for e in field.events:
		_hud.toast(tr(e.key).format(e.args), _kind_of(e.key))
	field.events.clear()
	var state := _sim.state
	while _chronicle_seen < state.chronicle.size():
		var entry: Dictionary = state.chronicle[_chronicle_seen]
		_chronicle_seen += 1
		var args: Dictionary = entry.args.duplicate()
		if args.has("sentence"):
			args["sentence"] = Fallers.sentence_text(_config.field, args.sentence, tr)
		if args.has("name_key"):
			args["name"] = tr(args.name_key)
		_hud.toast(tr(entry.key).format(args), _kind_of(entry.key))


func _kind_of(key: String) -> String:
	if key in ["UI_RAID", "CHRONICLE_RAID", "CHRONICLE_BUILDING_LOST", "CHRONICLE_FALLER_DIED", "CHRONICLE_VILLAGER_LEFT", "UI_NO_STAMINA"]:
		return "danger"
	if key in ["UI_UMBRA_SOON", "CHRONICLE_UMBRA"]:
		return "umbra"
	if key in ["UI_ACHADOS_GAINED", "CHRONICLE_NEST_PURIFIED", "CHRONICLE_RUIN_READ", "CHRONICLE_TAUGHT", "CHRONICLE_FIRST_TREE", "CHRONICLE_RIVER_CLEAN", "UI_SEEDS_GAINED", "UI_LOOT", "UI_GRAVE_RECOVERED"]:
		return "good"
	return "info"


## Avisa quando o caído entra num lugar (Riverfield).
func _check_place() -> void:
	var me := _sim.state.field.faller() if _sim.state.field != null else null
	var place := Settlements.place_at(_sim, me.pos) if me != null else ""
	if place != _last_place and place != "":
		_hud.toast(tr("UI_ARRIVED").format({"place": tr(str(_config.settlements[place].get("name_key", place)))}), "good")
	_last_place = place


## Abre a pausa (Esc sem painel aberto).
func _pause_menu() -> void:
	_last_move = Vector2.ZERO
	_sim.apply_command({"type": "move", "dx": 0.0, "dy": 0.0})
	_charge_start = -1.0
	_menu.show_page("pause")


func _on_menu(action: String, arg: int) -> void:
	match action:
		"resume":
			_menu.show_page("")
		"new":
			_attach(Simulation.new_world(_config, randi_range(1, 999999), _regions.make_chunk))
			_menu.show_page("")
		"continue", "load":
			if _load_slot(arg if arg > 0 else SaveStore.latest_slot()):
				_menu.show_page("")
		"save":
			_save_slot(arg)
			_menu.show_page("pause")
		"title":
			_menu.show_page("title")
		"quit":
			get_tree().quit()


func _save_slot(slot: int) -> bool:
	var ok := SaveStore.save(_sim.state, slot)
	if ok:
		_hud.toast(tr("UI_SAVED_SLOT").format({"n": slot}))
	else:
		_hud.toast(tr("SAVE_ERR_WRITE"), "error")
	return ok


func _load_slot(slot: int) -> bool:
	var loaded := SaveStore.load(slot)
	if not loaded.ok:
		_hud.toast(tr(loaded.error), "error")
		return false
	if not loaded.state.grid.bounded:
		loaded.state.grid.provider = _regions.make_chunk
	_attach(Simulation.new(_config, loaded.state))
	_hud.toast(tr("UI_LOADED_SLOT").format({"n": slot}))
	return true


func _exit_tree() -> void:
	_regions.free_all()
