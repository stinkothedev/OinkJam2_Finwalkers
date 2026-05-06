extends CharacterBody2D

### References and preloads
@onready var fish_sprite: Sprite2D = $Sprite2D
@onready var friendly_sprite : Texture2D = preload("res://Art/pixelsalmon_1.png")
@onready var enemy_sprite : Texture2D = preload("res://Art/grungefish_1.png")

@onready var camera: Camera2D = get_tree().get_first_node_in_group("Camera")
@onready var fish_spawner: Node2D = get_tree().get_first_node_in_group("FishSpawner")


### Other vals
@export var am_i_evil = true
var random_vert_val: float
var random_hor_val: float
var speed: int


func _ready() -> void:
	
	### Determines what sprite the fish will have (currently only good or evil)
	fish_sprite.texture = friendly_sprite
	
	if am_i_evil == true:
		fish_sprite.texture = enemy_sprite
	else:
		fish_sprite.modulate = Color(randf_range(0, 1), randf_range(0, 1), randf_range(0, 1), 1.0)
		
	
	random_vert_val = randf_range(-1, 1)
	random_hor_val = randf_range(-1, 1)
	speed = randi_range(50, 200)
	

	



func _physics_process(delta: float) -> void:
	var direction = Vector2(random_hor_val, random_vert_val)
	velocity = direction * speed
	look_at(position + velocity)
	move_and_slide()
	
	if velocity.x < 0:
		fish_sprite.flip_v = true
	else:
		fish_sprite.flip_v = false



func _on_area_2d_area_entered(area: Area2D) -> void:
	if area.is_in_group("TopColl") or area.is_in_group("BottomColl"):
		random_vert_val = -random_vert_val
	elif area.is_in_group("LeftColl") or area.is_in_group("RightColl"):
		random_hor_val = -random_hor_val


func _on_area_2d_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if (event is InputEventMouseButton) and (event.button_index == MOUSE_BUTTON_LEFT) and (event.pressed):
		if am_i_evil == false:
			camera.trigger_shake()
			Global.current_mistakes += 1
		else:
			fish_spawner.current_evil_fish -= 1
		queue_free()
