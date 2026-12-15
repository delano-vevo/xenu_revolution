class_name TodoItem
extends Control
## Implements a single item on the player's to-do list

## Child nodes
@export var item_desc: Label
@export var progress: TextureProgressBar

## Internal variables
@onready var objective: Objective

## Set up this item with a provided Objective
func set_item(obj: Objective) -> void:
	objective = obj
	item_desc.set_text(obj.desc_str() + " : " + obj.reward.desc_str())
	update_progress()

## Update this task's progress
func update_progress() -> void:
	print(str(objective.objective_progress()))
	progress.value = objective.objective_progress() * 100
