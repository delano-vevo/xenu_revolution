class_name Preacher
extends Entity
## The player surrogate character - a preacher bringing the good word of Xenu to the world

## Initialize
func _ready() -> void:
	anim_player.play("preach")
	super()
