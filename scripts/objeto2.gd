extends Area2D
var lista_posiciones = range(367, 623)
export var velocidad = 10
var direction = Vector2(-1,0)
func _process(delta):
	position += direction * velocidad
	
	
func _ready():
	randomize()
	
func _on_detector_area_entered(area):
	position.x = 1020
	var random_position = lista_posiciones[randi() % lista_posiciones.size()]
	position.y = random_position
	
	return position.y 
	
