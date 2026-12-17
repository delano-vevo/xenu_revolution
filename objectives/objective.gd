class_name Objective
extends Node
## Implements an objective w/ a goal and reward for the game's to-do list mechanic

## Signals
signal completed ## Signals to the UI node that the objective is done

## The Reward object that will execute upon successful completion of the task
@export var reward: Reward
## Tracks when this objective has been completed to ensure no duplicate triggers
@onready var complete: bool = false

## Checks whether the objective is completed & returns true or false accordingly
func check_objective() -> bool:
	return false

## Returns the player's progress towards this objective as a percent value [0..1]
func objective_progress() -> float:
	return 0.0

## Returns a string description of this objective
func desc_str() -> String:
	return "This is base class code! This should be overridden and you should NOT be seeing it!"
