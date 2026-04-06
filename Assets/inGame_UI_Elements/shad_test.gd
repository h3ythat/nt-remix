extends Sprite2D
class_name weapon_ui
@export var reload_time := 0.25
@export var weapon_id: int 
@export var weapon_sprite: Sprite2D
var initiated: bool = false
@export var offset_pos: Vector2

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass
func trigger_reload():
	var mat: ShaderMaterial = self.material
	mat.set_shader_parameter("enable_reload", true)
	mat.set_shader_parameter("reload_progress", 0.0)
	var tween = create_tween()
	tween.tween_method(
		func(v): mat.set_shader_parameter("reload_progress", v),
		0.0, 1.0, reload_time
	)
	tween.tween_callback(func(): mat.set_shader_parameter("enable_reload", false))

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if not initiated && weapon_id != null:
		match weapon_id:
			1:
				global_helper.weapon1 = self
			2:
				global_helper.weapon2 = self
		initiated = true
func new_weapon_equip(offset_pos: Vector2, new_texture: Texture2D):
	offset = offset_pos
	texture = new_texture
