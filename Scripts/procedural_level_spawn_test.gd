extends Node2D

@onready var backgrounds_node: Node = $Backgrounds


@export_category("Gameplay Variables")

@export var level_total_time_seconds : int
@export var amount_of_evil_fish : int
@export var amount_of_good_fish : int
@export var difficulty_rating : int #Need to make a scale

@export_category("Sector and Environment Settings")
@export var amount_of_sectors : int #Must be greater than 0
@export var sector_background : Texture2D
@export var camera_dimension_x_pixel_offset : int

func _ready() -> void:
	var background_sprite = Sprite2D.new()
	background_sprite.texture = sector_background
	background_sprite.scale.x = 4
	background_sprite.scale.y = 4
	background_sprite.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
	backgrounds_node.add_child(background_sprite)

	for current_sector in amount_of_sectors:
		pass
