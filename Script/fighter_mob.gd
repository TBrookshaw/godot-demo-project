extends CharacterBody2D


@onready var player = get_node("/root/Game/Player")

var HP = 50
var SPEED = 50
var ATTACK = 10

func _physics_process(delta: float) -> void:
	var direction = global_position.direction_to(player.global_position)
	velocity = direction * SPEED
	move_and_slide()
