class_name RewardMoreFollowers
extends Reward

@export var buff_amt: float ## The amount (percentage) that the follower spawn rate will be buffed (0..1)

func do_reward() -> void:
	Global.get_spawner().increase_spawn_frequency(buff_amt)

## Returns a string description of this reward
func desc_str() -> String:
	# TODO: this could be worded less confusingly for sure
	return "New recruits will spawn %.0f%% more often" % (buff_amt * 100)
