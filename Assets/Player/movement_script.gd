extends CharacterBody2D

@export var char_res: Character
@onready var SPEED = char_res.Speed
@onready var sprite_node: Sprite2D = self.get_node("char_sprite")

@export_category("Inventory")
@export var weapon_1: weapon_class
@export var weapon_2: weapon_class

@export var weapon_selected: int = 0
@export var selected_material: Material
@export var default_material: Material


@export_category("Interactable")
@export var interact_area: Area2D
@export var nearest_interactable: Node2D


func _ready() -> void:
	#weapon_1 = get_node("weapon")
	#weapon_1.weapon_num = 1
	#weapon_selected = 1
	
	sprite_node.texture = char_res.Char_sprite

func held_weapon_switch(slot_held: int):
	match slot_held:
		1:
			global_helper.weapon1.material = default_material
			
			weapon_selected = 2
			global_helper.weapon2.material = selected_material
		2:
			global_helper.weapon2.material = default_material
			
			weapon_selected = 1
			global_helper.weapon1.material = selected_material

func weapon_equip(weapon_picked: weapon_pickup):
	if weapon_1 == null:
		var weapon_carry: weapon_class = load("res://Assets/Weapons/weapon.tscn").instantiate()
		weapon_carry.name = "weapon_1"
		weapon_carry.weapon_res = weapon_picked.weapon_res
		self.add_child(weapon_carry)
		
		weapon_1 = get_node("weapon_1")
		weapon_1.weapon_num = 1
		weapon_selected = 1
		
		global_helper.weapon1.new_weapon_equip(weapon_1.weapon_res.sprite_anchor_point, weapon_1.weapon_res.sprite)
		weapon_picked.queue_free()
	else:
		if weapon_2 == null:
			var weapon_carry: weapon_class = load("res://Assets/Weapons/weapon.tscn").instantiate()
			weapon_carry.name = "weapon_2"
			self.add_child(weapon_carry)
			weapon_2 = get_node("weapon_2")
			weapon_2.weapon_num = 2
			weapon_selected = 2
			
			global_helper.weapon2.new_weapon_equip(weapon_2.weapon_res.sprite_anchor_point, weapon_2.weapon_res.sprite)
			weapon_picked.queue_free()

func _physics_process(delta: float) -> void:
	if(nearest_interactable != null):
		if nearest_interactable not in interact_area.get_overlapping_areas():
			nearest_interactable = null
	
	
	
	if(global_helper.weapon1 != null):
		pass
		#global_helper.weapon1.texture = weapon_1.weapon_res.sprite
		
	
	var h_direction := Input.get_axis("left", "right")
	var v_direction := Input.get_axis("up", "down")
	if h_direction:
		velocity.x = h_direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
	if v_direction:
		velocity.y = v_direction * SPEED
	else:
		velocity.y = move_toward(velocity.y, 0, SPEED)
	
	move_and_slide()
	
	
	if Input.is_action_just_pressed("shoot"):
		match weapon_selected:
			0:
				pass
			1:
				weapon_1.fire()
			2:
				weapon_2.fire()
				
	if Input.is_action_just_pressed("interact"):
		if nearest_interactable.is_in_group("weapon_pick_up"):
			weapon_equip(nearest_interactable.get_parent())
	
	
	if Input.is_action_just_pressed("scroll"):
		if(weapon_2 != null):
			held_weapon_switch(weapon_selected)

func _on_interact_area_area_entered(area: Area2D) -> void:
	if area.is_in_group("interactable"):
		
		nearest_interactable = area
