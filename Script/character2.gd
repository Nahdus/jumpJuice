extends CharacterBody2D
#up down with audio
@export var jump_height:float = 250.0
@export var air_time:float = 1.0

var gravity
var initialVelocity
var jump = false
var jump_land_Sound_played = false
var jump_takeoff_sound_played = false

func _ready() -> void:
	gravity = 2*jump_height/((air_time/2.0)**2.0)
	initialVelocity = (2*jump_height)/(air_time/2.0)
	
func resetvelocity():
	initialVelocity = (2*jump_height)/(air_time/2.0)

func resetAudioLand():
	jump_land_Sound_played = false

func resetAudioTakeoff():
	jump_takeoff_sound_played = false

func resetJumpFlag():
	jump=false

func playSoundland():
	if not jump_land_Sound_played:
		var audio = get_node("landingAudio")
		audio.play()
		jump_land_Sound_played = true
		
func playTakeOffSound():
	if not jump_takeoff_sound_played:
		var audio = get_node("takeoffSound")
		audio.play()
		jump_takeoff_sound_played = true

func _process(delta: float) -> void:
	if jump:
		if jump_takeoff_sound_played == false:
			playTakeOffSound()
		#jump = false
		initialVelocity -= gravity*delta
		velocity.y = -initialVelocity
		if is_on_floor() and velocity.y>0:
			playSoundland()
			resetvelocity()
			resetAudioTakeoff()
			resetAudioLand()
			resetJumpFlag()
			
	#if jump == false and is_on_floor():
		#resetvelocity()
		#velocity.y = 0
	move_and_slide()


func _on_timer_timeout() -> void:
	jump = true
	pass # Replace with function body.
