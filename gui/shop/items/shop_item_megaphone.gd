class_name ShopItemMegaphone
extends ShopItem

@export var tier_increases: Array[float] ## The increase provided for each tier purchased as percentages (0..1)

func purchased() -> void:
	# Apply the current tier of upgrade
	Global.get_spawner().increase_spawn_frequency(tier_increases[tier])
	super()

## Get Strings for item name & desc
func item_desc_str() -> String:
	return "Increase the frequency of potential followers arriving by %.0f percent" % (tier_increases[tier] * 100)
func item_name_str() -> String:
	return "MEGAPHONE"
