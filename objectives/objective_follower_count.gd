class_name ObjectiveFollowerCount
extends Objective
## Implements a type of objective where the success condition is to accrue a certain number of followers

## The number of followers necessary to trigger a success
@export var targ_follower_count: int

## Checks whether the objective is completed & returns true or false accordingly
func check_objective() -> bool:
	complete = Global.get_main().get_follower_count() >= targ_follower_count
	if (complete):
		reward.do_reward()
		completed.emit()
	return complete

## Applies the reward for completing this objective
func objective_progress() -> float:
	return float(Global.get_main().get_follower_count()) / float(targ_follower_count)

## Returns a string description of this reward
func desc_str() -> String:
	return "Accumulate %d total followers" % targ_follower_count
