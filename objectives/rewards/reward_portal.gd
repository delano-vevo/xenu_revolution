class_name RewardPortal
extends Reward
## Rewards the player with a hungry hungry portal :)
func do_reward() -> void:
	print("Here comes the hungry portal raaaaah")
	var portal = LoadResources.HUNGRY_PORTAL_TSCN.instantiate()
	Global.get_main().add_child(portal)
## String representation of the rewards
func desc_str() -> String:
	return "Summon a ravenous roiling portal!"
