extends Sprite2D
class_name weapon_class

@export var weapon_res: weapon_resource
@export var fire_pos: Node2D
@export var weapon_num: int
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	texture = weapon_res.sprite
	offset = weapon_res.sprite_anchor_point
	fire_pos = weapon_res.create_firing_spot()
	self.add_child(fire_pos)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	look_at(get_global_mouse_position())
	if fposmod(rotation_degrees, 360) < 270 && fposmod(rotation_degrees, 360) > 90:
		offset.y = -1 * weapon_res.sprite_anchor_point.y 
		self.flip_v = true
		print("a")
		
	else:
		offset.y = weapon_res.sprite_anchor_point.y 
		print("D")
		self.flip_v = false
		
	if fposmod(rotation_degrees, 360) > 180 && fposmod(rotation_degrees, 360) < 359.99:
		z_index = 0
	else:
		z_index = 6
	
func fire():
	var projectile = preload("res://Assets/Weapons/projectiles/projectile.tscn")
	var selected_proj_type: projectile_temp =  load("res://Assets/Weapons/projectiles/"+projectile_temp.bullet_class.find_key(weapon_res.proj_shot)+".tres")
	#print(("res://Assets/Weapons/projectiles/"+projectile_temp.bullet_class.find_key(weapon_res.proj_shot)+".tress"))
	
	projectile = projectile.instantiate()
	projectile.proj_type = selected_proj_type
	projectile.global_position = fire_pos.global_position
	
	
	
	var proj_charbody: CharacterBody2D = projectile
	proj_charbody.look_at(get_global_mouse_position())
	proj_charbody.velocity = ((get_global_mouse_position() - global_position).normalized() * selected_proj_type.bullet_speed)
	
	get_tree().current_scene.add_child(projectile)
	
	match weapon_num:
		1:
			global_helper.weapon1.trigger_reload()
		2:
			global_helper.weapon2.trigger_reload()
	
	
