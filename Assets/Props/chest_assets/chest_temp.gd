extends CharacterBody2D
class_name temp_chest
@export var chestType: ChestType
@export var sprite: Sprite2D

func _ready() -> void:
	sprite = self.get_node("texture")
	
	sprite.texture = chestType.closed_sprite
	

func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		sprite.texture = chestType.open_sprite
