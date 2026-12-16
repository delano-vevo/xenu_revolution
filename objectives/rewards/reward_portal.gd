class_name RewardPortal
extends Reward

## Rewards the player with a hungry hungry portal :)
func do_reward() -> void:
	var portal = LoadResources.HUNGRY_PORTAL_TSCN.instantiate()
	Global.get_main().add_child(portal)
	portal.boon.connect(Global.get_main()._on_portal_boon)
	portal.eat.connect(Global.get_main()._on_portal_eat)

## String representation of the rewards
func desc_str() -> String:
	return "Summon a ravenous roiling portal with potent powers!"
