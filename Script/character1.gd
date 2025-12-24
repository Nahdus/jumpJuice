extends CharacterBody2D

@export var jump_height:float
@export var air_time:float

var gravity
var initialVelocity
var jump = false


func _ready() -> void:
	gravity = 2*jump_height/((air_time/2.0)**2.0)
	initialVelocity = (2*jump_height)/(air_time/2.0)
	
func resetvelocity():
	initialVelocity = (2*jump_height)/(air_time/2.0)

func _process(delta: float) -> void:
	if jump:
		#jump = false
		initialVelocity -= gravity*delta
		velocity.y = -initialVelocity
		if is_on_floor() and velocity.y>0:
			resetvelocity()
			jump=false
	#if jump == false and is_on_floor():
		#resetvelocity()
		#velocity.y = 0
	move_and_slide()


func _on_timer_timeout() -> void:
	jump = true
	pass # Replace with function body.
