class_name ShopItemChurchBase
extends ShopItem

## After the church is purchased, subsequent tiers will decrease Thetan gen cooldown by these amounts
@export var tier_cooldown: Array[float] = [0.0]

func purchased() -> void:
	if (tier == 0):
		# Build the initial church room!
		Global.get_main().change_level(LoadResources.CHURCH_LVL_1)
	else:
		# Apply a bonus
		Global.get_main().apply_cooldown_reduction(tier_cooldown[tier])
	super()

## Get Strings for item name & desc
func item_desc_str() -> String:
	if (tier == 0):
		return "Acquire this parcel of land and build a church to house your followers"
	else:
		return "Your church strengthens the faith, decreasing cooldown on Thetan generating units by %.0f%%" % (tier_cooldown[tier] * 100)
func item_name_str() -> String:
	return "CHURCH"
