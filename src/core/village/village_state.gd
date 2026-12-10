class_name VillageState
extends RefCounted
## A vila do jogador (Etapa 3): fica de um caído para o outro (pilar 1).
## Dado puro, vai para o save.

## Célula do coração da vila (a fogueira onde se deposita a mochila).
var center := Vector2i.ZERO
var radius: int = 6
## Estoque comum da vila: item -> quantidade.
var stock := {}
## Energia guardada (painéis solares enchem, construções gastam).
var energy: float = 0.0
## Construções: {"id", "type", "x", "y", "hp", "powered"}.
var buildings: Array[Dictionary] = []
var next_id: int = 1
## Habilidades ensinadas (ids de village.skills). Ficam para sempre.
var skills: Array[String] = []
## Até que dia a caravana de Riverfield fica (-1 = não está).
var trader_until: int = -1


## Diz se a vila já aprendeu uma habilidade.
func knows(skill: String) -> bool:
	return skills.has(skill)


## A construção numa célula, ou {} se não houver.
func building_at(x: int, y: int) -> Dictionary:
	for b in buildings:
		if int(b.x) == x and int(b.y) == y:
			return b
	return {}


## Quantas construções de um tipo existem.
func count(type: String) -> int:
	var n := 0
	for b in buildings:
		if b.type == type:
			n += 1
	return n


## Diz se uma célula está dentro da vila.
func contains(x: int, y: int) -> bool:
	return Vector2(x, y).distance_to(Vector2(center)) <= radius


func to_dict() -> Dictionary:
	return {
		"center": [center.x, center.y], "radius": radius,
		"stock": stock.duplicate(), "energy": energy,
		"buildings": buildings.duplicate(true), "next_id": next_id,
		"skills": skills.duplicate(), "trader_until": trader_until,
	}


static func from_dict(d: Dictionary) -> VillageState:
	var v := VillageState.new()
	var c: Array = d.get("center", [0, 0])
	v.center = Vector2i(int(c[0]), int(c[1]))
	v.radius = int(d.get("radius", 6))
	for key: Variant in d.get("stock", {}):
		v.stock[str(key)] = int(d["stock"][key])
	v.energy = float(d.get("energy", 0.0))
	for b: Variant in d.get("buildings", []):
		if b is Dictionary:
			v.buildings.append({
				"id": int(b.get("id", 0)), "type": str(b.get("type", "")),
				"x": int(b.get("x", 0)), "y": int(b.get("y", 0)),
				"hp": float(b.get("hp", 0.0)), "powered": bool(b.get("powered", false)),
			})
	v.next_id = int(d.get("next_id", 1))
	for k: Variant in d.get("skills", []):
		v.skills.append(str(k))
	v.trader_until = int(d.get("trader_until", -1))
	return v
