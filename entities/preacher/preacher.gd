class_name Preacher
extends Entity
## The player surrogate character - a preacher bringing the good word of Xenu to the world

## Initialize
func _ready() -> void:
	anim_player.play("preach")
	bought = true # The player starts out with this unit
	super()
