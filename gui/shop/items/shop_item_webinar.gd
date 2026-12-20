class_name ShopItemWebinar
extends ShopItem
## Implements a Webinar item in the shop, allowing the player to convert Thetans into (virtual) followers

@onready var price_up: float = 1.4 ## The multiplicative factor by which price increases every time this is bought

# No need for tier pips on indefinitely upgraded items
func _ready() -> void:
	tier_pips.visible = false
	update_item_labels()

func purchased() -> void:
	# Apply the current tier of upgrade
	Global.get_main().webinar_followers += 1
	Global.get_main()._on_entity_added()
	# Deduct the money
	Global.get_main().thetans -= prices[0]
	Global.get_main().update_thetan_counter()
	# Increase the price indefinitely
	prices[0] *= price_up
	# Update the UI elements
	update_item_labels()

## Get Strings for item name & desc
func item_desc_str() -> String:
	return "Host a Webinar online to gain +1 to your follower count thanks to the World Wide Web"
func item_name_str() -> String:
	return "WEBINAR"
