extends CharacterBody2D


const maxspeed = 100
const accel = 150
const friction = 75
const rotation_speed = 0.05

var input = Vector2(0, 0)
var timer = 0

func movement(delta):
	input.x = int(Input.is_action_pressed("ui_right"))
	input.x = input.x - int(Input.is_action_pressed("ui_left"))
	
	input.y = int(Input.is_action_pressed("ui_down"))
	input.y = input.y - int(Input.is_action_pressed("ui_up"))
	
	input = input.normalized()
	if (input.length() == 0):
		if (velocity.length() > 0.1):
			velocity = velocity - (velocity.normalized() * friction * delta)
		else:
			velocity = Vector2.ZERO
	else:
		velocity = velocity + (input * accel * delta)
		velocity = velocity.limit_length(maxspeed)

func player_rotate(delta):
	var angle = -transform.y.angle_to(input)
	rotate(sign(angle) * rotation_speed * delta * velocity.length())

func _physics_process(delta):
	movement(delta)
	player_rotate(delta)
	move_and_slide()
