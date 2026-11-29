extends CharacterBody2D

@export var speed: float = 120.0

var player: CharacterBody2D

func _physics_process(_delta):
	if player == null:
		velocity = Vector2.ZERO
		return
	var direction = global_position.direction_to(
		player.global_position
	)
	velocity = direction * speed
	move_and_slide()
	
func _draw():
	draw_circle(Vector2.ZERO,14,Color.RED)
