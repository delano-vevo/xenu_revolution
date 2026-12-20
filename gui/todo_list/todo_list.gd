class_name TodoList
extends Control
## Implements the to-do list of objectives given to the player

## Child nodes
@export var item_container: VBoxContainer ## Contains the individual items

## Internal variables
@onready var list_items: Array[TodoItem]

## Initialize
func initialize_list(objectives: Array[Objective]) -> void:
	for obj in objectives:
		var new_item: TodoItem = LoadResources.TODO_ITEM_TSCN.instantiate()
		new_item.set_item(obj)
		item_container.add_child(new_item)
		list_items.append(new_item)
		new_item.completed.connect(_on_item_completed)

## Input handler
func _input(_event: InputEvent) -> void:
	if (Input.is_action_just_pressed("toggle_list")):
		visible = !visible

## On item completion, move it to the bottom
func _on_item_completed(item: TodoItem) -> void:
	item_container.move_child(item, item_container.get_children().size())

## Update progress
func update_progress() -> void:
	for item in list_items:
		item.update_progress()
