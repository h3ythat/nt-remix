extends Node2D
var rng = RandomNumberGenerator.new()
var i = 2000

var origin_location: Vector2i = Vector2i(0,0)
var loc: Vector2i = origin_location



# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	rng.seed = hash("wahh")



# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	
	while i > 0:
		drunk_walk()
		i -= 1
		print(i)
func drunk_walk():
	var dire = rng.randi_range(0, 3)
	match dire:
		0:
			#left
			loc = Vector2i(loc.x - 1, loc.y)
			print("left")
		1:
			#right
			loc = Vector2i(loc.x + 1, loc.y)
			print("right")
		2:
			#up
			loc = Vector2i(loc.x, loc.y - 1)
			print("up")
		3:
			#down
			loc = Vector2i(loc.x, loc.y + 1)
			print("down")
	print(loc)
	global_helper.map.set_cell(loc, 0, Vector2i(1,1))
	for j in global_helper.map.get_surrounding_cells(loc):
		if global_helper.map.get_cell_tile_data(j) == null:
			global_helper.map.set_cell(j, 0, Vector2i(0,1))
