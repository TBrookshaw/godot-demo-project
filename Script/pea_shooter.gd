extends Area2D


var travelled_distance = 0

var speed = 1000
var target = Vector2.ZERO
var angle = Vector2.ZERO

@onready var player = get_node("/root/Game/Player")

func _ready():
	angle = global_position.direction_to(target)
	rotation = angle.angle() + deg_to_rad(135)

func _on_body_entered(body):
	queue_free()
	if body.has_method("take_damage"):
		body.take_damage()
		
func bullet_timeout(delta):
	const SPEED = 1000
	const RANGE = 1200
	position += angle * speed * delta
	
	travelled_distance += SPEED * delta
	
	if travelled_distance > RANGE:
		queue_free()
	
func _physics_process(delta: float) -> void:
	bullet_timeout(delta)
	
	
