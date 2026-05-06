extends Camera2D

###NOTE:
#The code for the room positions and the arrays will likely need to go in a separate script: In the future it might be easier to 
#Transfer the camera along with HUD rather than making a new one for each scene

var bubble_particles = preload("res://Particles/Particles_Bubbles.tscn")
@onready var objects: Node = $"../Objects"

@export var flashlight_on : bool
@onready var flashlight: PointLight2D = $Flashlight

#List all the sections you have
@onready var left_node: Node2D = $"../LeftEnv/LeftNode"
@onready var right_node: Node2D = $"../RightEnv/RightNode"
@onready var middle_node: Node2D = $"../MiddleEnv/MiddleNode"

#This is an array that holds the 'centered' nodes of each sector. They are simply used for global position reference
@onready var level_position_array: Array[Node2D] = [left_node, middle_node, right_node]
#This is the index that holds the current position and in what sector. Since we start in the middle of three sectors, default 1 works
var current_level_array_position = 1

#Set the bounderies
var min_level_array_position = 0		#These will change depending on level
var max_level_array_position = 2

var left_press = false
var right_press = false
var left_or_right_pressed = false
var pause_mousecam_movement = false

### Camera Shake Stuff
var max_shake : float = 10.0
var shake_fade : float = 10.0
var shake_strength : float = 0.0

#This function is called when player makes a mistake, triggers camera shake
func trigger_shake():
	shake_strength = max_shake

func _ready() -> void:
	flashlight.enabled = false

func _process(delta: float) -> void:
	
	if flashlight_on == true:
		flashlight.enabled = true
		flashlight.global_position = level_position_array[current_level_array_position].global_position + (get_viewport().get_mouse_position() - Vector2(get_viewport().size / 2))
	
	#This only executes when camera shake is to be triggered
	if shake_strength > 0:
		shake_strength = lerp(shake_strength, 0.0, shake_fade * delta)
		offset = Vector2(randf_range(-shake_strength, shake_strength), randf_range(-shake_strength, shake_strength))
	
	
	
	if Input.is_action_pressed("aim"):
		self.zoom = lerp(self.zoom, Vector2(1.5, 1.5), 0.5)
		
		var mouse_screen_pos_offset = (get_viewport().get_mouse_position() - Vector2(get_viewport().size / 2)) #Vector2 format is needed since its initially integer
		self.global_position = lerp(level_position_array[current_level_array_position].global_position, 
		level_position_array[current_level_array_position].global_position + mouse_screen_pos_offset.normalized() * 250, 
		mouse_screen_pos_offset.length() / 1000)

	else:
		self.zoom = lerp(self.zoom, Vector2(1, 1), 0.5)
		
	if Input.is_action_just_released("aim"):
		self.global_position = level_position_array[current_level_array_position].global_position
		
	if Input.is_action_just_pressed("click"):
		var bubbles = bubble_particles.instantiate()
		objects.add_child(bubbles)
		var click_location = get_global_mouse_position()
		print(click_location)
		bubbles.global_position = click_location
		bubbles.emitting = true
		print("inside bubbles")
	
		
	if left_or_right_pressed == true:
		pause_mousecam_movement = true
		self.global_position = lerp(self.position, level_position_array[current_level_array_position].global_position, 0.05)
		if ( abs(level_position_array[current_level_array_position].global_position.x - self.position.x) <= 0.5 ) :
			left_or_right_pressed = false


func _on_left_button_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if (event is InputEventMouseButton) and (event.button_index == MOUSE_BUTTON_LEFT) and (event.pressed):
		current_level_array_position -= 1
		current_level_array_position = clamp(current_level_array_position, min_level_array_position, max_level_array_position)
	
		left_or_right_pressed = true


func _on_rightbutton_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if (event is InputEventMouseButton) and (event.button_index == MOUSE_BUTTON_LEFT) and (event.pressed):
		current_level_array_position += 1
		current_level_array_position = clamp(current_level_array_position, min_level_array_position, max_level_array_position)
		
		left_or_right_pressed = true
