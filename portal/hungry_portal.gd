class_name HungryPortal
extends Area2D
## Implements a hungry portal that can gobble up your units in exchange for powerful boons

## Signals
signal boon ## Emitted when the portal has been satisfied and deems the player worthy of a new boon
signal eat ## Emitted when the portal feeds

## Child nodes
@export var anim_player: AnimationPlayer
@export var unit_sprite: Sprite2D
@export var icon_anim: AnimationPlayer
@export var icon_frame: Sprite2D
@export var sac_wait: Timer
@export var sac_progress: ProgressBar

## Gameplay variables
@onready var sacrifices_remaining: int = 3 ## The number of required sacrifices per boon
@onready var next_sacrifice_type: Enum.UnitType ## The next type of sacrifice the portal demands
@export var sac_wait_time: float = 4.0 ## The time, in seconds, between sacrifices requested by the portal
@export var sac_per_tier: int = 4
@onready var disabled: bool = false

## Initialize
func _ready() -> void:
	# Pass self to main
	Global.get_main().portal = self
	# Get in position
	global_position = Global.get_level().portal_pos
	# Roil
	anim_player.play("roil")
	# Request the first sacrifice
	sac_wait.start(sac_wait_time)
	icon_anim.play("icon")

## Called when the portal eats a follower and indicates success/fail based on validity of unit type
func eat_unit(unit: Entity) -> bool:
	# Check if this is the right type
	if (can_eat(unit)):
		icon_frame.visible = false
		sac_wait.start(sac_wait_time)
		do_eat_unit()
		return true
	# Wrong type of unit!
	else:
		return false

## Allows the portal to eat units of any type regardless of the current need
func do_eat_unit() -> void:
	if (disabled):
		return
	sacrifices_remaining -= 1
	eat.emit()
	if (sacrifices_remaining <= 0): # This should never be <0 but it can't hurt to be careful
		sacrifices_remaining = sac_per_tier
		sac_per_tier += 1 # TODO: is this simple integer scaling enough?
		boon.emit()
	# Update the progress bar & indicate success
	sac_progress.value = 100 - ((float(sacrifices_remaining)/float(sac_per_tier)) * 100)

## Checks whether the given unit can be eaten
func can_eat(unit: Entity) -> bool:
	return (unit.unit_type == next_sacrifice_type and icon_frame.visible)

## Randomize the demanded unit type based on available units in UnitSpawner RNG
func randomize_next_sacrifice() -> void:
	# Get a random int based on the size of the spawn_tscn array and cast it as an Enum value for UnitType
	# TODO: weight this by the spawn weights also?
	next_sacrifice_type = randi_range(0, Global.get_spawner().spawn_weights.size()-1) as Enum.UnitType
	# Update the graphics for the unit type indicator
	unit_sprite.set_texture(LoadResources.FOLLOWER_ICONS[next_sacrifice_type])
	icon_frame.visible = true

## On timer timeout, demand another sacrifice
func _on_sac_wait_timeout() -> void:
	randomize_next_sacrifice()
