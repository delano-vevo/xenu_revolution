class_name State
extends Node
## Implements a state in a finite state machine

# Called from handling FSM
# Contains pointer to parent entity for manipulation in-game
# Returns a new State if a condition is met to trigger a state change;
# otherwise will return null
func process(_delta: float, _parent: Entity) -> State:
	return null
func physics_process(_delta: float, _parent: Entity) -> State:
	return null

# Executed on state enter & exit
func state_entered(_parent: Entity) -> void:
	pass
func state_exited(_parent: Entity) -> void:
	pass

# Determine whether this is the current state
func is_current_state() -> bool:
	return get_parent().current_state == self
