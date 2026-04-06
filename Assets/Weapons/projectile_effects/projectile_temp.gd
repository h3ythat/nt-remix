extends Resource
class_name projectile_temp

enum bullet_class {RANCH, KETCHUP}

@export var bullet_type: bullet_class
@export var bullet_speed: float = 5
@export var homing: bool = false
@export var sprite: Texture2D
@export var offset_pos: Vector2 
@export var area_hitbox: Shape2D
@export var scale: Vector2 = Vector2.ONE
