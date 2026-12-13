extends State

@export var idle_state: State
@export var worship_state: State

func state_entered(parent: Entity) -> void:
	parent.anim_player.play("walk")

func physics_process(delta: float, parent: Entity) -> State:
	# Check for out of bounds
	if (parent.global_position.x < -Global.OFFSCREEN_MARGIN or parent.global_position.x > Global.LEVEL_SIZE.x + Global.OFFSCREEN_MARGIN):
		parent.queue_free()
	# Apply movement code
	if (parent.global_position.distance_to(parent.targ_pos) > parent.walk_speed * delta):
		# Move towards the target position specified in the parent
		var move_dir: Vector2 = parent.global_position.direction_to(parent.targ_pos).normalized() * parent.walk_speed
		parent.global_position += move_dir * delta
		# Maintain the current state
		return null
	else:
		parent.global_position = parent.targ_pos
		# Revert to idle state or worshipping state, depending on bought status in parent
		if (parent.bought):
			return worship_state
		else:
			return idle_state
