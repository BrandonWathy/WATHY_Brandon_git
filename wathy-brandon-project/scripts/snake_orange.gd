extends Area2D

@export var speed_snake_orange : float = 100.0

func _process(delta: float) -> void:
	position.y += speed_snake_orange * delta
	if position.y >= 648.0: 
		speed_snake_orange *= -1.0
	elif position.y <= 500.0:
		speed_snake_orange *= -1.0
