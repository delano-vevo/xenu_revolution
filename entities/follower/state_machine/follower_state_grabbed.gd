extends State

@export var worship_state: State

func process(_delta: float, parent: Entity) -> State:
	# Move with the mouse
	parent.global_position = parent.get_global_mouse_position()
	# Check if this position is valid
	if (Global.get_level().is_follower_position_valid(parent.global_position)):
		parent.invalid_pos.visible = false
		# Check if released
		if (Input.is_action_just_released("grab_unit")):
			# TODO: check for combos here if time allows for this feature
			return worship_state
	else:
		# Invalid position - indicate in parent
		parent.invalid_pos.visible = true
	# No exit conditions encountered - return null
	return null
