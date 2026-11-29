extends Node2D
@onready var player =   $Player
@onready var enemy = $Enemy

func _ready():
	enemy.player = player
	enemy.global_position = Vector2(600,300)
