class_name SaveStore
extends RefCounted
## Grava e lê o save no disco do jogador (user://saves).
## O formato fica com o [SaveCodec]; aqui é só arquivo.

## Pasta dos saves.
const SAVE_DIR := "user://saves"


## Caminho do arquivo de um espaço de save.
static func slot_path(slot: int) -> String:
	return "%s/slot_%d.json" % [SAVE_DIR, slot]


## Grava o estado. Devolve true se deu certo.
static func save(state: WorldState, slot: int = 1) -> bool:
	DirAccess.make_dir_recursive_absolute(SAVE_DIR)
	var file := FileAccess.open(slot_path(slot), FileAccess.WRITE)
	if file == null:
		push_error("SaveStore: não consegui gravar (%s)" % error_string(FileAccess.get_open_error()))
		return false
	file.store_string(SaveCodec.encode(state))
	file.close()
	return true


## Lê o estado. Mesmo formato de resposta do [method SaveCodec.decode].
static func load(slot: int = 1) -> Dictionary:
	if not FileAccess.file_exists(slot_path(slot)):
		return {"ok": false, "error": "SAVE_ERR_NO_FILE"}
	return SaveCodec.decode(FileAccess.get_file_as_string(slot_path(slot)))


## Quantos espaços de save o menu mostra.
const SLOTS := 3


## Resumo de um espaço para o menu, sem montar o mundo:
## {"exists": bool, "day": int, "modified": int (unix)}.
static func slot_info(slot: int) -> Dictionary:
	var path := slot_path(slot)
	if not FileAccess.file_exists(path):
		return {"exists": false, "day": 0, "modified": 0}
	var info := {"exists": true, "day": 0, "modified": FileAccess.get_modified_time(path)}
	var data: Variant = JSON.parse_string(FileAccess.get_file_as_string(path))
	if data is Dictionary and data.get("state") is Dictionary:
		info.day = int(data.state.get("day", 0))
	return info


## O espaço gravado por último (0 se não há nenhum).
static func latest_slot() -> int:
	var best := 0
	var best_time := -1
	for slot in range(1, SLOTS + 1):
		var path := slot_path(slot)
		if FileAccess.file_exists(path) and FileAccess.get_modified_time(path) > best_time:
			best_time = FileAccess.get_modified_time(path)
			best = slot
	return best
