extends Node2D


@onready var fish_object = preload("res://Scenes/fish_object.tscn")


@onready var objects: Node = $"../Objects"

@export var total_num_of_fish : int
@export var total_num_of_evil_fish : int
var current_evil_fish : int = 0

@export var allow_easy_evil : bool = true
@export var allow_med_evil : bool = false
@export var allow_hard_evil : bool = false

var sector_hor_bound = 2840 #This is the dimension of cam * 1.5 (specifically 1920 * 1.5), rounded down some
var sector_vert_bound = 1620 #This is total sector height / 2 to get the upper and lower bound of screen

func _process(delta: float) -> void:
	if current_evil_fish == 0:
		get_tree().change_scene_to_file("res://Scenes/WinScreenTemp.tscn")

func _ready() -> void:
	
	### Iterates through designated number of fish, spawning them in. Always spawns evil fish first
	
	for index in total_num_of_fish:
		
		### Initital spawn of fish object
		
		var spawned_fish = fish_object.instantiate()
		objects.add_child(spawned_fish)
		
		### If there is still more evil fish to be made, make evil fish
		
		if current_evil_fish != total_num_of_evil_fish:
			spawned_fish.am_i_evil = true
			current_evil_fish += 1
			
			var difficulty_array = []
			
			### Checks for difficulties, compiles them for random selection
			
			if allow_easy_evil == true:
				difficulty_array.append(Global.easy_evil_traits)
			if allow_med_evil == true:
				difficulty_array.append(Global.easy_med_traits)
			if allow_hard_evil == true:
				difficulty_array.append(Global.easy_hard_traits)
				
			### Selects a random difficulty and a random trait
				
			var difficulty_selected = difficulty_array.pick_random()
			var evil_trait = difficulty_selected.pick_random()
			
			### Finds the correct function for evil trait
			
			match evil_trait:
				"otherwordly_scales":
					otherwordly_scales(spawned_fish)
				"human_limbs":
					human_limbs(spawned_fish)
				"abnormal_movements":
					abnormal_movements(spawned_fish)
				"lovecraftian_essence":
					lovecraftian_essence(spawned_fish)
				"abnormal_size":
					abnormal_size(spawned_fish)
				"glitch":
					glitch(spawned_fish)
				"infection":
					infection(spawned_fish)
				"unregistered_fish":
					unregistered_fish(spawned_fish)
			
		### Limits spawn area for fish, spawns fish
		var random_x_pos = randi_range(-sector_hor_bound, sector_hor_bound)
		var random_y_pos = randi_range(-sector_vert_bound, sector_vert_bound)
		spawned_fish.global_position = Vector2(random_x_pos, random_y_pos)
		
func otherwordly_scales(fish):
	for node in fish.get_children():
		if node is Sprite2D:
			node.texture = Global.otherwordly_scales_content.pick_random()
	
func human_limbs(fish):
	var picked_fish = Global.fish_list.pick_random()
	for node in fish.get_children():
		if node is Sprite2D:
			node.texture = picked_fish.fish_sprite
	var new_sprite = Sprite2D.new()
	new_sprite.texture = Global.human_limbs_content.pick_random()
	fish.add_child(new_sprite)
	
func abnormal_movements(fish):
	pass
	
func lovecraftian_essence(fish):
	pass
	
func abnormal_size(fish):
	pass
	
func glitch(fish):
	pass
	
func infection(fish):
	pass
	
func unregistered_fish(fish):
	pass
