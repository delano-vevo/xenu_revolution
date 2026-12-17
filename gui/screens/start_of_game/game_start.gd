class_name GameStart
extends Node2D
## Implements a controller for the start of the game, before Main.tscn is loaded
## at the tree root, incl. the main menu & introductory cutscene

## Child nodes
@export var planet_shot: SubViewportContainer
@export var main_menu: MainMenu

## Kick off the main cutscene on signal from main menu node
func _on_main_menu_start() -> void:
	print("Beginning the main cutscene!")
