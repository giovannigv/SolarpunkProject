class_name SaveCodec
extends RefCounted
## Transforma o mundo em texto (JSON) e de volta, com versão (ADR-003).
##
## Mudou o formato do save? Suba [constant CURRENT_VERSION], escreva um passo
## em [method _migrate_step] e um teste que abre o save antigo.
## Esta classe não lê nem escreve arquivos (isso é da tela, em SaveStore),
## para poder ser testada sem disco.

## Versão atual do formato do save.
const CURRENT_VERSION := 5
## Marca que identifica um save deste jogo.
const GAME_ID := "solarpunk"


## Converte o estado num texto JSON pronto para gravar.
static func encode(state: WorldState) -> String:
	return JSON.stringify({"game": GAME_ID, "version": CURRENT_VERSION, "state": state.to_dict()}, "\t", true, true)


## Lê um save. Devolve {"ok": true, "state": WorldState}
## ou {"ok": false, "error": "SAVE_ERR_..."} (chave de tradução).
static func decode(text: String) -> Dictionary:
	var json := JSON.new()
	if json.parse(text) != OK or not json.data is Dictionary:
		return {"ok": false, "error": "SAVE_ERR_CORRUPT"}
	var data: Dictionary = json.data
	if data.get("game") != GAME_ID:
		return {"ok": false, "error": "SAVE_ERR_WRONG_GAME"}
	var version := int(data.get("version", 0))
	if version > CURRENT_VERSION:
		return {"ok": false, "error": "SAVE_ERR_NEWER_VERSION"}
	if version < 1:
		return {"ok": false, "error": "SAVE_ERR_CORRUPT"}
	while version < CURRENT_VERSION:
		data = _migrate_step(version, data)
		version += 1
	var state_data: Variant = data.get("state")
	if not state_data is Dictionary:
		return {"ok": false, "error": "SAVE_ERR_CORRUPT"}
	var state := WorldState.from_dict(state_data)
	if state == null:
		return {"ok": false, "error": "SAVE_ERR_CORRUPT"}
	return {"ok": true, "state": state}


## Leva um save da versão [param from_version] para a seguinte.
## Histórico:
## - v1 (Etapa 0): só as camadas da grade.
## - v2 (Etapa 1): terreno (terra/água) e o caminho do rio.
## - v3 (Etapa 2): passo (tick) e o campo (caído, inimigos, ninho, ruína, túmulos).
## - v4 (Etapa 3): a vila (vazia = ainda não fundada).
## - v5 (mundo em pedaços): a grade vira [EcoWorld]. Saves antigos viram um mapa limitado de um pedaço só.
static func _migrate_step(from_version: int, data: Dictionary) -> Dictionary:
	match from_version:
		1:
			# Saves da Etapa 0 não tinham terreno: tudo vira terra, sem rio.
			var grid: Variant = data.get("state", {}).get("grid")
			if grid is Dictionary:
				var cells := int(grid.get("width", 0)) * int(grid.get("height", 0))
				var soil := PackedByteArray()
				soil.resize(maxi(cells, 0))
				soil.fill(EcoGrid.Terrain.SOIL)
				grid["terrain"] = Marshalls.raw_to_base64(soil)
				grid["river"] = []
		2:
			# Saves da Etapa 1 não tinham campo: ele é criado ao abrir (FieldGen).
			var st: Variant = data.get("state")
			if st is Dictionary:
				st["tick"] = 0
				st["field"] = null
		3:
			var st3: Variant = data.get("state")
			if st3 is Dictionary:
				st3["village"] = {}
		4:
			var st4: Variant = data.get("state")
			if st4 is Dictionary and st4.get("grid") is Dictionary:
				var old: Dictionary = st4["grid"]
				st4["grid"] = {
					"bounded": true,
					"bounds": [0, 0, int(old.get("width", 0)), int(old.get("height", 0))],
					"chunks": [{"x": 0, "y": 0, "last_day": int(st4.get("day", 0)), "grid": old}],
				}
		_:
			push_error("SaveCodec: falta a migração da versão %d" % from_version)
	data["version"] = from_version + 1
	return data
