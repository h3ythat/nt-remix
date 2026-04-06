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

@export_category("weapon_chest_logic")
@export var weapon_lootpool: Dictionary = {
	"area_1":{ 
		"ranch_rifle": 0.3,
		"tomato_paste": 0.4
		},
	"area_2":{
		
	}
}
@export var weapon_chest_offset: Vector2
@export var weapon_chest_scale: Vector2 = Vector2(1, 1)
func get_weapon_name():
	weapon_name = weapon_dictionary.get(weapon_id)
	return weapon_dictionary.get(weapon_id)
func create_firing_spot():
	var fire_spot: Node2D = Node2D.new()
	fire_spot.position = firing_position
	var node_spot = fire_spot
	return node_spot
	
func weapon_pool_roll(current_area: int, rng: RandomNumberGenerator):
	var combined_pool: Dictionary = {}
	
	for i in range(1, current_area+1):
		var area_key = "area_"+str(i)
		if weapon_lootpool.has(area_key):
			combined_pool.merge(weapon_lootpool[area_key])
	var total_weight: float = 0.0
	for weight in combined_pool.values():
		total_weight += weight
	
	var roll: float = rng.randf_range(0.0001, total_weight)
	
	print("Total weight: ", total_weight, " | Roll: ", roll, " | Pool: ", combined_pool)
	
	var cumulative: float = 0.0
	for weapon in combined_pool.keys():
		cumulative += combined_pool[weapon]
		if roll <= cumulative:
			return weapon
	
