class_name FieldState
extends RefCounted
## Estado do campo (Etapa 2): atores, o caído atual, a mochila, os Achados,
## o diário e a escolha do próximo caído. Faz parte do save.

var next_id: int = 1
var actors: Array[Actor] = []
## Id do caído vivo (0 = nenhum, por exemplo esperando a escolha do próximo).
var faller_id: int = 0
## A frase do caído atual: {"jeito", "oficio", "origin"}.
var faller_sentence := {}
## Mochila do caído atual: item -> quantidade.
var backpack := {}
## Achados não gastos do caído atual (XP por descoberta).
var achados: int = 0
## Diário compartilhado entre caídos: rumores {"key", "args"}.
var diary: Array[Dictionary] = []
## Candidatos à espera de escolha (vazio = ninguém esperando).
var successors: Array[Dictionary] = []
## Onde os caídos chegam (célula).
var landing := Vector2.ZERO
## Quantos caídos já morreram.
var deaths: int = 0
## Entrada de movimento do caído (vetor de até 1).
var move_input := Vector2.ZERO
## Se o jogador está segurando "interagir" perto de um ninho.
var purifying := false
## Última colheita de sementes por célula (índice -> dia).
var harvested := {}
## Últimos acontecimentos para a tela mostrar (chaves de tradução). A tela esvazia.
var events: Array[Dictionary] = []


## Cria um ator com id novo e o põe no campo.
func spawn(kind: String, type_id: String, pos: Vector2) -> Actor:
	var a := Actor.new()
	a.id = next_id
	next_id += 1
	a.kind = kind
	a.type_id = type_id
	a.pos = pos
	actors.append(a)
	return a


## Procura um ator pelo id (null se não existir).
func get_actor(actor_id: int) -> Actor:
	for a in actors:
		if a.id == actor_id:
			return a
	return null


## O caído vivo, ou null.
func faller() -> Actor:
	return get_actor(faller_id) if faller_id != 0 else null


## Todos os atores de um tipo.
func of_kind(kind: String) -> Array[Actor]:
	var out: Array[Actor] = []
	for a in actors:
		if a.kind == kind:
			out.append(a)
	return out


## Tira um ator do campo.
func remove(actor: Actor) -> void:
	actors.erase(actor)


## Avisa a tela de algo (não vai para o save).
func notify(key: String, args: Dictionary = {}) -> void:
	events.append({"key": key, "args": args})


## Converte para dicionário salvável.
func to_dict() -> Dictionary:
	return {
		"next_id": next_id,
		"actors": actors.map(func(a: Actor) -> Dictionary: return a.to_dict()),
		"faller_id": faller_id,
		"faller_sentence": faller_sentence.duplicate(),
		"backpack": backpack.duplicate(),
		"achados": achados,
		"diary": diary.duplicate(true),
		"successors": successors.duplicate(true),
		"landing": [landing.x, landing.y],
		"deaths": deaths,
		"harvested": harvested.duplicate(),
		"move_input": [move_input.x, move_input.y],
		"purifying": purifying,
	}


## Reconstrói a partir de [method to_dict].
static func from_dict(d: Dictionary) -> FieldState:
	var f := FieldState.new()
	f.next_id = int(d.get("next_id", 1))
	for a: Variant in d.get("actors", []):
		if a is Dictionary:
			f.actors.append(Actor.from_dict(a))
	f.faller_id = int(d.get("faller_id", 0))
	f.faller_sentence = d.get("faller_sentence", {}).duplicate()
	for key: Variant in d.get("backpack", {}):
		f.backpack[str(key)] = int(d["backpack"][key])
	f.achados = int(d.get("achados", 0))
	for e: Variant in d.get("diary", []):
		if e is Dictionary:
			f.diary.append(e)
	for c: Variant in d.get("successors", []):
		if c is Dictionary:
			f.successors.append(c)
	var l: Array = d.get("landing", [0, 0])
	f.landing = Vector2(float(l[0]), float(l[1]))
	f.deaths = int(d.get("deaths", 0))
	for key: Variant in d.get("harvested", {}):
		f.harvested[str(key)] = int(d["harvested"][key])
	var m: Array = d.get("move_input", [0, 0])
	f.move_input = Vector2(float(m[0]), float(m[1]))
	f.purifying = bool(d.get("purifying", false))
	return f
