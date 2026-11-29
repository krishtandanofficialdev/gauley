extends CharacterBody2D

@export var speed: float = 120.0
@export var stop_distance: float = 30.0
@export var damage: int = 10
@export var attack_cooldown: float = 1.0



var player: CharacterBody2D
var attack_timer: float = 0.0


func _physics_process(delta):
	if player == null:
		print("Error: player misng")
		return
	attack_timer -= delta
	var distance = global_position.distance_to(
		player.global_position
	)
	print("distance", distance)
	if distance > stop_distance:
		var direction = global_position.direction_to(
			player.global_position
		)
		velocity  =  direction * speed
	else:
		velocity = Vector2.ZERO
		
		if attack_timer <= 0:
			print("enemy attaked")
			
			player.take_damage(damage)
			attack_timer = attack_cooldown
	
	move_and_slide()
	
func _draw():
	draw_circle(Vector2.ZERO,14,Color.RED)
