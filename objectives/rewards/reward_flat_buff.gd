class_name RewardFlatBuff
extends Reward
## A reward that applies a flat increase to all thetan gen

@export var buff_amount: float ## The bonus to base Thetan gen

func do_reward() -> void:
	Global.get_main().apply_base_thetan_gen(buff_amount)

## Returns a string description of this reward
func desc_str() -> String:
	return "Gain +%.0f base Thetan generation" % buff_amount
