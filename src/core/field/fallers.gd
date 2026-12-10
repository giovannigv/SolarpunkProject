class_name Fallers
extends RefCounted
## Os caídos: sorteio dos candidatos e o cálculo dos números de cada um.
##
## Cada caído é uma frase (§7.1): "Sou um [Jeito] [Ofício] que [Origem]."
## Na Etapa 2 há 2 origens (o guarda e a tempestade) e 4 ofícios.


## O primeiro caído do mundo: sempre o guarda das Velas (é o tutorial, §7.2).
static func first(field_config: Dictionary, rng: RandomNumberGenerator) -> Dictionary:
	var s: Dictionary = field_config.get("successors", {})
	var jeitos: Array = s.get("jeitos", ["stubborn"])
	return {
		"jeito": str(jeitos[rng.randi_range(0, jeitos.size() - 1)]),
		"oficio": "fighter",
		"origin": str(s.get("first_origin", "guard")),
	}


## Sorteia os candidatos a próximo caído, todos diferentes entre si.
static func candidates(field_config: Dictionary, rng: RandomNumberGenerator) -> Array[Dictionary]:
	var s: Dictionary = field_config.get("successors", {})
	var jeitos: Array = s.get("jeitos", ["stubborn"])
	var oficios: Array = s.get("oficios", {"fighter": {}}).keys()
	var origins: Array = s.get("origins", {"guard": {}}).keys()
	oficios.sort()
	origins.sort()
	var count := int(s.get("choices", 3))
	var out: Array[Dictionary] = []
	var tries := 0
	while out.size() < count and tries < 50:
		tries += 1
		var c := {
			"jeito": str(jeitos[rng.randi_range(0, jeitos.size() - 1)]),
			"oficio": str(oficios[rng.randi_range(0, oficios.size() - 1)]),
			"origin": str(origins[rng.randi_range(0, origins.size() - 1)]),
		}
		if not out.has(c):
			out.append(c)
	return out


## Calcula vida, Fôlego, velocidade e dano de um caído a partir da frase.
static func stats(field_config: Dictionary, sentence: Dictionary) -> Dictionary:
	var base: Dictionary = field_config.get("faller", {})
	var weapon: Dictionary = field_config.get("weapon", {})
	var s: Dictionary = field_config.get("successors", {})
	var out := {
		"max_hp": float(base.get("max_hp", 10)),
		"max_stamina": float(base.get("max_stamina", 10)),
		"speed": float(base.get("speed", 3.0)),
		"damage": float(weapon.get("damage", 3)),
		"purify_speed": 0.0,
		"achados_bonus": 0.0,
	}
	var bonuses: Array[Dictionary] = [
		s.get("oficios", {}).get(sentence.get("oficio", ""), {}),
		s.get("origins", {}).get(sentence.get("origin", ""), {}).get("bonus", {}),
	]
	for bonus in bonuses:
		for key: String in bonus:
			if out.has(key):
				out[key] += float(bonus[key])
	return out


## Monta o texto da frase no idioma atual. [param tr_func] é a função de tradução
## (a tela passa o seu [method Object.tr]; o núcleo não depende da tela).
static func sentence_text(field_config: Dictionary, sentence: Dictionary, tr_func: Callable) -> String:
	var origin: Dictionary = field_config.get("successors", {}).get("origins", {}).get(sentence.get("origin", ""), {})
	return str(tr_func.call("SENTENCE")).format({
		"jeito": tr_func.call("JEITO_" + str(sentence.get("jeito", "")).to_upper()),
		"oficio": tr_func.call("OFICIO_" + str(sentence.get("oficio", "")).to_upper()),
		"origem": tr_func.call(str(origin.get("phrase_key", ""))),
	})
