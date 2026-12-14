class_name Follower
extends Entity
## Encompasses base functionalities for a bottom-level follower of Xenu

## Child nodes
@export var walk_state: State
@export var idle_state: State
@export var buy_prompt: BuyPrompt
@export var thetan_progress: ThetanProgress
@export var invalid_pos: Sprite2D

## Initialize
func _ready() -> void:
	anim_player.play("walk")
	super()

## Timeout signal from idle state; if still idling, walk off the screen
func _on_idle_timer_timeout() -> void:
	print("Too late! Leaving now...")
	# Update target position
	var which_side: int = randi_range(0,1)
	if (which_side == 0): # Left
		targ_pos.x = -Global.OFFSCREEN_MARGIN - 2 # Add some extra offset to trigger queue_free() on arrival
	else: # Right
		targ_pos.x = Global.LEVEL_SIZE.x + Global.OFFSCREEN_MARGIN + 2
	# Set the state machine
	state_machine.change_state(walk_state)

## Override buying criteria
func can_buy() -> bool:
	return (super() and state_machine.current_state == idle_state)
