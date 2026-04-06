extends Node
@onready var map: TileMapLayer = self.get_tree().current_scene.get_node("Map")
@export var weapon1: weapon_ui
@export var weapon2: weapon_ui

@export var area_id: int = 1
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
