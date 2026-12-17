class_name RewardWinCon
extends Reward

func do_reward() -> void:
	Global.get_main().tick_win_conditions()

## Returns a string description of this reward
func desc_str() -> String:
	# TODO: this could be worded less confusingly for sure
	return "Please Lord Xenu and bring the Revolution to fruition!"
