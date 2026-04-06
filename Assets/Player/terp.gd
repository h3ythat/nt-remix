extends Node2D
 
var speed = 200
var health = 100
 
func _ready():
	print("Game start")
	set_health(150)
 
func set_health(new_health):
	health = new_health
	print("Health: " + str(health))
 
func _process(delta):
	if Input.is_action_pressed("ui_right"):
		$Sprite2D.position.x += speed * delta
	if health <= 0:
		print("Game Over")
