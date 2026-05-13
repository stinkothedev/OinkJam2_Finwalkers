extends Camera2D

###NOTE:
#The code for the room positions and the arrays will likely need to go in a separate script: In the future it might be easier to 
#Transfer the camera along with HUD rather than making a new one for each scene

@onready var harpoon_shoot_sound_player: AudioStreamPlayer2D = $HarpoonShootSoundPlayer
@onready var death_sound_player: AudioStreamPlayer2D = $DeathSoundPlayer

@onready var bubble_particles = preload("res://Particles/Particles_Bubbles.tscn")
@onready var kill_particles = preload("res://Particles/FinwalkerKillParticles.tscn")
@onready var objects: Node = $"../../Objects"

@export var flashlight_on : bool
@onready var flashlight: PointLight2D = $Flashlight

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
	
	var mouse_world_pos = get_global_mouse_position()
	position = lerp(Vector2(), mouse_world_pos.normalized() * 100, mouse_world_pos.length() / 1000)
	
	
	if flashlight_on == true:
		flashlight.enabled = true
		flashlight.global_position = get_global_mouse_position()
	
	#This only executes when camera shake is to be triggered
	if shake_strength > 0:
		shake_strength = lerp(shake_strength, 0.0, shake_fade * delta)
		offset = Vector2(randf_range(-shake_strength, shake_strength), randf_range(-shake_strength, shake_strength))
	
	
	if Input.is_action_pressed("aim"):
		self.zoom = lerp(self.zoom, Vector2(1.5, 1.5), 0.5)

	else:
		self.zoom = lerp(self.zoom, Vector2(1, 1), 0.5)
		
	if Input.is_action_just_pressed("click"):
		harpoon_shoot_sound_player.play()
		var bubbles = bubble_particles.instantiate()
		objects.add_child(bubbles)
		var click_location = get_global_mouse_position()
		print(click_location)
		bubbles.global_position = click_location
		bubbles.emitting = true
	
func play_finwalker_kill_sound():
	death_sound_player.play()

func play_finwalker_kill_particles(fish_pos):
	var particles = kill_particles.instantiate()
	objects.add_child(particles)
	particles.global_position = fish_pos
	particles.emitting = true
