extends Node2D

@onready var fish_object = preload("res://Scenes/fish_object.tscn")
@onready var objects: Node = $"../Objects"

@export var total_num_of_fish : int
@export var total_num_of_evil_fish : int
var current_evil_fish : int = 0

var sector_hor_bound = 2800 #This is the dimension of cam * 1.5 (specifically 1920 * 1.5), rounded down some
var sector_vert_bound = 520 #This is total sector height / 2 to get the upper and lower bound of screen

func _ready() -> void:
	
	
	for index in total_num_of_fish:
		var spawned_fish = fish_object.instantiate()
		objects.add_child(spawned_fish)
		
		if current_evil_fish != total_num_of_evil_fish:
			spawned_fish.am_i_evil = true
			current_evil_fish += 1

		var random_x_pos = randi_range(-sector_hor_bound, sector_hor_bound)
		var random_y_pos = randi_range(-sector_vert_bound, sector_vert_bound)
		spawned_fish.global_position = Vector2(random_x_pos, random_y_pos)
		
func _process(delta: float) -> void:
	if current_evil_fish == 0:
		get_tree().change_scene_to_file("res://Scenes/WinScreenTemp.tscn")
