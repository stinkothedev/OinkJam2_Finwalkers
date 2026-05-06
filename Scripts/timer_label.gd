extends Label
@onready var timer: Timer = $"../Timer"
@onready var oxygen_bar: ProgressBar = $"../OxygenBar"

###NOTE:
#The following must be in seconds, and will probably be moved elsewhere in the future
@export_category("Time (in seconds)")
@export var max_time : int
var current_time = max_time
var current_minutes
var current_seconds

func _ready() -> void:
	
	current_time = max_time
	
	#print(299 / 60) #This is how to get minutes
	#print(299 % 60) #This is how to get seconds
	# The syntax "%02d" is placeholder for formatting two integer places
	
	text = str((max_time/60), ":", "%02d" % (max_time%60))
	oxygen_bar.max_value = max_time
	oxygen_bar.value = max_time

func _on_timer_timeout() -> void:
	current_time -= 1
	if current_time < 0:
		get_tree().change_scene_to_file("res://Scenes/GameOver.tscn")
	
	current_minutes = current_time / 60
	current_seconds = current_time % 60
	
	text = str((current_minutes), ":", "%02d" % (current_seconds))


func _on_timer_for_prog_bar_smooth_timeout() -> void:
	oxygen_bar.value -= 0.1
