class_name ObjectiveThetanCount
extends Objective
## Implements a type of objective where the success condition is determined by accumulated Thetans

## The target number of Thetans for this objective
@export var targ_thetan_count: float

## Checks whether the objective is completed & returns true or false accordingly
func check_objective() -> bool:
	complete = Global.get_main().thetans >= targ_thetan_count
	if (complete):
		reward.do_reward()
	return complete

## Applies the reward for completing this objective
func objective_progress() -> float:
	return Global.get_main().thetans / targ_thetan_count
