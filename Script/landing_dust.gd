extends Node2D

@onready var dustLeft = get_node("landingParticleleft")
@onready var dustRight = get_node("landingParticleright")

func landing_dust_at():
	dustLeft.restart()
	dustRight.restart()
	
