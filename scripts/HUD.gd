extends CanvasLayer
# warning-ignore:unused_signal
signal start_game
var score

#Muestra el puntuaje en pantalla
func show_score():
	$score.text = "score: " + str(score) 
	
func show_game_over():
	$game_over.text = "PERDISTE CAPO"
	


func _ready():
	pass

func _on_reset2_pressed():
# warning-ignore:return_value_discarded
	get_tree().change_scene("res://scenes/main.tscn")


func _on_reset3_pressed():
# warning-ignore:return_value_discarded
	get_tree().change_scene("res://menu inicio.tscn")
