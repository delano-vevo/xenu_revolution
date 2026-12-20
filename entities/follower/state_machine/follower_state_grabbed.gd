extends State

@export var worship_state: State

func state_entered(parent: Entity) -> void:
	parent.grabbed.emit()
	parent.anim_player.play("RESET")
	parent.grab_anim.play("grabbed")

func state_exited(parent: Entity) -> void:
	parent.released.emit()
	parent.grab_anim.play("released")

func process(_delta: float, parent: Entity) -> State:
	# Move with the mouse
	parent.global_position = parent.get_global_mouse_position() + parent.grab_offset
	# Check if this position is valid
	if (Global.get_level().is_follower_position_valid(parent.global_position)):
		parent.invalid_pos.visible = false
		# Check if released
		if (Input.is_action_just_released("grab_unit")):
			# TODO: check for combos here if time allows for this feature
			parent.grab_sfx.play()
			parent.global_position.y += abs(8-parent.grab_offset.y)
			return worship_state
	# Check if the follower is getting fed to the portal
	elif (parent.mouse_area.get_overlapping_areas().has(Global.get_main().portal) and Global.get_main().portal.can_eat(parent)):
			parent.invalid_pos.visible = false
			# Check if released - if so, feed it to the portal!
			if (Input.is_action_just_released("grab_unit")):
				Global.get_main().portal.eat_unit(parent)
				parent.fed_to_portal()
	# No valid placement conditions - prevent dropping and visually indicate on parent
	else:
		# Invalid position - indicate in parent
		parent.invalid_pos.visible = true
	# No exit conditions encountered - return null
	return null
