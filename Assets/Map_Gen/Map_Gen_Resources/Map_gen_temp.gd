extends Resource
class_name MapGenVariant

@export_category("Modifiers")
@export var tiles_placed: int
@export var Cubic_rooms: bool = true
@export var Surrounding_cells: bool = true
@export var squareRoomChance: float = 0.1
@export var devianceChance: float = 0.9

@export var weaponChestCount: int = -1
@export var ammoChestCount: int = -1

@export_category("Seed")
@export var preset_seed: bool = false
@export var seed: String = "_"
