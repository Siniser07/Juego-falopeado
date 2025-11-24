extends KinematicBody2D

var speed = 200
var vida = 2
var velocity = Vector2(0,0)
const JUMP_VELOCITY = -400
var gravity = 980
func move():
	if Input.is_action_pressed("ui_left"):
		$"%Animaciones".flip_h = true
	else:
		$"%Animaciones".flip_h = false
	if is_on_floor() and Input.is_action_pressed("ui_accept"):
		velocity.y = JUMP_VELOCITY
func _physics_process(delta):
	var direction = Input.get_axis("ui_left","ui_right")
	if direction != 0:
		$"%Animaciones".play("correr")
	else:
		$"%Animaciones".play("idle")
	
	velocity.y += gravity * delta
	velocity.x = direction * speed
	velocity = move_and_slide(velocity)
	
	if velocity:
		return move()




