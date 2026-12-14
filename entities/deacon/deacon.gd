class_name Deacon
extends Follower
## Implements a Deacon-type follower who buffs thetan generation amount in all other units

## Gameplay variables
@export var thetan_gen_boost: float = 1.0 ## The amount of Thetan base generation applied to Main by this follower

## Description string
func desc_str() -> String:
	return "Boosts the base Thetan generation of all other followers by %.0f" % thetan_gen_boost
