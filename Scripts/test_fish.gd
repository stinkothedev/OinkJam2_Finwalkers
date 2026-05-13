extends CharacterBody2D

### NOTE:

#Pseudocode Flow:

#1. Checks if im evil- if im evil, determine an evil trait for me
#2. Check for the fish that can spawn at this depth
#3. Sets the 'base' of the fish to a randomly selected fish for this depth

### References and preloads
@onready var fish_sprite: Sprite2D = $Sprite2D

@onready var camera: Camera2D = get_tree().get_first_node_in_group("Camera")
@onready var fish_spawner: Node2D = get_tree().get_first_node_in_group("FishSpawner")

var selected_fish_resource

### Other vals
var am_i_evil : bool
var random_vert_val: float
var random_hor_val: float
var speed: int

var evil_trait : String

var easy_evil_allowed : bool
var med_evil_allowed : bool
var hard_evil_allowed : bool


func _ready() -> void:
	### Limits spawn area for fish, spawns fish
	var random_x_pos = randi_range(-Global.sector_hor_bound, Global.sector_hor_bound)
	var random_y_pos = randi_range(-Global.sector_vert_bound, Global.sector_vert_bound)
	self.global_position = Vector2(random_x_pos, random_y_pos)
	
	if am_i_evil == true:
		determine_evil_trait()
	
	var filtered_fish_list = Global.fish_list.filter(can_i_spawn_this_depth)
	selected_fish_resource = filtered_fish_list.pick_random()
	
	### This is necessary since this section runs AFTER the initial evil texture change
	if evil_trait != "otherwordly_scales":
		fish_sprite.texture = selected_fish_resource.fish_sprite

	random_vert_val = randf_range(-1, 1)
	random_hor_val = randf_range(-1, 1)
	speed = randi_range(50, 200)
	

### Controls the movement of fish (has to be physics since its character body)
func _physics_process(delta: float) -> void:

	
	var direction = Vector2(random_hor_val, random_vert_val)
	velocity = direction * speed
	look_at(position + velocity)
	move_and_slide()
	
	if velocity.x < 0:
		fish_sprite.flip_v = true
	else:
		fish_sprite.flip_v = false


### Controls how the fish bounces off walls
func _on_area_2d_area_entered(area: Area2D) -> void:
	if area.is_in_group("TopColl") or area.is_in_group("BottomColl"):
		random_vert_val = -random_vert_val
	elif area.is_in_group("LeftColl") or area.is_in_group("RightColl"):
		random_hor_val = -random_hor_val

### Controls how fish acts when clicked on, both evil and good
func _on_area_2d_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if (event is InputEventMouseButton) and (event.button_index == MOUSE_BUTTON_LEFT) and (event.pressed):
		if am_i_evil == false:
			camera.trigger_shake()
			Global.current_mistakes += 1
		else:
			fish_spawner.current_evil_fish -= 1
			camera.play_finwalker_kill_sound()
			camera.play_finwalker_kill_particles(global_position)
		queue_free()

### Checks if the randomly selected fish can be spawned at this depth
func can_i_spawn_this_depth(fish):
	match Global.current_depth:
		"sunlight":
			return fish.can_spawn_sunlight == true
		"twilight":
			return fish.can_spawn_twilight == true
		"midnight":
			return fish.can_spawn_midnight == true
		"abyss":
			return fish.can_spawn_abyss == true
		"trenches":
			return fish.can_spawn_trenches == true
			
### Randomly determines an evil trait for this depth
func determine_evil_trait():
		
	var difficulty_array = []
	
	### Checks for difficulties, compiles them for random selection
	
	if easy_evil_allowed == true:
		difficulty_array.append(Global.easy_evil_traits)
	if med_evil_allowed == true:
		difficulty_array.append(Global.med_evil_traits)
	if hard_evil_allowed == true:
		difficulty_array.append(Global.hard_evil_traits)
		
	### Selects a random difficulty and a random trait
		
	var difficulty_selected = difficulty_array.pick_random()
	evil_trait = difficulty_selected.pick_random()
	
	### Finds the correct function for evil trait
	
	match evil_trait:
		"otherwordly_scales":
			otherwordly_scales(self)
		"human_limbs":
			human_limbs(self)
		"abnormal_movements":
			abnormal_movements(self)
		"lovecraftian_essence":
			lovecraftian_essence(self)
		"abnormal_size":
			abnormal_size(self)
		"glitch":
			glitch(self)
		"infection":
			infection(self)
		"unregistered_fish":
			unregistered_fish(self)
					

		
		
### NOTE: All the functions below handle creating the 'evil trait'
		
func otherwordly_scales(fish):
	fish.fish_sprite.texture = Global.otherwordly_scales_content.pick_random()
	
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
	var particle_system = Global.lovecraftian_essence_content.instantiate()
	self.add_child(particle_system)
	
func abnormal_size(fish):
	fish.scale = Global.abnormal_size_content.pick_random()
	
func glitch(fish):
	fish.fish_sprite.material = Global.glitch_content

func infection(fish):
	fish.fish_sprite.modulate = Global.infection_content
	
func unregistered_fish(fish):
	pass
