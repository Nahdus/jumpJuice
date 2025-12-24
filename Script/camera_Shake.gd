extends Camera2D

var shaking = false
var time = 0
var originalPosition = position

func shakeCamera():
	time=0
	shaking = true

func positions_for_Shake(time,duration):
	
	if time<duration:
		var no_of_shake = 5
		var height_of_shake = 1
		var pos = (height_of_shake - time)*sin(no_of_shake*2*PI*time)
		return pos
	else:
		var tween = create_tween()
		tween.tween_property(self,'position',originalPosition,0.2)
		shaking = false
		return 0
	
func _process(delta: float) -> void:
	if shaking:
		time = time+delta
		var relativePos = positions_for_Shake(time,0.5)
		self.position.y += relativePos
	
