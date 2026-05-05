extends Label
@onready var timer: Timer = $"../Timer"
@onready var oxygen_bar: ProgressBar = $"../OxygenBar"

###NOTE:
#The following must be in seconds, and will probably be moved elsewhere in the future
@export_category("Time (in seconds)")
@export var max_time = 300
var current_time = max_time
var current_minutes
var current_seconds

func _ready() -> void:
	
	#print(299 / 60) #This is how to get minutes
	#print(299 % 60) #This is how to get seconds
	# The syntax "%02d" is placeholder for formatting two integer places
	
	text = str((max_time/60), ":", "%02d" % (max_time%60))
	oxygen_bar.max_value = max_time
	oxygen_bar.value = max_time


func _on_timer_timeout() -> void:
	current_time -= 1
	oxygen_bar.value -= 1
	
	current_minutes = current_time / 60
	current_seconds = current_time % 60
	
	text = str((current_minutes), ":", "%02d" % (current_seconds))
