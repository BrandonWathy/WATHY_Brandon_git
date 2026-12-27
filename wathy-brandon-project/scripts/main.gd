extends Node

# Liste des ennemies présents dans l'inspecteur 
@export var enemies: Array[Enemy]=[]

# Multiplie la vitesse des ennemis 
@export var difficulty: float = 1.0

func _ready()->void:
# Appelle le path de hero et connecte le fait qu'il meurt avec la fonction qui relance la scène
	$hero.died.connect(_on_hero_died)
# Chaque ennemi du tableau voit sa vitesse multipliée par difficulty grâce à la boucle
	for enemy in enemies:
		enemy.speed *= difficulty
	
# Fonction qui ordonne de relancer la scène quand le signal de mort du héros est émis
func _on_hero_died()->void:
# Permet de recharger la scène après que la dernière "opération" soit finie et qu'il n'y ai plus aucune collision
	get_tree().call_deferred("reload_current_scene")
	
