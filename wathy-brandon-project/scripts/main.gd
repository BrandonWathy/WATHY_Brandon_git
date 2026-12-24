extends Node

func _ready()->void:
# Appelle le path de hero et connecte le fait qu'il meurt avec la fonction qui relance la scène
	$hero.died.connect(_on_hero_died)
	
# Fonction qui ordonne de relancer la scène quand le signale de mort du héros est émis
func _on_hero_died()->void:
	get_tree().reload_current_scene()
	
