class_name RewardPercentBuff
extends Reward
## A reward that applies a percentage increase to all thetan gen

@export var buff_amount: float ## The percentage bonus (0...1)

func do_reward() -> void:
	print("Percentage buff!")

## Returns a string description of this reward
func desc_str() -> String:
	return "Gain a %.0f percent buff to Thetan generation" % buff_amount
