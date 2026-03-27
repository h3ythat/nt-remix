extends Resource
class_name Character

enum Character_names { McBurger }

@export var Char: Character_names
@export_category("Character Sprites")
@export var Char_sprite: Texture2D
@export_category("Character Movement")
@export var Speed: float
@export_category("Character Abilities")

enum Character_Active_Ability { DEFAULT }
@export var Active_ability: Character_Active_Ability
