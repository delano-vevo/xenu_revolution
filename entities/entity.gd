class_name Entity
extends Node2D
## Implements basic functionality & properties for all entity types

## Signals
@warning_ignore("unused_signal") # Warning suppressed, as this is called from child nodes
signal thetans_gained(amount: float, entity: Entity) ## Signalled when the Entity generates Thetans
signal entity_added ## Called when this Entity joins the player's followers
signal entity_removed ## Called when this Entity gets destroyed

## Child nodes
@export var anim_player: AnimationPlayer
@export var mouse_area: MouseArea ## Used for mouse input detection; leave null to keep it from getting clicked
@export var state_machine: StateMachine
@export var sprite: Sprite2D
@export var purchase_info: PurchaseInfo

## Gameplay variables
@export var thetan_cost: float = -1.0 ## The cost to purchase this follower; -1 will be unpurchaseable
@onready var bought: bool = false ## Tracks whether the player has yet purchased this follower
@onready var targ_pos: Vector2 ## Tracks target position for walking/pathfinding in Entities
@export var walk_speed: float = 75.0 ## The speed at which the Entity moves across the screen
@export var unit_type: Enum.UnitType ## The type of unit this Entity implements, as defined in Enum.UnitType

## Initialize
func _ready() -> void:
	# Hook up mouse click signal to handler
	mouse_area.clicked.connect(_on_mouse_area_clicked)

## Handle mouse input for buying the unit
func _on_mouse_area_clicked() -> void:
	if (can_buy()):
		var real_cost: float = Global.get_main().get_discounted_price(thetan_cost, unit_type)
		if (Global.get_main().thetans >= real_cost):
			# Deduct cost and purchase unit
			Global.get_main().thetans -= real_cost
			Global.get_main().update_thetan_counter()
			bought = true
			# Run on_purchase code
			on_purchase()
			# Increment counters in Global
			Global.num_purchased[unit_type] += 1
			# Update the tracker for entity count
			entity_added.emit()
	# Call generic clicked code for other states
	else:
		on_click()

## Generic on_click function - override in children
func on_click() -> void:
	pass

## Called when purchased to apply various buffs
# Behavior defined in children
func on_purchase() -> void:
	pass

## Criteria for purchasing this unit; can be specialized in children
func can_buy() -> bool:
	return !bought

## Helper function for thetan FX - accounts for sprite offset
func thetan_position() -> Vector2:
	return global_position + sprite.offset

## Returns a String w/ a verbose description of this unit's abilities
func desc_str() -> String:
	return "ERROR: This a base method that should be overridden IN EVERY CASE!"

## Called when the Entity gets fed to the hungry portal
func fed_to_portal() -> void:
	entity_removed.emit()
	queue_free()
