class_name ObjectiveSacrifice
extends Objective

@export var targ_sac_count: int ## The number of followers that must be sacrificed to complete this objective

## Checks whether the objective is completed & returns true or false accordingly
func check_objective() -> bool:
	complete = Global.get_main().num_sacrifices >= targ_sac_count
	if (complete):
		reward.do_reward()
		completed.emit()
	return complete

## Applies the reward for completing this objective
func objective_progress() -> float:
	return float(Global.get_main().num_sacrifices) / float(targ_sac_count)

## Returns a string description of this reward
func desc_str() -> String:
	return "Feed %d followers to the ravenous portal" % targ_sac_count
