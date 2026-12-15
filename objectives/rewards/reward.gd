class_name Reward
extends Node
## Implements a reward that fires when an Objective is completed

## Executed when the attached Objective condition has been met
func do_reward() -> void:
	print("Congratulations!")

## Returns a string description of this reward
func desc_str() -> String:
	return "This is base class code! This should be overridden and you should NOT be seeing it!"
