class_name ShopItemWestWing
extends ShopItem

## After the church is purchased, subsequent tiers will decrease Thetan gen cooldown by these amounts
@export var tier_base_gen: Array[float] = [0.0]

## Reference to the shop item node for the church unlock for check_unlocked
@export var shop_item_church: ShopItemChurchBase

## On purchase
func purchased() -> void:
	if (tier == 0):
		# Build the initial church room!
		Global.get_main().change_level(LoadResources.CHURCH_WEST_WING)
	else:
		# Apply a bonus
		Global.get_main().apply_base_thetan_gen(tier_base_gen[tier])
	super()

## Check whether this can be purchased by seeing if the first church tier has been bought
func check_unlocked() -> bool:
	return shop_item_church.tier > 0

## Get Strings for item name & desc
func item_desc_str() -> String:
	if (tier == 0):
		return "Annex an adjacent building to demolish it and build a new wing for your congregation!"
	else:
		return "The new wing draws more parishioners, increasing base Thetan generation by %.0f" % tier_base_gen[tier]
func item_name_str() -> String:
	return "WEST WING"
