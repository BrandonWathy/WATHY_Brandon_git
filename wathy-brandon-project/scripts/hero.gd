extends Area2D

@export var speed_hero : float = 200.0

func _process(delta: float) -> void:
	position.x += speed_hero * delta
