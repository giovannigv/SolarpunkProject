class_name Actor
extends RefCounted
## Qualquer coisa que existe no campo além da grade: o caído, inimigos,
## ninhos, ruínas e túmulos. Dado puro (ADR-001); a tela só desenha.
##
## Posições em células (1 célula = 1.0), com fração.

## Tipos de ator.
const FALLER := "faller"
const ENEMY := "enemy"
const NEST := "nest"
const RUIN := "ruin"
const GRAVE := "grave"
const VILLAGER := "villager"
const TRADER := "trader"

var id: int = 0
var kind: String = ""
## Tipo dentro do kind (ex.: "rust_rat" para inimigos).
var type_id: String = ""
var pos := Vector2.ZERO
## Para onde está virado (sempre normalizado).
var facing := Vector2.DOWN
var hp: float = 1.0
var max_hp: float = 1.0
var stamina: float = 0.0
var max_stamina: float = 0.0
var speed: float = 0.0
var damage: float = 0.0
## Dificuldade de 0 a 10 (D16): reduz o dano recebido; o Empenho a baixa.
var grau: int = 0
## Temporizadores em segundos (contam para baixo).
var timers := {}
## Dados livres do tipo (conteúdo do túmulo, ninho de origem, estado da IA...).
var data := {}


## Lê um temporizador (0 se não existir).
func timer(name: String) -> float:
	return float(timers.get(name, 0.0))


## Conta todos os temporizadores para baixo, sem passar de 0.
func tick_timers(dt: float) -> void:
	for key: String in timers.keys():
		timers[key] = maxf(float(timers[key]) - dt, 0.0)


## Converte para dicionário salvável.
func to_dict() -> Dictionary:
	return {
		"id": id, "kind": kind, "type_id": type_id,
		"pos": [pos.x, pos.y], "facing": [facing.x, facing.y],
		"hp": hp, "max_hp": max_hp, "stamina": stamina, "max_stamina": max_stamina,
		"speed": speed, "damage": damage, "grau": grau,
		"timers": timers.duplicate(), "data": data.duplicate(true),
	}


## Reconstrói a partir de [method to_dict].
static func from_dict(d: Dictionary) -> Actor:
	var a := Actor.new()
	a.id = int(d.get("id", 0))
	a.kind = str(d.get("kind", ""))
	a.type_id = str(d.get("type_id", ""))
	var p: Array = d.get("pos", [0, 0])
	a.pos = Vector2(float(p[0]), float(p[1]))
	var f: Array = d.get("facing", [0, 1])
	a.facing = Vector2(float(f[0]), float(f[1]))
	a.hp = float(d.get("hp", 1.0))
	a.max_hp = float(d.get("max_hp", 1.0))
	a.stamina = float(d.get("stamina", 0.0))
	a.max_stamina = float(d.get("max_stamina", 0.0))
	a.speed = float(d.get("speed", 0.0))
	a.damage = float(d.get("damage", 0.0))
	a.grau = int(d.get("grau", 0))
	a.timers = d.get("timers", {}).duplicate()
	a.data = d.get("data", {}).duplicate(true)
	return a
