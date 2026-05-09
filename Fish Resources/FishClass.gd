extends Resource
class_name FishClass

@export_category("General")
@export var fish_name: String
@export var fish_desc: String
@export var fish_sprite: CompressedTexture2D

@export_category("Depths found in")
@export var can_spawn_sunlight: bool
@export var can_spawn_twilight: bool
@export var can_spawn_midnight: bool
@export var can_spawn_abyss: bool
@export var can_spawn_trenches: bool

@export_category("Fish Properties")
@export var min_size: Vector2 = Vector2(2, 2)
@export var max_size: Vector2 = Vector2(2, 2)
@export var min_speed: float = 0.3
@export var max_speed: float = 1.0

@export var has_other_colors: bool = false
@export var base_color: Color = Color(1.0, 1.0, 1.0, 1.0)
@export var variant_color_one: Color = Color(0.892, 0.833, 0.824, 1.0)
