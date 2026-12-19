class_name ResetOptions
extends HBoxContainer
## Implements the back to menu/reset run buttons

@export var retry: Button
@export var menu: Button

func set_active() -> void:
	retry.disabled = false
	menu.disabled = false

func _on_retry_pressed() -> void:
	if (visible):
		get_tree().reload_current_scene()

func _on_main_menu_pressed() -> void:
	if (visible):
		get_tree().change_scene_to_packed(Global.get_main().GAME_START_TSCN)
