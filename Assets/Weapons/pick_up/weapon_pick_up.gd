extends Sprite2D
class_name weapon_pickup

@export var weapon_res: weapon_resource

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
func itemify():
	print("WEAPON" +weapon_res.weapon_name)
	texture = weapon_res.sprite
	offset = weapon_res.weapon_chest_offset
	scale = weapon_res.weapon_chest_scale
