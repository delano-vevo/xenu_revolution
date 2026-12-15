class_name HungryPortal
extends Area2D
## Implements a hungry portal that can gobble up your units in exchange for powerful boons

## Child nodes
@export var anim_player: AnimationPlayer

## Initialize
func _ready() -> void:
	# Pass self to main
	Global.get_main().portal = self
	# Get in position
	global_position = Global.get_level().portal_pos
	# Roil
	anim_player.play("roil")
