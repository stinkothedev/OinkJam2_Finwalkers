extends Camera2D

###NOTE:
#The code for the room positions and the arrays will likely need to go in a separate script: In the future it might be easier to 
#Transfer the camera along with HUD rather than making a new one for each scene

#List all the sections you have
@onready var left_node: Node2D = $"../LeftEnv/LeftNode"
@onready var right_node: Node2D = $"../RightEnv/RightNode"
@onready var middle_node: Node2D = $"../MiddleEnv/MiddleNode"

#Store them in an array ON READY
@onready var level_position_array: Array[Node2D] = [left_node, middle_node, right_node]

#Set the bounderies
var current_level_array_position = 1
var min_level_array_position = 0		#These will change depending on level
var max_level_array_position = 2

var left_press = false
var right_press = false
var left_or_right_pressed = false

func _process(delta: float) -> void:
	
	if left_or_right_pressed == true:
		self.position = lerp(self.position, level_position_array[current_level_array_position].global_position, 0.05)
		
		if (self.position == level_position_array[current_level_array_position].global_position):
			left_or_right_pressed = false
			

func _on_left_pressed() -> void:
	current_level_array_position -= 1
	current_level_array_position = clamp(current_level_array_position, min_level_array_position, max_level_array_position)
	
	left_or_right_pressed = true

func _on_right_pressed() -> void:
	current_level_array_position += 1
	current_level_array_position = clamp(current_level_array_position, min_level_array_position, max_level_array_position)
	
	left_or_right_pressed = true
	
	
