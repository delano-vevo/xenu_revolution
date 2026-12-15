class_name Boon
extends Resource
## Implements a boon that can be granted to the player through toil and sacrifice

## Apply the boon to the game
func do_boon() -> void:
	# Behavior implemented in child Boon types
	pass

## Gets a String description of this Boon's effect
func desc_str() -> String:
	return "This is base class code! This should not be showing up in the game!"
