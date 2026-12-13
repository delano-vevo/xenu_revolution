class_name BuyPrompt
extends Node2D
## Implements a simple prompt that highlights purchaseable units (added as a child of Entity)

## Child nodes
@export var anim_player: AnimationPlayer

## Show & hide
func show_prompt() -> void:
	visible = true
	anim_player.play("prompt")
func hide_prompt() -> void:
	visible = false
	anim_player.play("RESET")
