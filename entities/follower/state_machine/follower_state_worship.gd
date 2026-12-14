extends State

@export var grab_state: State

func state_entered(parent: Entity) -> void:
	# Spawn a ThetanTimer on the parent
	parent.thetan_timer = LoadResources.THETAN_TIMER_TSCN.instantiate()
	# TODO: hook this up to actual gameplay values somehow
	parent.thetan_timer.thetan_wait = parent.thetan_wait
	parent.thetan_timer.thetan_gen = parent.thetan_gen
	parent.add_child(parent.thetan_timer)
	parent.anim_player.play("RESET")
	parent.thetan_progress.timer = parent.thetan_timer
	parent.thetan_progress.visible = true

func process(_delta: float, parent: Entity) -> State:
	# Check for grab input
	if (Input.is_action_just_pressed("grab_unit") and parent.mouse_area.mouse_over):
		return grab_state
	# Continue worshipping
	return null
