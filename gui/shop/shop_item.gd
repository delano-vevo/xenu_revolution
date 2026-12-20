class_name ShopItem
extends Control
## Implements an item panel for a purchaseable item in the Xenu shop

## Signals
signal bought

## Child nodes
@export var item_name: Label
@export var item_desc: Label
@export var cost_label: Label
@export var tier_pips: HBoxContainer
@export var cost: HBoxContainer

## Gameplay variables
@onready var tier: int = 0 ## Items may have multiple tiers to purchase
@export var max_tier: int = 1
@export var prices: Array[float] ## Prices for each tier of this upgrade

## Initialize
func _ready() -> void:
	update_item_labels()
	# Add tier pips
	for pip in range(max_tier):
		var new_pip = TextureRect.new()
		new_pip.set_texture(LoadResources.EMPTY_TIER_PIP)
		tier_pips.add_child(new_pip)

## On purchase - define specific behaviors in children
func purchased() -> void:
	# Deduct the money
	Global.get_main().thetans -= prices[tier]
	Global.get_main().update_thetan_counter()
	# Increment the item's tier
	if (tier < max_tier):
		tier += 1
	# Update the tier pips
	for i in range(tier):
		tier_pips.get_child(i).set_texture(LoadResources.FULL_TIER_PIP)
	# Update the UI elements
	update_item_labels()

## Updates item name & desc labels
func update_item_labels() -> void:
	if (tier < max_tier):
		cost_label.set_text("%.0f" % prices[tier])
		# Set name & desc only if unlock conditions met
		if (check_unlocked()):
			item_name.set_text(item_name_str())
			item_desc.set_text(item_desc_str())
		else:
			item_name.set_text("????????")
			item_desc.set_text(Global.LOCKED_STRING)
	else:
		# Upgrade is maxed out!
		cost.visible = false
		item_desc.set_text("Item has been upgraded to maximum!")

## Checks whether the prerequisites for buying this item have been met
# Override this in child objects to actually define this behavior where applicable
func check_unlocked() -> bool:
	return true

## Check for purchase input and buy this if detected
func _on_gui_input(event: InputEvent) -> void:
	if (tier < max_tier): # Check tier in an outer 'if' to prevent a crash
		if (event.is_action_pressed("buy_item") and Global.get_main().thetans >= prices[tier] and check_unlocked()):
			purchased()
			bought.emit()

## Get Strings for item name & desc - override in child types
func item_desc_str() -> String:
	return "Base class code! You should not be seeing this"
func item_name_str() -> String:
	return "ERROR"
