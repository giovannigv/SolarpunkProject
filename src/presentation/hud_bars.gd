class_name HudBars
extends Control
## Barras de Vida e Fôlego no canto da tela.

var hp := 1.0
var max_hp := 1.0
var stamina := 1.0
var max_stamina := 1.0


func set_values(p_hp: float, p_max_hp: float, p_stamina: float, p_max_stamina: float) -> void:
	hp = p_hp
	max_hp = p_max_hp
	stamina = p_stamina
	max_stamina = p_max_stamina
	queue_redraw()


func _draw() -> void:
	_bar(0, hp, max_hp, Color("d9572b"))
	_bar(12, stamina, max_stamina, Color("9cff6b"))


func _bar(y: float, value: float, max_value: float, color: Color) -> void:
	var w := 120.0
	draw_rect(Rect2(0, y, w, 8), Color(0, 0, 0, 0.6))
	draw_rect(Rect2(0, y, w * clampf(value / maxf(max_value, 0.01), 0, 1), 8), color)
	draw_rect(Rect2(0, y, w, 8), Color(1, 1, 1, 0.5), false, 1.0)
