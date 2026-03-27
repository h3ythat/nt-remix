extends CharacterBody2D

@export var char_res: Character
@onready var SPEED = char_res.Speed
@onready var sprite_node: Sprite2D = self.get_node("char_sprite")

@export_category("Inventory")
@export var weapon_1: weapon_class
@export var weapon_2: weapon_class

@export var weapon_selected: int = 0


func _ready() -> void:
	weapon_1 = get_node("weapon")
	weapon_1.weapon_num = 1
	weapon_selected = 1
	
	sprite_node.texture = char_res.Char_sprite
	

func _physics_process(delta: float) -> void:
	if(global_helper.weapon1 != null):
		global_helper.weapon1.texture = weapon_1.weapon_res.sprite
		
	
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
