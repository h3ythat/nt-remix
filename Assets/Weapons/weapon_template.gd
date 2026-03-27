extends Resource
class_name weapon_resource

@export_category("Weapon")
@export var weapon_id: int
@export var weapon_name: String
@export var weapon_dictionary: Dictionary = {
	1: "Ranch Rifile",
	2: ""
}
@export var sprite_anchor_point: Vector2
@export var sprite: Texture2D
@export_category("Weapon Firing")
@export var firing_speed: float = 5
@export var firing_position: Vector2
@export var proj_shot: projectile_temp.bullet_class
func get_weapon_name():
	weapon_name = weapon_dictionary.get(weapon_id)
	return weapon_dictionary.get(weapon_id)
func create_firing_spot():
	var fire_spot: Node2D = Node2D.new()
	fire_spot.position = firing_position
	var node_spot = fire_spot
	return node_spot
