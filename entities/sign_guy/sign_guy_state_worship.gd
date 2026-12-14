extends State

@export var grab_state: State

func state_entered(parent: Entity) -> void:
	# Play the animation
	parent.anim_player.play("worship")
	# Apply cooldown reduction in Main.gd
	Global.get_main().apply_cooldown_reduction(parent.cooldown_reduction)

func process(_delta: float, parent: Entity) -> State:
	# Check for grab input
	if (Input.is_action_just_pressed("grab_unit") and parent.mouse_area.mouse_over):
		return grab_state
	# Continue worshipping
	return null
