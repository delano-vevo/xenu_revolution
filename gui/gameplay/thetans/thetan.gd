class_name Thetan
extends Sprite2D
## A simple VFX node that displays a Thetan physically moving towards the counter from an Entity

## Constants
const UI_TARG: Vector2 = Vector2(160, 20) ## The movement target for the Thetans - will need manually updated if the UI element moves!

## Initialize
func _ready() -> void:
	# Use Tweens to make a simple animation for the Thetan
	# Tween in visibility
	var mod_tween := get_tree().create_tween()
	mod_tween.tween_property(self, "modulate:a", 1.0, 0.3)
	# Tween position to the UI element position
	var move_tween := get_tree().create_tween()
	move_tween.tween_property(self, "global_position", global_position - Vector2(0,12), 0.5)
	move_tween.tween_property(self, "global_position", UI_TARG, 0.3)
	move_tween.tween_callback(self.queue_free) # Delete the thetan once the effect is done
