class_name Hud
extends CanvasLayer
## A interface do jogo (estudo de tela de 08/12):
## você no canto de cima à esquerda, a vila no centro, o tempo à direita,
## avisos à esquerda, ações embaixo, a dica do E em cima da coisa e
## painéis com cartas para construir, ensinar e trocar.
## Só lê o estado; quem manda comandos é o main.gd.

const FONT_PATH := "res://assets/fonts/PixelifySans-Regular.ttf"
const BG := Color(0.169, 0.208, 0.333, 0.92)  # Umbra #2B3555
const CREAM := Color("f3e9d2")
const REGEN := Color("9cff6b")
const FUMARA := Color("d9572b")
const LILAC := Color("b9a6e0")
const CYAN := Color("6ff2e8")
const ARDIUM := Color("b5d334")
const BAD := Color("ff8a66")
const TOAST_SECONDS := 5.0
const BUILD_COLORS := {
	"solar_panel": Color("2b3555"), "workshop": Color("8a5a3a"), "cistern": Color("4a8fb0"),
	"greenhouse": Color("3f6b4a"), "filter": Color("3a8f8a"), "wall": Color("7d7468"),
}

var _font: FontFile
var _root: Control
# Você
var _portrait: ColorRect
var _name: Label
var _hp_bar: _Bar
var _hp_text: Label
var _st_bar: _Bar
var _st_text: Label
var _pack: Label
# Vila e tempo
var _village_panel: PanelContainer
var _village: Label
var _village_title: Label
var _player_panel: PanelContainer
var _date: Label
var _year_bar: _YearBar
var _umbra: Label
# Avisos, ações, dicas
var _toasts: VBoxContainer
var _toast_list: Array[Dictionary] = []
var _hotbar: HBoxContainer
var _prompt: PanelContainer
var _prompt_text: Label
var _prompt_cap: PanelContainer
var _build_tip: Label
# Painéis
var _drawer: PanelContainer
var _drawer_title: Label
var _drawer_list: VBoxContainer
var _drawer_hint: Label
var _successor: PanelContainer
var _successor_cards: HBoxContainer
var _help: PanelContainer
var _help_hint: Label


func _ready() -> void:
	_font = load(FONT_PATH)
	_font.antialiasing = TextServer.FONT_ANTIALIASING_NONE
	_font.hinting = TextServer.HINTING_NONE
	_font.subpixel_positioning = TextServer.SUBPIXEL_POSITIONING_DISABLED
	var theme := Theme.new()
	theme.default_font = _font
	theme.default_font_size = 10
	theme.set_color("font_color", "Label", CREAM)
	theme.set_color("font_outline_color", "Label", Color(0, 0, 0, 0.8))
	theme.set_constant("outline_size", "Label", 0)
	_root = Control.new()
	_root.theme = theme
	_root.set_anchors_preset(Control.PRESET_FULL_RECT)
	_root.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(_root)
	_build_player()
	_build_village()
	_build_clock()
	_build_toasts()
	_build_hotbar()
	_build_prompt()
	_build_drawer()
	_build_successor()
	_build_help()


# --- Montagem ----------------------------------------------------------------

func _panel(alpha: float = 0.92) -> PanelContainer:
	var p := PanelContainer.new()
	var sb := StyleBoxFlat.new()
	sb.bg_color = Color(BG, alpha)
	sb.set_corner_radius_all(4)
	sb.content_margin_left = 5
	sb.content_margin_right = 5
	sb.content_margin_top = 3
	sb.content_margin_bottom = 3
	p.add_theme_stylebox_override("panel", sb)
	p.mouse_filter = Control.MOUSE_FILTER_IGNORE
	return p


func _label(text: String = "", size: int = 10, color: Color = CREAM) -> Label:
	var l := Label.new()
	l.text = text
	l.add_theme_font_size_override("font_size", size)
	l.add_theme_color_override("font_color", color)
	return l


## Uma tecla desenhada, como num teclado.
func _keycap(text: String, dim: bool = false) -> PanelContainer:
	var p := PanelContainer.new()
	var sb := StyleBoxFlat.new()
	sb.bg_color = CREAM if not dim else Color(CREAM, 0.4)
	sb.set_corner_radius_all(2)
	sb.border_width_bottom = 2
	sb.border_color = Color("8f8574")
	sb.content_margin_left = 3
	sb.content_margin_right = 3
	sb.content_margin_top = 0
	sb.content_margin_bottom = 0
	p.add_theme_stylebox_override("panel", sb)
	var l := _label(text, 10, BG)
	l.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	l.custom_minimum_size.x = 8
	p.add_child(l)
	return p


func _build_player() -> void:
	var p := _panel()
	p.position = Vector2(4, 4)
	_root.add_child(p)
	_player_panel = p
	var row := HBoxContainer.new()
	row.add_theme_constant_override("separation", 5)
	p.add_child(row)
	var frame := ColorRect.new()
	frame.color = CREAM
	frame.custom_minimum_size = Vector2(28, 28)
	frame.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	row.add_child(frame)
	_portrait = ColorRect.new()
	_portrait.color = Color("3f6b4a")
	_portrait.position = Vector2(2, 2)
	_portrait.size = Vector2(24, 24)
	frame.add_child(_portrait)
	var face := ColorRect.new()
	face.color = Color("e8c39e")
	face.position = Vector2(7, 6)
	face.size = Vector2(10, 18)
	_portrait.add_child(face)
	var col := VBoxContainer.new()
	col.add_theme_constant_override("separation", 1)
	row.add_child(col)
	_name = _label("", 10)
	_name.custom_minimum_size.x = 140
	_name.clip_text = true
	_name.text_overrun_behavior = TextServer.OVERRUN_TRIM_ELLIPSIS
	col.add_child(_name)
	var hp := _bar_row(tr("HUD_HP"), FUMARA)
	_hp_bar = hp[0]
	_hp_text = hp[1]
	col.add_child(hp[2])
	var st := _bar_row(tr("HUD_STAMINA"), REGEN)
	_st_bar = st[0]
	_st_text = st[1]
	col.add_child(st[2])
	_pack = _label("", 10)
	col.add_child(_pack)


func _bar_row(title: String, color: Color) -> Array:
	var row := HBoxContainer.new()
	row.add_theme_constant_override("separation", 3)
	var name_label := _label(title, 10)
	name_label.custom_minimum_size.x = 30
	row.add_child(name_label)
	var bar := _Bar.new()
	bar.color = color
	bar.custom_minimum_size = Vector2(72, 6)
	bar.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	row.add_child(bar)
	var value := _label("", 10)
	value.custom_minimum_size.x = 30
	value.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT
	row.add_child(value)
	return [bar, value, row]


func _build_village() -> void:
	_village_panel = _panel()
	_root.add_child(_village_panel)
	var col := VBoxContainer.new()
	col.add_theme_constant_override("separation", 1)
	_village_panel.add_child(col)
	_village_title = _label("", 10, REGEN)
	col.add_child(_village_title)
	_village = _label("", 10)
	col.add_child(_village)


func _build_clock() -> void:
	var p := _panel()
	p.custom_minimum_size.x = 116
	p.anchor_left = 1.0
	p.anchor_right = 1.0
	p.position = Vector2(-120, 4)
	_root.add_child(p)
	var col := VBoxContainer.new()
	col.add_theme_constant_override("separation", 2)
	p.add_child(col)
	_date = _label("", 10)
	col.add_child(_date)
	_year_bar = _YearBar.new()
	_year_bar.custom_minimum_size = Vector2(106, 5)
	col.add_child(_year_bar)
	_umbra = _label("", 10, LILAC)
	_umbra.autowrap_mode = TextServer.AUTOWRAP_WORD
	_umbra.custom_minimum_size.x = 106
	col.add_child(_umbra)


func _build_toasts() -> void:
	_toasts = VBoxContainer.new()
	_toasts.position = Vector2(4, 150)
	_toasts.custom_minimum_size.x = 170
	_toasts.add_theme_constant_override("separation", 2)
	_toasts.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_root.add_child(_toasts)


func _build_hotbar() -> void:
	var p := _panel()
	p.anchor_left = 0.5
	p.anchor_right = 0.5
	p.anchor_top = 1.0
	p.anchor_bottom = 1.0
	p.grow_horizontal = Control.GROW_DIRECTION_BOTH
	p.grow_vertical = Control.GROW_DIRECTION_BEGIN
	p.offset_bottom = -4
	_root.add_child(p)
	_hotbar = HBoxContainer.new()
	_hotbar.add_theme_constant_override("separation", 4)
	p.add_child(_hotbar)
	_help_hint = _label(tr("HUD_F1"), 10, Color(CREAM, 0.7))
	_help_hint.anchor_left = 1.0
	_help_hint.anchor_right = 1.0
	_help_hint.anchor_top = 1.0
	_help_hint.anchor_bottom = 1.0
	_help_hint.grow_horizontal = Control.GROW_DIRECTION_BEGIN
	_help_hint.grow_vertical = Control.GROW_DIRECTION_BEGIN
	_help_hint.offset_right = -4
	_help_hint.offset_bottom = -2
	_root.add_child(_help_hint)


func _build_prompt() -> void:
	_prompt = _panel()
	var sb: StyleBoxFlat = _prompt.get_theme_stylebox("panel").duplicate()
	sb.border_color = LILAC
	sb.set_border_width_all(1)
	_prompt.add_theme_stylebox_override("panel", sb)
	_root.add_child(_prompt)
	var row := HBoxContainer.new()
	row.add_theme_constant_override("separation", 4)
	_prompt.add_child(row)
	_prompt_cap = _keycap("E")
	row.add_child(_prompt_cap)
	_prompt_text = _label("", 10)
	row.add_child(_prompt_text)
	_build_tip = _label("", 10, REGEN)
	_root.add_child(_build_tip)


func _build_drawer() -> void:
	_drawer = _panel(0.95)
	_drawer.anchor_left = 1.0
	_drawer.anchor_right = 1.0
	_drawer.anchor_bottom = 1.0
	_drawer.offset_left = -184
	_drawer.offset_top = 46
	_drawer.offset_right = -4
	_drawer.offset_bottom = -52
	_root.add_child(_drawer)
	var col := VBoxContainer.new()
	col.add_theme_constant_override("separation", 3)
	_drawer.add_child(col)
	_drawer_title = _label("", 13)
	col.add_child(_drawer_title)
	_drawer_list = VBoxContainer.new()
	_drawer_list.add_theme_constant_override("separation", 3)
	_drawer_list.size_flags_vertical = Control.SIZE_EXPAND_FILL
	col.add_child(_drawer_list)
	_drawer_hint = _label("", 10, Color(CREAM, 0.75))
	_drawer_hint.autowrap_mode = TextServer.AUTOWRAP_WORD
	col.add_child(_drawer_hint)


func _build_successor() -> void:
	_successor = _panel(0.96)
	_successor.set_anchors_preset(Control.PRESET_CENTER)
	_successor.grow_horizontal = Control.GROW_DIRECTION_BOTH
	_successor.grow_vertical = Control.GROW_DIRECTION_BOTH
	_root.add_child(_successor)
	var col := VBoxContainer.new()
	col.add_theme_constant_override("separation", 4)
	_successor.add_child(col)
	var title := _label("", 16)
	title.name = "Title"
	col.add_child(title)
	var sub := _label("", 10, Color(CREAM, 0.8))
	sub.name = "Sub"
	col.add_child(sub)
	_successor_cards = HBoxContainer.new()
	_successor_cards.add_theme_constant_override("separation", 6)
	col.add_child(_successor_cards)


func _build_help() -> void:
	_help = _panel(0.96)
	_help.set_anchors_preset(Control.PRESET_CENTER)
	_help.grow_horizontal = Control.GROW_DIRECTION_BOTH
	_help.grow_vertical = Control.GROW_DIRECTION_BOTH
	_help.visible = false
	_root.add_child(_help)
	var col := VBoxContainer.new()
	_help.add_child(col)
	var title := _label("", 16)
	title.name = "Title"
	col.add_child(title)
	var body := _label("", 10)
	body.name = "Body"
	col.add_child(body)


# --- Atualização -----------------------------------------------------------

## Mostra ou esconde a lista de teclas (F1).
func toggle_help() -> void:
	_help.visible = not _help.visible


## Acrescenta um aviso à pilha da esquerda.
func toast(text: String, kind: String = "info") -> void:
	_toast_list.push_front({"text": text, "kind": kind, "time": TOAST_SECONDS * (1.6 if kind == "danger" else 1.0)})
	if _toast_list.size() > 3:
		_toast_list.pop_back()
	_render_toasts()


func _render_toasts() -> void:
	for c in _toasts.get_children():
		c.queue_free()
	for t in _toast_list:
		var p := _panel(0.88)
		p.modulate.a = clampf(float(t.time), 0.0, 1.0)
		var row := HBoxContainer.new()
		row.add_theme_constant_override("separation", 4)
		p.add_child(row)
		var dot := ColorRect.new()
		dot.custom_minimum_size = Vector2(4, 4)
		dot.size_flags_vertical = Control.SIZE_SHRINK_CENTER
		dot.color = {"danger": FUMARA, "good": REGEN, "umbra": LILAC, "error": BAD}.get(t.kind, CREAM)
		row.add_child(dot)
		var l := _label(str(t.text), 10)
		l.autowrap_mode = TextServer.AUTOWRAP_WORD
		l.custom_minimum_size.x = 156
		row.add_child(l)
		_toasts.add_child(p)


## Atualiza tudo a partir do estado. [param ui] traz o que só a tela sabe
## (modos abertos, velocidade, mouse).
func refresh(sim: Simulation, config: Dictionary, ui: Dictionary, delta: float) -> void:
	_tick_toasts(delta)
	var state := sim.state
	var field := state.field
	var me := field.faller()
	var days_per_year := int(config.get("calendar", {}).get("days_per_year", 120))
	# Você
	_player_panel.visible = me != null
	if me != null:
		_name.text = Fallers.sentence_text(config.field, field.faller_sentence, tr).trim_suffix(".")
		_hp_bar.value = me.hp / maxf(me.max_hp, 0.01)
		_hp_text.text = "%d/%d" % [ceili(me.hp), roundi(me.max_hp)]
		_st_bar.value = me.stamina / maxf(me.max_stamina, 0.01)
		_st_text.text = "%d/%d" % [floori(me.stamina), roundi(me.max_stamina)]
		_portrait.color = Color.WHITE if me.timer("hurt_flash") > 0.0 else Color("3f6b4a")
		_pack.text = "%s  ·  %s  ·  %s" % [
			tr("HUD_ACHADOS").format({"n": field.achados}),
			tr("HUD_SEEDS").format({"n": int(field.backpack.get("seeds", 0))}),
			tr("HUD_MATERIAL").format({"n": int(field.backpack.get("tainted_material", 0))}),
		]
	# Vila
	var v := state.village
	_village_panel.visible = v != null
	if v != null:
		_village_title.text = "%s  ·  %s" % [tr("HUD_VILLAGE"), tr("HUD_PEOPLE").format({"n": field.of_kind(Actor.VILLAGER).size()})]
		_village.text = "%s  ·  %s  ·  %s  ·  %s" % [
			tr("HUD_MATERIAL").format({"n": int(v.stock.get("tainted_material", 0))}),
			tr("HUD_PARTS").format({"n": int(v.stock.get("parts", 0))}),
			tr("HUD_ENERGY").format({"n": floori(v.energy), "max": roundi(float(config.village.get("energy_cap", 10)))}),
			tr("HUD_FOOD").format({"n": int(v.stock.get("food", 0))}),
		]
		# Fica no meio do espaço livre entre o seu painel e o do tempo.
		_village_panel.reset_size()
		var left := _player_panel.position.x + _player_panel.size.x + 4
		var right := 640.0 - 124.0
		_village_panel.position = Vector2(roundf(left + maxf((right - left - _village_panel.size.x) / 2.0, 0.0)), 4)
	# Tempo e Umbra
	var speed_text := "||" if ui.get("paused", false) else "%dx" % roundi(float(ui.get("speed", 1.0)))
	_date.text = "%s   %s" % [tr("HUD_DATE").format({"year": GameClock.year_of(state.day, days_per_year), "day": GameClock.day_of_year(state.day, days_per_year)}), speed_text]
	_year_bar.progress = float(GameClock.day_of_year(state.day, days_per_year)) / days_per_year
	_year_bar.umbra = -1.0
	_umbra.text = ""
	var umbra_key := "umbra_%d" % GameClock.year_of(state.day, days_per_year)
	if config.has("umbra") and state.flags.has(umbra_key):
		var start := int(state.flags[umbra_key].start)
		_year_bar.umbra = float(start % days_per_year) / days_per_year
		if state.flags.get("umbra_dark", false):
			_umbra.text = tr("HUD_UMBRA_NOW")
		elif start > state.day:
			_umbra.text = tr("HUD_UMBRA_IN").format({"n": start - state.day})
		else:
			_umbra.text = tr("HUD_UMBRA_GONE")
	# Ações
	_render_hotbar(sim, v)
	# Dica do E
	var hint := FieldSystem.interact_hint(sim) if me != null and field.successors.is_empty() else {}
	_prompt.visible = not hint.is_empty() and str(ui.get("mode", "")) == ""
	if _prompt.visible:
		_prompt_text.text = tr(hint.key)
		_set_keycap(_prompt_cap, str(hint.get("cap", "E")))
		_prompt.reset_size()
		var screen := _to_screen(Vector2(hint.pos) * int(config.view.tile_size))
		_prompt.position = (screen + Vector2(10, -30)).round()
	_render_drawer(sim, config, ui)
	_render_successor(sim, config)
	(_help.get_child(0).get_node("Title") as Label).text = tr("HUD_HELP_TITLE")
	(_help.get_child(0).get_node("Body") as Label).text = tr("HUD_HELP_BODY")
	_help_hint.text = tr("HUD_F1")


func _to_screen(world: Vector2) -> Vector2:
	return get_viewport().get_canvas_transform() * world


func _tick_toasts(delta: float) -> void:
	var changed := false
	for t in _toast_list:
		var before := float(t.time)
		t.time = before - delta
		if float(t.time) <= 1.0 or before <= 1.0:
			changed = true
	var kept: Array[Dictionary] = []
	for t in _toast_list:
		if float(t.time) > 0.0:
			kept.append(t)
	if kept.size() != _toast_list.size():
		changed = true
	_toast_list = kept
	if changed:
		_render_toasts()


func _render_hotbar(sim: Simulation, v: VillageState) -> void:
	var slots: Array = [
		[tr("HUD_KEY_CLICK"), tr("HUD_ACT_STRIKE"), true],
		[tr("HUD_KEY_RIGHT"), tr("HUD_ACT_PLANT"), true],
		[tr("HUD_KEY_SPACE"), tr("HUD_ACT_DODGE"), true],
		["|", "", true],
	]
	if v == null:
		slots.append(["F", tr("HUD_ACT_FOUND"), true])
	else:
		slots.append(["B", tr("HUD_ACT_BUILD"), true])
		slots.append(["T", tr("HUD_ACT_TEACH"), true])
		slots.append(["G", tr("HUD_ACT_TRADE"), Settlements.trade_place(sim) != ""])
	slots.append(["Tab", tr("HUD_ACT_MAP"), true])
	var signature := str(slots)
	if _hotbar.get_meta("sig", "") == signature:
		return
	_hotbar.set_meta("sig", signature)
	for c in _hotbar.get_children():
		c.queue_free()
	for s in slots:
		if s[0] == "|":
			var sep := ColorRect.new()
			sep.color = Color(CREAM, 0.2)
			sep.custom_minimum_size = Vector2(1, 20)
			_hotbar.add_child(sep)
			continue
		var col := VBoxContainer.new()
		col.add_theme_constant_override("separation", 1)
		col.custom_minimum_size.x = 40
		col.modulate.a = 1.0 if s[2] else 0.4
		var cap := _keycap(s[0])
		cap.size_flags_horizontal = Control.SIZE_SHRINK_CENTER
		col.add_child(cap)
		var l := _label(s[1], 10)
		l.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		col.add_child(l)
		_hotbar.add_child(col)


func _render_drawer(sim: Simulation, config: Dictionary, ui: Dictionary) -> void:
	var mode := str(ui.get("mode", ""))
	_drawer.visible = mode != ""
	_build_tip.visible = false
	if mode == "":
		_drawer.set_meta("sig", "")
		return
	var v := sim.state.village
	var vc: Dictionary = config.village
	var rows: Array[Dictionary] = []
	match mode:
		"build":
			_drawer_title.text = tr("HUD_BUILD_TITLE")
			_drawer_hint.text = tr("HUD_DRAWER_HINT_BUILD")
			for type: String in vc.get("build_order", []):
				var spec: Dictionary = vc.buildings[type]
				rows.append({"name": tr(str(spec.name_key)), "desc": tr("DESC_" + type.to_upper()), "cost": _cost(spec.get("cost", {}), v.stock), "color": BUILD_COLORS.get(type, CREAM), "selected": type == str(ui.get("selected", ""))})
			var cell: Vector2i = ui.get("mouse_cell", Vector2i.ZERO)
			var check := VillageSystem.can_build(sim, str(ui.get("selected", "")), cell.x, cell.y)
			_build_tip.visible = true
			_build_tip.text = tr("HUD_CAN_BUILD") if check.ok else tr(check.error)
			_build_tip.add_theme_color_override("font_color", REGEN if check.ok else BAD)
			_build_tip.position = (_to_screen((Vector2(cell) + Vector2(1.1, -0.2)) * int(config.view.tile_size))).round()
		"teach":
			_drawer_title.text = tr("HUD_TEACH_TITLE")
			_drawer_hint.text = tr("HUD_DRAWER_HINT_PICK")
			for skill: String in vc.get("skill_order", []):
				var spec: Dictionary = vc.skills[skill]
				var known := v.knows(skill)
				var ok := sim.state.field.achados >= int(spec.cost)
				rows.append({"name": tr(str(spec.name_key)), "desc": tr(str(spec.desc_key)), "cost": [[tr("HUD_KNOWN") if known else tr("HUD_COST_ACHADOS").format({"n": int(spec.cost)}), ok and not known]], "color": CYAN, "selected": false, "dim": known})
		"trade":
			_drawer_title.text = tr("HUD_TRADE_TITLE")
			_drawer_hint.text = tr("HUD_DRAWER_HINT_PICK")
			for deal: Dictionary in vc.get("trade", {}).get("deals", []):
				rows.append({"name": _items(deal["get"]), "desc": "", "cost": _cost(deal["give"], v.stock), "color": Color("4a8fb0"), "selected": false})
	var signature := mode + str(rows)
	if _drawer.get_meta("sig", "") == signature:
		return
	_drawer.set_meta("sig", signature)
	for c in _drawer_list.get_children():
		c.queue_free()
	for i in rows.size():
		_drawer_list.add_child(_card(i + 1, rows[i]))


func _card(number: int, row: Dictionary) -> PanelContainer:
	var p := PanelContainer.new()
	var sb := StyleBoxFlat.new()
	sb.bg_color = Color(CREAM, 0.07)
	sb.set_corner_radius_all(3)
	sb.set_border_width_all(1)
	sb.border_color = REGEN if row.get("selected", false) else Color(CREAM, 0.12)
	sb.content_margin_left = 3
	sb.content_margin_right = 3
	sb.content_margin_top = 2
	sb.content_margin_bottom = 2
	p.add_theme_stylebox_override("panel", sb)
	p.modulate.a = 0.5 if row.get("dim", false) else 1.0
	var h := HBoxContainer.new()
	h.add_theme_constant_override("separation", 4)
	p.add_child(h)
	var cap := _keycap(str(number))
	cap.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	h.add_child(cap)
	var sw := ColorRect.new()
	sw.color = row.color
	sw.custom_minimum_size = Vector2(14, 14)
	sw.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	h.add_child(sw)
	var col := VBoxContainer.new()
	col.add_theme_constant_override("separation", 0)
	h.add_child(col)
	var top := HBoxContainer.new()
	top.add_theme_constant_override("separation", 5)
	top.add_child(_label(row.name, 10))
	for c: Array in row.cost:
		top.add_child(_label(str(c[0]), 10, REGEN if c[1] else BAD))
	col.add_child(top)
	if str(row.desc) != "":
		var d := _label(row.desc, 10, Color(CREAM, 0.7))
		d.clip_text = true
		d.text_overrun_behavior = TextServer.OVERRUN_TRIM_ELLIPSIS
		d.custom_minimum_size.x = 136
		col.add_child(d)
	return p


## Custo como lista de [texto, dá para pagar].
func _cost(cost: Dictionary, stock: Dictionary) -> Array:
	var out: Array = []
	for key: String in cost:
		out.append(["%d %s" % [int(cost[key]), tr("ITEM_" + key.to_upper())], int(stock.get(key, 0)) >= int(cost[key])])
	return out


func _items(items: Dictionary) -> String:
	var parts: Array[String] = []
	for key: String in items:
		parts.append("%d %s" % [int(items[key]), tr("ITEM_" + key.to_upper())])
	return ", ".join(parts)


func _render_successor(sim: Simulation, config: Dictionary) -> void:
	var f := sim.state.field
	_successor.visible = not f.successors.is_empty()
	if not _successor.visible:
		_successor.set_meta("sig", "")
		return
	var signature := str(f.successors) + TranslationServer.get_locale()
	if _successor.get_meta("sig", "") == signature:
		return
	_successor.set_meta("sig", signature)
	var col := _successor.get_child(0)
	(col.get_node("Title") as Label).text = tr("HUD_SUCCESSOR_TITLE")
	(col.get_node("Sub") as Label).text = tr("HUD_SUCCESSOR_SUB")
	for c in _successor_cards.get_children():
		c.queue_free()
	for i in f.successors.size():
		var s: Dictionary = f.successors[i]
		var st := Fallers.stats(config.field, s)
		var origin: Dictionary = config.field.get("successors", {}).get("origins", {}).get(s.get("origin", ""), {})
		var p := _panel(1.0)
		var sb: StyleBoxFlat = p.get_theme_stylebox("panel").duplicate()
		sb.bg_color = Color(CREAM, 0.08)
		sb.set_border_width_all(1)
		sb.border_color = LILAC
		p.add_theme_stylebox_override("panel", sb)
		var c2 := VBoxContainer.new()
		c2.add_theme_constant_override("separation", 3)
		p.add_child(c2)
		var cap := _keycap(str(i + 1))
		cap.size_flags_horizontal = Control.SIZE_SHRINK_BEGIN
		c2.add_child(cap)
		var name_label := _label(Fallers.sentence_text(config.field, s, tr), 10)
		name_label.autowrap_mode = TextServer.AUTOWRAP_WORD
		name_label.custom_minimum_size.x = 150
		c2.add_child(name_label)
		c2.add_child(_label(tr("HUD_STATS").format({"hp": roundi(st.max_hp), "st": roundi(st.max_stamina), "dmg": roundi(st.damage)}), 10, REGEN))
		var goal := _label(tr("HUD_GOAL").format({"goal": tr(str(origin.get("goal_key", "")))}), 10, LILAC)
		goal.autowrap_mode = TextServer.AUTOWRAP_WORD
		goal.custom_minimum_size.x = 150
		c2.add_child(goal)
		_successor_cards.add_child(p)


## Barra simples (Vida, Fôlego).
class _Bar extends Control:
	var value := 1.0:
		set(v):
			value = v
			queue_redraw()
	var color := Color.WHITE

	func _draw() -> void:
		draw_rect(Rect2(Vector2.ZERO, size), Color(0, 0, 0, 0.5))
		draw_rect(Rect2(Vector2.ZERO, Vector2(size.x * clampf(value, 0.0, 1.0), size.y)), color)


## Barra do ano, com a marca de quando a Umbra deve passar.
class _YearBar extends Control:
	var progress := 0.0:
		set(v):
			progress = v
			queue_redraw()
	var umbra := -1.0:
		set(v):
			umbra = v
			queue_redraw()

	func _draw() -> void:
		draw_rect(Rect2(Vector2.ZERO, size), Color(0, 0, 0, 0.45))
		draw_rect(Rect2(Vector2.ZERO, Vector2(size.x * clampf(progress, 0.0, 1.0), size.y)), Color("f3e9d2"))
		if umbra >= 0.0:
			draw_rect(Rect2(Vector2(size.x * umbra - 2, -1), Vector2(4, size.y + 2)), Color("b9a6e0"))


## Troca a letra de uma tecla desenhada por [method _keycap].
func _set_keycap(cap: PanelContainer, text: String) -> void:
	for c in cap.find_children("*", "Label", true, false):
		(c as Label).text = text
		return
