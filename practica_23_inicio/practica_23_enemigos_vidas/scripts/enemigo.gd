extends CharacterBody2D

signal derrotado


var velocidad := 50
var vidas := 3
var distancia_minima = 50

func _physics_process(_delta: float) -> void:
	var objetivo := get_global_mouse_position()
	if global_position.distance_to(objetivo) < distancia_minima:
		velocity = -global_position.direction_to(objetivo) * velocidad
	else:
		velocity = Vector2.ZERO
	move_and_slide()

func _on_input_event(_visor: Node, evento: InputEvent, _indice: int) -> void:
	if evento is InputEventMouseButton and evento.pressed:
		recibir_golpe()
		
func recibir_golpe() -> void:
	vidas -= 1
	if vidas <= 0:
		derrotado.emit()
		queue_free()
	elif vidas == 2:
		modulate = Color(1, 0.4, 0.4)
	else: 
		modulate = Color(1, 0, 0.1)


func _on_enemigo_timeout() -> void:
	queue_free()
