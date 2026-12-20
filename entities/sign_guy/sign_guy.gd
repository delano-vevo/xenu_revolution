class_name SignGuy
extends Follower
## Implements a basic unit type that provides a passive speed buff to other units

## Gameplay variables
@export var cooldown_reduction: float = 0.02 ## A percentage (0-1 bounded) by which this unit speeds up other timers

## Description string
func desc_str() -> String:
	return "Reduces all cooldowns on Thetan generation by %.0f percent" % (cooldown_reduction * 100)

## Apply buff on purchase
func on_purchase() -> void:
	grab_sfx.play()
	Global.get_main().apply_cooldown_reduction(cooldown_reduction)

## Called when the Entity gets fed to the hungry portal
func fed_to_portal() -> void:
	grab_sfx.play()
	# Take back the cooldown reduction
	Global.get_main().apply_cooldown_reduction(-cooldown_reduction)
	super()
