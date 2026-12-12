extends State

## State links
@export var walk_state: State
@export var worship_state: State

## Child nodes
@export var idle_timer: Timer ## Controls the amount of time this Entity will wait to be purchased before leaving

## State transition
func state_entered(parent: Entity) -> void:
	parent.anim_player.play("RESET")
	idle_timer.start()
func state_exited(parent: Entity) -> void:
	idle_timer.stop()
	parent.purchase_info.visible = false # Hide the purchase popup forever

## Game loop
func process(_delta: float, parent: Entity) -> State:
	# Poll for bought status in the parent
	if (parent.bought):
		return worship_state
	else:
		return null
