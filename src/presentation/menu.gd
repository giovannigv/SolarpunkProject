class_name GameMenu
extends CanvasLayer
## Menu inicial e pausa (B1), montados em código como o HUD.
## Só mostra telas e avisa o main.gd pelo sinal [signal chosen];
## quem carrega, salva e cria mundo é o main.gd.
##
## Telas: "title" (inicial), "pause", "save", "load", "options" e "" (fechado).

## Uma escolha do jogador: "new", "continue", "resume", "load" (arg = espaço),
## "save" (arg = espaço), "title", "quit".
signal chosen(action: String, arg: int)

const FONT_PATH := "res://assets/fonts/PixelifySans-Regular.ttf"
const BG := Color(0.169, 0.208, 0.333, 0.95)
const CREAM := Color("f3e9d2")
const REGEN := Color("9cff6b")
const DIM := Color(0.05, 0.07, 0.1, 0.55)

var page := ""
## Tela de onde veio (para o Voltar de salvar/carregar/opções).
var _back_to := ""
var _days_per_year := 120

var _font: FontFile
var _root: Control
var _shade: ColorRect
var _box: PanelContainer
var _title: Label
var _subtitle: Label
var _list: VBoxContainer
var _hint: Label


func _ready() -> void:
	layer = 20
	process_mode = Node.PROCESS_MODE_ALWAYS
	_font = load(FONT_PATH)
	_font.antialiasing = TextServer.FONT_ANTIALIASING_NONE
	_font.hinting = TextServer.HINTING_NONE
	_font.subpixel_positioning = TextServer.SUBPIXEL_POSITIONING_DISABLED
	var theme := Theme.new()
	theme.default_font = _font
	theme.default_font_size = 10
	theme.set_color("font_color", "Label", CREAM)
	_style_buttons(theme)
	_root = Control.new()
	_root.theme = theme
	_root.set_anchors_preset(Control.PRESET_FULL_RECT)
	add_child(_root)
	_shade = ColorRect.new()
	_shade.color = DIM
	_shade.set_anchors_preset(Control.PRESET_FULL_RECT)
	_root.add_child(_shade)
	var center := CenterContainer.new()
	center.set_anchors_preset(Control.PRESET_FULL_RECT)
	_root.add_child(center)
	_box = PanelContainer.new()
	var sb := StyleBoxFlat.new()
	sb.bg_color = BG
	sb.set_corner_radius_all(4)
	sb.set_content_margin_all(10)
	sb.border_width_bottom = 2
	sb.border_color = Color(0, 0, 0, 0.5)
	_box.add_theme_stylebox_override("panel", sb)
	center.add_child(_box)
	var col := VBoxContainer.new()
	col.add_theme_constant_override("separation", 4)
	col.custom_minimum_size = Vector2(170, 0)
	_box.add_child(col)
	_title = Label.new()
	_title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_title.add_theme_font_size_override("font_size", 20)
	_title.add_theme_color_override("font_color", REGEN)
	col.add_child(_title)
	_subtitle = Label.new()
	_subtitle.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_subtitle.add_theme_color_override("font_color", Color(CREAM, 0.7))
	col.add_child(_subtitle)
	_list = VBoxContainer.new()
	_list.add_theme_constant_override("separation", 3)
	col.add_child(_list)
	_hint = Label.new()
	_hint.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_hint.add_theme_font_size_override("font_size", 8)
	_hint.add_theme_color_override("font_color", Color(CREAM, 0.55))
	col.add_child(_hint)
	show_page("")


func _style_buttons(theme: Theme) -> void:
	var states := {
		"normal": Color(1, 1, 1, 0.06), "hover": Color(REGEN, 0.25),
		"focus": Color(REGEN, 0.25), "pressed": Color(REGEN, 0.45),
		"disabled": Color(0, 0, 0, 0.15),
	}
	for state: String in states:
		var b := StyleBoxFlat.new()
		b.bg_color = states[state]
		b.set_corner_radius_all(2)
		b.content_margin_left = 8
		b.content_margin_right = 8
		b.content_margin_top = 3
		b.content_margin_bottom = 3
		if state == "focus":
			b.border_width_left = 2
			b.border_color = REGEN
		theme.set_stylebox(state, "Button", b)
	theme.set_color("font_color", "Button", CREAM)
	theme.set_color("font_hover_color", "Button", Color.WHITE)
	theme.set_color("font_focus_color", "Button", Color.WHITE)
	theme.set_color("font_disabled_color", "Button", Color(CREAM, 0.35))


func is_open() -> bool:
	return page != ""


func set_days_per_year(days: int) -> void:
	_days_per_year = maxi(days, 1)


## Mostra uma tela ("" fecha).
func show_page(p: String) -> void:
	if p in ["save", "load", "options"] and page in ["title", "pause"]:
		_back_to = page
	page = p
	visible = p != ""
	for c in _list.get_children():
		c.queue_free()
	if p == "":
		return
	var dark := p == "title" or (_back_to == "title" and p in ["save", "load", "options"])
	_shade.color = Color(0.03, 0.05, 0.08, 0.8) if dark else DIM
	_title.text = tr("UI_TITLE_SHORT")
	_subtitle.text = ""
	_hint.text = tr("MENU_HINT")
	match p:
		"title":
			_subtitle.text = tr("MENU_SUBTITLE")
			var latest := SaveStore.latest_slot()
			_button("MENU_CONTINUE", "continue", latest, latest == 0)
			_button("MENU_NEW", "new")
			_button("MENU_LOAD", "page:load", 0, latest == 0)
			_button("MENU_OPTIONS", "page:options")
			_button("MENU_QUIT", "quit")
		"pause":
			_subtitle.text = tr("MENU_PAUSED")
			_button("MENU_RESUME", "resume")
			_button("MENU_SAVE", "page:save")
			_button("MENU_LOAD", "page:load", 0, SaveStore.latest_slot() == 0)
			_button("MENU_OPTIONS", "page:options")
			_button("MENU_TO_TITLE", "title")
			_button("MENU_QUIT", "quit")
		"save", "load":
			_subtitle.text = tr("MENU_SAVE" if p == "save" else "MENU_LOAD")
			for slot in range(1, SaveStore.SLOTS + 1):
				var info := SaveStore.slot_info(slot)
				var b := _button("", p, slot, p == "load" and not info.exists)
				b.text = _slot_text(slot, info)
			_button("MENU_BACK", "back")
		"options":
			_subtitle.text = tr("MENU_OPTIONS")
			var vol := _button("", "volume")
			vol.text = tr("MENU_VOLUME").format({"n": roundi(GameSettings.volume * 100)})
			var full := _button("", "fullscreen")
			full.text = tr("MENU_FULLSCREEN").format({"v": tr("MENU_ON" if GameSettings.fullscreen else "MENU_OFF")})
			var lang := _button("", "language")
			lang.text = tr("UI_LANGUAGE")
			_button("MENU_BACK", "back")
	_focus_first.call_deferred()


func _slot_text(slot: int, info: Dictionary) -> String:
	if not info.exists:
		return tr("MENU_SLOT_EMPTY").format({"n": slot})
	var when := Time.get_datetime_string_from_unix_time(int(info.modified) + _tz_bias(), true).substr(0, 16)
	return tr("MENU_SLOT").format({
		"n": slot, "year": GameClock.year_of(info.day, _days_per_year),
		"day": GameClock.day_of_year(info.day, _days_per_year), "when": when,
	})


func _tz_bias() -> int:
	return int(Time.get_time_zone_from_system().get("bias", 0)) * 60


func _button(key: String, action: String, arg: int = 0, disabled: bool = false) -> Button:
	var b := Button.new()
	b.text = tr(key) if key != "" else ""
	b.alignment = HORIZONTAL_ALIGNMENT_LEFT
	b.disabled = disabled
	b.focus_mode = Control.FOCUS_ALL
	b.pressed.connect(_on_pressed.bind(action, arg, b))
	_list.add_child(b)
	return b


func _focus_first() -> void:
	for c in _list.get_children():
		if c is Button and not c.disabled and not c.is_queued_for_deletion():
			c.grab_focus()
			return


func _on_pressed(action: String, arg: int, b: Button) -> void:
	if action.begins_with("page:"):
		show_page(action.substr(5))
		return
	match action:
		"back":
			back()
		"volume":
			# Degraus de 20%: 100 → 0 → 20 ...
			GameSettings.volume = 0.0 if GameSettings.volume >= 0.99 else snappedf(GameSettings.volume + 0.2, 0.2)
			GameSettings.apply()
			GameSettings.save()
			b.text = tr("MENU_VOLUME").format({"n": roundi(GameSettings.volume * 100)})
		"fullscreen":
			GameSettings.fullscreen = not GameSettings.fullscreen
			GameSettings.apply()
			GameSettings.save()
			b.text = tr("MENU_FULLSCREEN").format({"v": tr("MENU_ON" if GameSettings.fullscreen else "MENU_OFF")})
		"language":
			GameSettings.next_locale()
			show_page("options")
		_:
			chosen.emit(action, arg)


## Esc dentro do menu: volta uma tela, ou fecha a pausa.
func back() -> void:
	match page:
		"save", "load", "options":
			show_page(_back_to if _back_to != "" else "title")
		"pause":
			chosen.emit("resume", 0)
		_:
			pass
