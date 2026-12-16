class_name ShopItemEastWing
extends ShopItem

## After the church is purchased, subsequent tiers will decrease Thetan gen cooldown by these amounts
@export var tier_percent_buff: Array[float] = [0.0]

## Reference to the shop item node for the church unlock for check_unlocked
@export var shop_item_west_wing: ShopItemWestWing

## On purchase
func purchased() -> void:
	if (tier == 0):
		# Build the initial church room!
		Global.get_main().change_level(LoadResources.CHURCH_EAST_WING)
	else:
		# Apply a bonus
		Global.get_main().apply_thetan_buff_percent(tier_percent_buff[tier])
	super()

## Check whether this can be purchased by seeing if the first church tier has been bought
func check_unlocked() -> bool:
	return shop_item_west_wing.tier > 0

## Get Strings for item name & desc
func item_desc_str() -> String:
	if (tier == 0):
		return "Annex an adjacent building to demolish it and build a new wing for your congregation!"
	else:
		return "The new wing greatly pleases Lord Xenu, buffing all Thetan production by %.0f%%" % (tier_percent_buff[tier] * 100)
func item_name_str() -> String:
	return "EAST WING"
