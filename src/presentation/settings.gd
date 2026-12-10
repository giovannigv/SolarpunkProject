class_name GameSettings
extends RefCounted
## Opções do jogador (volume, tela cheia, idioma), gravadas em user://settings.cfg.
## Não mexe no project.godot: só muda a janela e o som enquanto o jogo roda.

const PATH := "user://settings.cfg"
const LOCALES: Array[String] = ["pt_BR", "en"]

static var volume := 0.8
static var fullscreen := false
static var locale := ""


static func load_and_apply() -> void:
	var cfg := ConfigFile.new()
	if cfg.load(PATH) == OK:
		volume = clampf(float(cfg.get_value("audio", "volume", volume)), 0.0, 1.0)
		fullscreen = bool(cfg.get_value("video", "fullscreen", fullscreen))
		locale = str(cfg.get_value("game", "locale", locale))
	apply()


static func save() -> void:
	var cfg := ConfigFile.new()
	cfg.set_value("audio", "volume", volume)
	cfg.set_value("video", "fullscreen", fullscreen)
	cfg.set_value("game", "locale", locale)
	cfg.save(PATH)


static func apply() -> void:
	var bus := AudioServer.get_bus_index("Master")
	AudioServer.set_bus_volume_db(bus, linear_to_db(maxf(volume, 0.0001)))
	AudioServer.set_bus_mute(bus, volume <= 0.0)
	if DisplayServer.get_name() != "headless":
		var want := DisplayServer.WINDOW_MODE_FULLSCREEN if fullscreen else DisplayServer.WINDOW_MODE_WINDOWED
		if DisplayServer.window_get_mode() != want:
			DisplayServer.window_set_mode(want)
	if locale != "":
		TranslationServer.set_locale(locale)
	else:
		var sys := TranslationServer.get_locale()
		if not sys.begins_with("pt") and not sys.begins_with("en"):
			TranslationServer.set_locale("en")


## Troca para o próximo idioma da lista.
static func next_locale() -> void:
	var now := 0 if TranslationServer.get_locale().begins_with("pt") else 1
	locale = LOCALES[(now + 1) % LOCALES.size()]
	apply()
	save()
