extends Area2D

class_name Hero

# Paramètres 

# Vitesse en pixels par secondes
@export var speed: float = 200.0 
# Puissance du saut, plus c'est grand plus il monte
@export var jump_force: float = 500.0
# Puissance de chute: cf puissance du saut mais vers le "bas"
@export var fall_speed: float = 1200.0

# Variables de travail

#Vitesse haut et bas
var velocity_y: float = 0.0
# Niveau du sol
var ground_y: float
# True si le héros est au sol
var is_on_ground: bool = true

func _ready() -> void: 
# On retient la hauteur de départ
	ground_y = position.y

func _process(delta: float) -> void: 
# Direction : -1 pour Gauche, 0 pour Immobile et 1 pour Droite
	var direction: float = Input.get_axis("move_left", "move_right")
# Se déplacer horizontalement indépendament des fps
	position.x += direction * speed * delta
# Sauter quand touche juste pressée
	if Input.is_action_just_pressed("jump") and is_on_ground: 
# Négatif donc vers le bas car Y augmente vers le "bas"
		velocity_y = -jump_force
		is_on_ground = false
# Gravité 
	velocity_y += fall_speed * delta
# Vitesse verticale
	position.y += velocity_y * delta 
# Atterissage
	if position.y >= ground_y: 
		position.y = ground_y
		velocity_y = 0.0 
		is_on_ground = true 
