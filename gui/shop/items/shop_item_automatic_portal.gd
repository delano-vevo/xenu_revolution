class_name ShopItemAutoPortal
extends ShopItem
## An upgrade the player can purchase that lets the portal automatically eat any unrecruited followers

## Unlocks after fully upgrading the church
@export var shop_item_east_wing: ShopItemEastWing

## On purchase, apply the automatic portal!
func purchased() -> void:
	Global.get_main().automatic_portal = true
	super()

## Check whether this can be purchased by seeing if the first church tier has been bought
func check_unlocked() -> bool:
	return shop_item_east_wing.tier > 0

## Get Strings for item name & desc
func item_desc_str() -> String:
	return "The hungry portal will now automatically consume any follower you don't recruit!"
func item_name_str() -> String:
	return "HUNGRIER PORTAL"
