extends HBoxContainer

const TEXTURA := preload("res://assets/corazon.png")

func _ready() -> void:
	custom_maximum_size.y = TEXTURA.get_size().y
	
func actualizar(vidas_nuevas: int) -> void:
	vidas_nuevas = max(vidas_nuevas, 0)
	var vidas_actuales := get_child_count()
	if vidas_nuevas < vidas_actuales:
		for corazon in range(vidas_nuevas, vidas_actuales):
			quitar()
	else:
		for corazon in range(vidas_actuales, vidas_nuevas):
			aniadir()
	
func aniadir():
	var corazon := TextureRect.new()
	corazon.texture = TEXTURA
	add_child(corazon)
	
func quitar():
	var vidas_actuales = get_child_count()
	if vidas_actuales > 0:
		var corazon := get_child(-1)
		remove_child(corazon)
		corazon.queue_free()
