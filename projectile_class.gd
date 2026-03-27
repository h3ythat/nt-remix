extends CharacterBody2D
class_name projectile_class

@export var proj_type: projectile_temp
@export var sprite: Sprite2D
@export var offset_coord: Vector2
@export var collider_shape: CollisionShape2D
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	sprite.texture = proj_type.sprite
	offset_coord = proj_type.offset_pos
	collider_shape = self.get_node("Area2D/CollisionShape2D")
	collider_shape.shape = proj_type.area_hitbox
	self.scale = proj_type.scale

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	move_and_slide()
