extends Node2D

### NOTE 

#Fish spawner is responsible for three things:
#1. Gets number of fish that should be spawned + how many of those are evil
#2. Actually spawns the fish into the scene
#3. As fish spawn, they are turned evil UNTIl the amount is reached
#4. Per each environment, the spawner passes in the difficulty of evil that can be allowed

@onready var environment: Node2D = $".."
var current_environment

@onready var fish_object = preload("res://Scenes/fish_object.tscn")


@onready var objects: Node = $"../Objects"

@export var total_num_of_fish : int
@export var total_num_of_evil_fish : int
var current_evil_fish : int = 0

#Prolly need to move to global
@export var allow_easy_evil : bool = true
@export var allow_med_evil : bool = false
@export var allow_hard_evil : bool = false



func _process(delta: float) -> void:
	if current_evil_fish == 0:
		get_tree().change_scene_to_file("res://Scenes/WinScreenTemp.tscn")

func _ready() -> void:
	
	### Iterates through designated number of fish, spawning them in. Always spawns evil fish first
	
	for index in total_num_of_fish:
		
		### Initital spawn of fish object
		
		var spawned_fish = fish_object.instantiate()
		objects.add_child(spawned_fish)
		spawned_fish.easy_evil_allowed = allow_easy_evil
		spawned_fish.med_evil_allowed = allow_med_evil
		spawned_fish.hard_evil_allowed = allow_hard_evil
		
		### If there is still more evil fish to be made, make evil fish
		
		if current_evil_fish != total_num_of_evil_fish:
			spawned_fish.am_i_evil = true
			current_evil_fish += 1
