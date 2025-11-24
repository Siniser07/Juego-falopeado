extends Area2D

var lista_posiciones = range(367, 623)
export var velocidad = 19
var direction = Vector2(-1,0)
var score_player= 0


# warning-ignore:unused_argument
func _process(delta):
	#movimiento del jugador
	position += direction * velocidad
	
	
func _ready():
	#Randomiza cada vez que se abre el juego
	randomize()


func _on_VisibilityNotifier2D_screen_exited():
	
	#cercania de los tubos aleatoria
	var lista_de = range(965,1100) 
	var random_x = lista_de[randi() % lista_de.size()]
	position.x = random_x
	
	#altura de los tubos aleatoria
	var random_position = lista_posiciones[randi() % lista_posiciones.size()]
	position.y = random_position
	return position.y 


