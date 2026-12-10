extends Node2D
@onready var corazones: HBoxContainer = $Interfaz/Corazones
@onready var personaje: CharacterBody2D = $Personaje

func _ready() -> void:
	corazones.actualizar(personaje.vidas)
	
func _on_personaje_vidas_cambiadas(vidas_actuales: int) -> void:
	corazones.actualizar(vidas_actuales)
