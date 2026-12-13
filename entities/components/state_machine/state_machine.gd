class_name StateMachine
extends Node
## Implements a Markov chain state machine for use with Entities

# Starting state set in editor
@export var current_state: State
# Maintain pointer to parent node for manipulating within state code
@export var parent: Entity

# Initialization function called in _ready() from parent entity
func init() -> void:
	# Call state_entered initialization code for the starting state
	current_state.state_entered(parent)

# Change to a new active state
func change_state(new_state: State) -> void:
	current_state.state_exited(parent)
	current_state = new_state
	current_state.state_entered(parent)

# Propogate update & fixed update calls to the currently active state
func _process(delta: float) -> void:
	var state_result: State = current_state.process(delta, parent)
	if (state_result):
		change_state(state_result)
	
func _physics_process(delta: float) -> void:
	var state_result: State = current_state.physics_process(delta, parent)
	if (state_result):
		change_state(state_result)
