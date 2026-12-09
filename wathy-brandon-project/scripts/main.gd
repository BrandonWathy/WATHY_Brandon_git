extends Node

var speed : float = 200.0

func _process(delta: float) -> void:
	$Hero.position.x += speed * delta
