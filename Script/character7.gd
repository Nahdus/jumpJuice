extends CharacterBody2D
#up down with audio
@export var jump_height:float
@export var air_time:float
@export var upDown_Ratio:float
@onready var particle:GPUParticles2D = get_node("takeoffParticle")
@onready var floor:Node2D = get_parent().get_node('floor/landingDust')
@onready var CameraShake:Camera2D = get_parent().get_node("CameraShake")
@onready var objects:Node2D = get_parent().get_node("objects")
@onready var hangingObjects:Node2D = get_parent().get_node("hangingObjects")

var gravity
var initialVelocity
var jump = false
var jump_land_Sound_played = false
var jump_takeoff_sound_played = false
var dustdropped = false
var up_time = air_time*upDown_Ratio
var down_time = air_time*(1-upDown_Ratio)
var takeOffDeformation = false
var landingDeformation = false


var time = 0


func takeOffDeform():
	if not takeOffDeformation:
		var tween = create_tween()
		var sprite = get_node('characterSprite')
		tween.tween_property(sprite,'scale',Vector2(0.8,1.2),0.3).set_trans(Tween.TRANS_BOUNCE)
		tween.tween_property(sprite,'scale',Vector2(1.0,1.0),0.2).set_ease(Tween.EASE_IN)
		takeOffDeformation = true

func landingDeform():
	if not landingDeformation:
		var tween = create_tween()
		var sprite = get_node('characterSprite')
		tween.tween_property(sprite,'scale',Vector2(1.2,0.8),0.3).set_trans(Tween.TRANS_BOUNCE)
		tween.tween_property(sprite,'scale',Vector2(1.0,1.0),0.2).set_ease(Tween.EASE_IN)
		landingDeformation = true
		
func reset_takeOffDeform():
	takeOffDeformation = false
	
func reset_landingDeform():
	landingDeformation = false

func instatanious_velocity(time):
	var instat_v
	if time<up_time:
		instat_v = (2*(jump_height))/up_time
		return instat_v
	if time>=up_time and time<(up_time+down_time):
		instat_v = (2*(jump_height))/down_time
		return instat_v
	instat_v = 0
	return instat_v
	
func instant_gravity(time):
	
	var instat_g
	if time<up_time:
		instat_g = (2*jump_height)/(up_time**2)
		return instat_g
	if time>=up_time and time<(up_time+down_time):
		instat_g = (2*jump_height)/(down_time**2)
		return instat_g
	
	instat_g = 0
	return instat_g


func _ready() -> void:
	up_time = air_time*upDown_Ratio
	down_time = air_time*(1-upDown_Ratio)
	gravity = 2*jump_height/(up_time**2.0)
	initialVelocity = (2*(jump_height))/(up_time)
	
	
func shakeObjects():
	objects.shake_things_up()
	hangingObjects.shake_hanging_things_up()

func dropDust():
	if dustdropped==false:
		dustdropped = true
		particle.emitting = true

func reset_dropDust():
	dustdropped = false
	
func resetvelocity():
	initialVelocity = (2*(jump_height))/(up_time)

func resetAudioLand():
	jump_land_Sound_played = false

func resetAudioTakeoff():
	jump_takeoff_sound_played = false

func shakeCamera():
	CameraShake.shakeCamera()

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
	
	particle.position = position+Vector2(0,64)
	if jump:
		time = time+delta
		if jump_takeoff_sound_played == false:
			dropDust()
			playTakeOffSound()
			takeOffDeform()
		#jump = false
		#initialVelocity -= instant_gravity(time)*delta
		initialVelocity -= instant_gravity(time)*delta
		velocity.y = -initialVelocity
		if is_on_floor() and velocity.y>0:
			landingDeform()
			time = 0
			shakeObjects()
			floor.landing_dust_at()
			shakeCamera()
			playSoundland()
			resetvelocity()
			resetAudioTakeoff()
			resetAudioLand()
			resetJumpFlag()
			reset_dropDust()
			reset_takeOffDeform()
			reset_landingDeform()
			
	#if jump == false and is_on_floor():
		#resetvelocity()
		#velocity.y = 0
	move_and_slide()


func _on_timer_timeout() -> void:
	jump = true
	pass # Replace with function body.
