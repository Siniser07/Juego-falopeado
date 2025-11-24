extends Node2D

func cargar_nivel():
# warning-ignore:return_value_discarded
	get_tree().change_scene("res://scenes/main.tscn")


func _on_Button_pressed():
	cargar_nivel()
