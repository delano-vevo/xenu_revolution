class_name RewardSpeedControls
extends Reward
func do_reward() -> void:
	Global.get_main().unlock_speed_controls()
## Returns a string description of this reward
func desc_str() -> String:
	return "Gain dominion over the very flow of time!"
