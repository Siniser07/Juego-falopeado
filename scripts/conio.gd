extends KinematicBody2D

var velocity = Vector2(0,0)
var speed = 200

const JUMP_VELOCITY = -200
var gravity = 910
var score = 0

signal counter()
signal game_over()

func _physics_process(delta):
	var direction = Input.get_axis("ui_left","ui_right")
	velocity.x = speed * direction


	if Input.is_action_pressed("ui_accept"):
		velocity.y = JUMP_VELOCITY
		
	velocity.y += gravity * delta

	
	velocity = move_and_slide(velocity)
	
# warning-ignore:unused_argument
func _on_objeto_body_entered(body: KinematicCollision2D):
	emit_signal("game_over")
	

func _on_detector_area_exited(_area):
	score += 1
	emit_signal("counter")
