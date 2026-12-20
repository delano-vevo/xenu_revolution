class_name Deacon
extends Follower
## Implements a Deacon-type follower who buffs thetan generation amount in all other units

## Gameplay variables
@export var thetan_gen_boost: float = 0.03 ## The amount of Thetan base generation applied to Main by this follower

## Description string
func desc_str() -> String:
	return "Boosts the base Thetan generation of all other followers by %.0f%%" % (thetan_gen_boost * 100)

## On purchase buff
func on_purchase() -> void:
	grab_sfx.play()
	# Apply buff to all other units
	Global.get_main().apply_thetan_buff_percent(thetan_gen_boost)

## Called when the Entity gets fed to the hungry portal
func fed_to_portal() -> void:
	grab_sfx.play()
	# Take back the boost!
	Global.get_main().apply_base_thetan_gen(-thetan_gen_boost)
	super()
