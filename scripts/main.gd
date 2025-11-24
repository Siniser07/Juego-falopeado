extends Node2D

#Valores
var score
onready var hud = get_node("HUD")
var nivel = load("res://scenes/main.tscn") # la misma escena
var instanced_level : Node

#Obtiene una variable con el node del jugador
onready var jugador = get_node("Jugador")

func _ready():#Randomiza el nivel
	randomize()
	
#Cargar nivel
func cargar_nivel():
# warning-ignore:return_value_discarded
	get_tree().change_scene("res://menu inicio.tscn")
	
#Obtiene una senal que luego desencadena:
func _on_Jugador_counter():

	#Usa la variable score del HUD y lo igual a la variable score del jugador
	hud.score = jugador.score



	#Luego se muestra el valor que reciba el hud
	hud.show_score()
	if hud.score == 10:
		$Tuberias/objeto.velocidad = 20
func _on_Jugador_game_over():
	$Jugador.queue_free()
	$Tuberias.queue_free()
	$HUD/score.queue_free()
	
	$HUD.show_game_over()
	$HUD/reset2.visible = true
	$HUD/reset3.visible = true
