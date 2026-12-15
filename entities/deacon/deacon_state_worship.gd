extends State

@export var grab_state: State

func state_entered(parent: Entity) -> void:
	# Play the worshipping animation
	parent.anim_player.play("worship")
	# Apply buff to all other units
	Global.get_main().apply_base_thetan_gen(parent.thetan_gen_boost)

func process(_delta: float, parent: Entity) -> State:
	# Check for grab input
	if (Input.is_action_just_pressed("grab_unit") and parent.mouse_area.mouse_over):
		return grab_state
	# Continue worshipping
	return null
