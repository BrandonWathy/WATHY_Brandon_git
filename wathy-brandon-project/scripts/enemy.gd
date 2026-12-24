extends Area2D
# Enum avec comme choix le mouvement vertical ou horizontal
enum MovementType {VERTICAL , HORIZONTAL}

@export var speed: float = 200.0 
@export var damage : int = 20
# Type de mouvement avec une correspondance entre un des deux choix de l'enum
@export var movement_type : MovementType = MovementType.HORIZONTAL
@export var travel_distance: float = 300.0 

# Variables de travail 

# Position de départ de l'ennemi retenue au démarrage du jeu 
var start_position : Vector2 

# Direction initiale positive
var direction: float = 1.0 

func _ready() -> void: 
# Position de départ
	start_position = position 
	
func _process(delta: float) -> void: 
# Match avec l'enum et définit le type de mouvement en fonction de celui de l'enum 
	match movement_type:
		MovementType.HORIZONTAL:
			position.x += direction * speed * delta
# Variable qui dit qu'on parcours une distance soit la nouvelle position moins la position de base qui nous donne alors la distance parcourue 
			var traveled: float = position.x - start_position.x
# Condition: s'il parcours la distance totale il revient en arrière puisque la distance en x devient négatif et une fois arrivé à 0 il repart avec un x positif
			if traveled >= travel_distance:
				direction = -1
			elif traveled <= 0.0: 
				direction = 1
		MovementType.VERTICAL:
			position.y += direction *speed * delta
