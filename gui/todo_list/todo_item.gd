class_name TodoItem
extends Control
## Implements a single item on the player's to-do list

## Signals
signal completed(item: TodoItem) ## Signals to the controller that this item is done and should be moved to the bottom

## Child nodes
@export var item_desc: RichTextLabel
@export var progress: TextureProgressBar

## Internal variables
@onready var objective: Objective

## Set up this item with a provided Objective
func set_item(obj: Objective) -> void:
	objective = obj
	item_desc.set_text(obj.desc_str() + " : " + obj.reward.desc_str())
	objective.completed.connect(_on_objective_completed)
	update_progress()

## Called on completed signal from assigned Objective
func _on_objective_completed() -> void:
	# Strike out the objective from the list
	item_desc.set_text("[color=#202e37][s]" + item_desc.get_text() + "[/s][/color]")
	# Signal to the controller
	completed.emit(self)

## Update this task's progress
func update_progress() -> void:
	progress.value = objective.objective_progress() * 100
