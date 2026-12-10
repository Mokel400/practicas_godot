extends Node2D

const ESCENA_ENEMIGO := preload("res://escenas/enemigo.tscn")
const DISTANCIA_MINIMA := 100
var derrotados := 0

@onready var marcador: Label = $Interfaz/Puntos
@onready var personaje: CharacterBody2D = $Personaje

func _ready() -> void:
	actualizar_marcador()
	
func _on_temporizador_timeout() -> void:
	_generar_enemigo_aleatorio()
	
func _generar_enemigo_aleatorio() -> bool:
	var posicion := Vector2(0, 0)
	var posicion_valida := false
	var intentos := 0
	while not posicion_valida and intentos < 10:
		posicion = _generar_posicion_aleatoria()
		posicion_valida = _validar_posicion(posicion)
		intentos += 1
		if posicion_valida:
			_generar_enemigo_en_posicion(posicion)
	return posicion_valida
	
func _generar_enemigo_en_posicion(posicion: Vector2) -> CharacterBody2D:
	var enemigo: CharacterBody2D = ESCENA_ENEMIGO.instantiate()
	enemigo.position = posicion
	enemigo.derrotado.connect(_on_enemigo_derrotado)
	add_child(enemigo)
	return enemigo

func _generar_posicion_aleatoria() -> Vector2:
	return Vector2(randf_range(20, 300), randf_range(20, 160))

func _validar_posicion(posicion: Vector2) -> bool:
	return posicion.distance_to(personaje.position) > DISTANCIA_MINIMA

func _on_enemigo_derrotado() -> void:	
	derrotados += 1
	actualizar_marcador()	

func actualizar_marcador() -> void:
	marcador.text = "Derrotados: " + str(derrotados)
