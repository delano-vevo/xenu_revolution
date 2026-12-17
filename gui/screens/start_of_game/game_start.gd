class_name GameStart
extends Node2D
## Implements a controller for the start of the game, before Main.tscn is loaded
## at the tree root, incl. the main menu & introductory cutscene

## Child nodes
@export var planet_shot: PlanetFromSpace
@export var main_menu: MainMenu
@export var cutscene_timer: Timer
@export var start_timer: Timer
@export var game_start: Control

## Kick off the main cutscene on signal from main menu node
func _on_main_menu_start() -> void:
	planet_shot.cutscene_anim.play("cutscene_start")
	cutscene_timer.start(2.0)

## Start the cutscene after timer delay
func _on_cutscene_timer_timeout() -> void:
	print("Beginning the main cutscene!")
	var cutscene = LoadResources.CUTSCENE_TSCN.instantiate()
	cutscene.cutscene_finished.connect(_on_cutscene_finished)
	game_start.add_child(cutscene)

## Cutscene finish - trigger transition into gameplay!
func _on_cutscene_finished() -> void:
	planet_shot.cutscene_anim.play("cutscene_end")
	start_timer.start(2.0)
func _on_start_timer_timeout() -> void:
	get_tree().change_scene_to_packed(load("res://Main.tscn"))
