extends Node2D

@export var MapGen: MapGenVariant

var initiatied: bool = false
var rng = RandomNumberGenerator.new()
var i = 1

var origin_location: Vector2i = Vector2i(0,0)
var loc: Vector2i = origin_location

var prev_dir: Vector2

@export_category("Experiments")
@export var Cubic_rooms: bool = true
var cubicRoomActive: bool = false
var space: int
var stepCountToCorner: int
var squareTurn: Vector2

@export var squareRoomChance = 0.1
@export var devianceChance = 0.9

@export var Surrounding_cells: bool = true

@export_category("Chests")
@export var weapon_chests: int = 1
@export var ammo_chests: int = 1
var weapon_tiles: Array[int]
var ammo_tiles: Array[int]




func dir_rand():
	match rng.randi_range(0, 3):
		0:
			return(Vector2.LEFT)
		1:
			return(Vector2.RIGHT)
		2:
			return(Vector2.UP)
		3:
			return(Vector2.DOWN)
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	i = MapGen.tiles_placed
	Cubic_rooms = MapGen.Cubic_rooms
	squareRoomChance = MapGen.squareRoomChance
	devianceChance = MapGen.devianceChance
	Surrounding_cells = MapGen.Surrounding_cells
	
	if(MapGen.preset_seed == false):
		rng.seed = hash("test")
	else:
		rng.seed = hash(MapGen.seed)
	
	#if MapGen resource states chest count should be higher, then change, otherwise, keep at 1
	if(MapGen.weaponChestCount != -1):
		weapon_chests = MapGen.weaponChestCount
	else:
		weapon_chests = 1
	if(MapGen.ammoChestCount != -1):
		ammo_chests = MapGen.ammoChestCount
	else:
		ammo_chests = 1
	
	#for each chest count, add a guareenteed chest spawn location on the map, in an array
	for chest_spawn in weapon_chests:
		weapon_tiles.append(rng.randi_range(1,i))
	for chest_spawn in ammo_tiles:
		ammo_tiles.append(rng.randi_range(1,i))
	
	
	prev_dir = dir_rand()
	initiatied = true



# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if initiatied == true:
		while i > 0:
			drunk_walk()
			i -= 1
			#print(i)

func dir_turn(dir: Vector2, last_dir: Vector2) -> Vector2:
	match last_dir:
		Vector2.LEFT:
			if dir == Vector2.LEFT:
				return Vector2.DOWN
			if dir == Vector2.RIGHT:
				return Vector2.UP
		Vector2.RIGHT:
			if dir == Vector2.LEFT:
				return Vector2.UP
			if dir == Vector2.RIGHT:
				return Vector2.DOWN
		Vector2.UP:
			if dir == Vector2.LEFT:
				return Vector2.LEFT
			if dir == Vector2.RIGHT:
				return Vector2.RIGHT
		Vector2.DOWN:
			if dir == Vector2.LEFT:
				return Vector2.RIGHT
			if dir == Vector2.RIGHT:
				return Vector2.LEFT
	return Vector2.ZERO
		
func dir_matcher(dir: Vector2):
	match dir:
		Vector2.LEFT:
			return [Vector2i(loc.x - 1, loc.y), Vector2i(loc.x, loc.y + 1), Vector2i(loc.x, loc.y - 1)]
			#Returning Straight (west aka left) [0], Left (south aka down) [1], Right (north aka up) [2] 
		Vector2.RIGHT:
			return [Vector2i(loc.x + 1, loc.y), Vector2i(loc.x, loc.y - 1), Vector2i(loc.x, loc.y + 1)]
			#Returning Straight (east aka right) [0], Left (north aka up) [1], Right (south aka down) [2]
		Vector2.UP:
			return [Vector2i(loc.x, loc.y - 1), Vector2i(loc.x - 1, loc.y), Vector2i(loc.x + 1, loc.y)]
			#Returning Straight (north aka up) [0], Left (west aka left) [1], Right (east aka right) [2]
		Vector2.DOWN:
			return [Vector2i(loc.x, loc.y + 1), Vector2i(loc.x + 1, loc.y), Vector2i(loc.x - 1, loc.y)]
			#Returning Straight (south aka down) [0], Left (east aka right) [1], Right (west aka left) [2]]


var chest_rng = RandomNumberGenerator.new()
func drunk_walk():
	
	var squareRoom = rng.randf()
	
	if squareRoom <= squareRoomChance && cubicRoomActive == false && Cubic_rooms == true:
		cubicRoomActive = true
		space = rng.randi_range(4,12)
		stepCountToCorner = space
		match rng.randi_range(1,2):
			1:
				squareTurn = Vector2.LEFT
			2:
				squareTurn = Vector2.RIGHT


	if cubicRoomActive == true:
		#print("square")
		var wall_deviance = rng.randf()
		if stepCountToCorner == 0:
			prev_dir = dir_turn(squareTurn, prev_dir)
			stepCountToCorner = space
		if wall_deviance <= devianceChance:
			loc = dir_matcher(prev_dir)[rng.randi_range(1,2)]
		else:
			loc = dir_matcher(prev_dir)[0]
			stepCountToCorner -= 1
	else:
		var dire = rng.randi_range(0, 3)
		match dire:
			0:
				#left
				loc = Vector2i(loc.x - 1, loc.y)
				#print("left")
				prev_dir = Vector2.LEFT
			1:
				#right
				loc = Vector2i(loc.x + 1, loc.y)
				#print("right")
				prev_dir = Vector2.RIGHT
			2:
				#up
				loc = Vector2i(loc.x, loc.y - 1)
				#print("up")
				prev_dir = Vector2.UP
			3:
				#down
				loc = Vector2i(loc.x, loc.y + 1)
				#print("down")
				prev_dir = Vector2.DOWN
			
	#print(loc)
	global_helper.map.set_cell(loc, 0, Vector2i(1,1))
	for chest in weapon_tiles:
		if i == chest:
			print("WEAPON TILE!!!", chest)
			var weapon_chest: temp_chest = load("res://Assets/Props/chest_assets/chest_temp.tscn").instantiate()
			weapon_chest.chestType = load("res://Assets/Props/chest_assets/chest_classes/Weapon.tres")
			weapon_chest.position = global_helper.map.map_to_local(loc)
			
			
			chest_rng.seed = rng.seed + chest 
			rng.randf()
			chest_rng.state = rng.state + 1
			var temp_wep_resource: weapon_resource = weapon_resource.new()
			var chosen_weapon_str: String = temp_wep_resource.weapon_pool_roll(global_helper.area_id, chest_rng)
			temp_wep_resource = load("res://Assets/Weapons/Weapon_resources/"+chosen_weapon_str+".tres")
			
			
			
			self.get_tree().current_scene.add_child(weapon_chest)
			weapon_chest.weapon_inside = temp_wep_resource
			weapon_chests -= 1
			
		
	if Surrounding_cells == true:
		for j in global_helper.map.get_surrounding_cells(loc):
			if global_helper.map.get_cell_tile_data(j) == null:
				global_helper.map.set_cell(j, 0, Vector2i(0,1))
				
