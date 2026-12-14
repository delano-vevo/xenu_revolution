extends State

@export var grab_state: State

func state_entered(parent: Entity) -> void:
	# Spawn a ThetanTimer on the parent
	var timer: ThetanTimer = LoadResources.THETAN_TIMER_TSCN.instantiate()
	# TODO: hook this up to actual gameplay values somehow
	timer.thetan_wait = 4.0
	timer.thetan_gen = 1.0
	parent.add_child(timer)
	parent.anim_player.play("RESET")
	parent.thetan_progress.timer = timer
	parent.thetan_progress.visible = true

func process(_delta: float, parent: Entity) -> State:
	# Check for grab input
	if (Input.is_action_just_pressed("grab_unit") and parent.mouse_area.mouse_over):
		return grab_state
	# Continue worshipping
	return null
