extends Node

var speed_hero : float = 200.0
var speed_snake_orange : float = 100.0

func _process(delta: float) -> void:
	$Hero.position.x += speed_hero * delta
	$SnakeOrange.position.y += speed_snake_orange * delta
