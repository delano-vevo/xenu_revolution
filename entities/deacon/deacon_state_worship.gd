extends State

@export var grab_state: State
@onready var grabbed: bool = false

func state_entered(parent: Entity) -> void:
	# Play the worshipping animation
	parent.anim_player.play("worship")

func process(_delta: float, _parent: Entity) -> State:
	# Check for grab input
	if (grabbed):
		grabbed = false
		return grab_state
	# Continue worshipping
	return null
