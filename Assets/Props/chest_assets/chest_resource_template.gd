extends Resource
class_name ChestType

enum ChestVariant {WEAPON, AMMO}
@export_category("Chest Prop")
@export var chest_type: ChestVariant
@export_category("Chest Sprites")
@export var open_sprite: Texture2D
@export var closed_sprite: Texture2D
@export_category("Weapon")
@export var weapon_inside: weapon_resource
@export_category("Ammo")
