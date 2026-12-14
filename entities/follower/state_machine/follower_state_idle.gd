extends State

## State links
@export var walk_state: State
@export var worship_state: State
@export var grabbed_state: State

## Child nodes
@export var idle_timer: Timer ## Controls the amount of time this Entity will wait to be purchased before leaving

## State transition
func state_entered(parent: Entity) -> void:
	parent.anim_player.play("RESET")
	idle_timer.start()
	parent.buy_prompt.show_prompt()
func state_exited(parent: Entity) -> void:
	idle_timer.stop()
	parent.purchase_info.visible = false # Hide the purchase popup forever
	parent.buy_prompt.hide_prompt()

## Game loop
func process(_delta: float, parent: Entity) -> State:
	# Poll for bought status in the parent
	if (parent.bought):
		# Let the player put down the follower in the level zone
		return grabbed_state
	else:
		return null
