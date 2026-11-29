extends CharacterBody2D

@export var speed: float = 300.0

func _ready():
	queue_redraw()
	
func _draw():
	draw_circle(Vector2.ZERO,16,Color.DODGER_BLUE)

func _physics_process(_delta):
	var direction = Input.get_vector(
		"ui_left",
		"ui_right",
		"ui_up",
		"ui_down"
	)
	velocity = direction * speed
	move_and_slide()
