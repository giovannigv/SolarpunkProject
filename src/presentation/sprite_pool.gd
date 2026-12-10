class_name SpritePool
extends Node2D
## Um grupo de Sprite2D reaproveitados, ordenados pela altura na tela (y dos pés).
## Todos os grupos ficam dentro do nó "Profundidade" (y_sort ligado), então
## árvores, construções e personagens se cobrem do jeito certo: quem está mais
## embaixo na tela fica na frente.
##
## Uso, a cada vez que a cena muda: begin(), put(...) para cada coisa, finish().

var _used := 0


func _init() -> void:
	y_sort_enabled = true


func begin() -> void:
	_used = 0


## Põe [param tex] com os pés em [param feet] (coordenadas do mundo). Devolve o sprite.
func put(tex: Texture2D, feet: Vector2, modulate_color := Color.WHITE, flip := false, scale_k := 1.0) -> Sprite2D:
	var s: Sprite2D
	if _used < get_child_count():
		s = get_child(_used)
	else:
		s = Sprite2D.new()
		s.centered = false
		add_child(s)
	_used += 1
	var size := tex.get_size()
	s.visible = true
	s.texture = tex
	s.position = feet.round()
	s.offset = Vector2(-floorf(size.x / 2.0), -size.y)
	s.flip_h = flip
	s.modulate = modulate_color
	s.scale = Vector2(scale_k, scale_k)
	return s


## Esconde os sprites que sobraram desta rodada.
func finish() -> void:
	for i in range(_used, get_child_count()):
		(get_child(i) as Sprite2D).visible = false
