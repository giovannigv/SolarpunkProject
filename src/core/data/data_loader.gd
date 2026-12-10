class_name DataLoader
extends RefCounted
## Lê arquivos de dados (JSON) de assets/data.
##
## Só a tela e o boot usam esta classe. A simulação recebe o dicionário
## pronto, para os testes poderem passar dados próprios sem ler disco.


## Lê um JSON e devolve o dicionário. Em caso de erro, avisa e devolve {}.
static func load_json(path: String) -> Dictionary:
	if not FileAccess.file_exists(path):
		push_error("DataLoader: arquivo não encontrado: %s" % path)
		return {}
	var parsed: Variant = JSON.parse_string(FileAccess.get_file_as_string(path))
	if not parsed is Dictionary:
		push_error("DataLoader: JSON inválido em %s" % path)
		return {}
	return parsed
