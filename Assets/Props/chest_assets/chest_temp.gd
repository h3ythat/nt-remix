extends CharacterBody2D
class_name temp_chest
@export var chestType: ChestType
@export var sprite: Sprite2D
@export var is_open: bool = false
@export var weapon_inside: weapon_resource

func _ready() -> void:
	sprite = self.get_node("texture")
	
	sprite.texture = chestType.closed_sprite
	
func open_chest():
	sprite.texture = chestType.open_sprite
	var item_pick_up: weapon_pickup = load("res://Assets/Weapons/pick_up/weapon_pick_up.tscn").instantiate()
	
	item_pick_up.weapon_res = weapon_inside
	item_pick_up.itemify()
	get_tree().current_scene.add_child(item_pick_up)
	item_pick_up.global_position = self.global_position
	
func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.is_in_group("player") && not is_open:
		open_chest()
		is_open = true
		
