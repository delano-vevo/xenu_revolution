extends State

func state_entered(parent: Entity) -> void:
	# Spawn a ThetanTimer on the parent
	var timer: ThetanTimer = LoadResources.THETAN_TIMER_TSCN.instantiate()
	# TODO: hook this up to actual gameplay values somehow
	timer.thetan_wait = 4.0
	timer.thetan_gen = 1.0
	parent.add_child(timer)
