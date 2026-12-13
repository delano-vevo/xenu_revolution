class_name PurchaseInfo
extends Node2D
## Displays information pertinent to buying a parent Entity
## Must be added to the scene as a DIRECT CHILD of an Entity

## Constants
const MOUSE_OVER_OFFSET: Vector2 = Vector2(0,-16) ## Offset applied to the node when moused over
const FADE_DURATION: float = 0.25 ## The time, in seconds, of the fade in/out effect

## Child nodes
@export var cost_label: Label ## Displays the thetan cost of the unit

## Internal variables
@onready var start_pos: Vector2

## Initialize
func _ready() -> void:
	# Set initial graphics
	modulate.a = 0.0
	cost_label.set_text("%.0f" % get_parent().thetan_cost)
	# Connect mouse signals from handler in parent
	get_parent().mouse_area.mouse_entered.connect(_on_mouse_entered)
	get_parent().mouse_area.mouse_exited.connect(_on_mouse_exited)
	# Capture starting position
	start_pos = position

## Mouse handling - linked to MouseArea signals in _ready
# TODO: this will almost certainly break at some point on idle timeout
func _on_mouse_entered() -> void:
	if (get_parent().can_buy()): # Only display when purchaseable
		var mod_tween: Tween = get_tree().create_tween()
		mod_tween.set_parallel()
		mod_tween.tween_property(self, "modulate:a", 1.0, FADE_DURATION)
		mod_tween.tween_property(self, "position", start_pos + MOUSE_OVER_OFFSET, FADE_DURATION)

func _on_mouse_exited() -> void:
	if (get_parent().can_buy()):
		var mod_tween: Tween = get_tree().create_tween()
		mod_tween.set_parallel()
		mod_tween.tween_property(self, "modulate:a", 0.0, FADE_DURATION)
		mod_tween.tween_property(self, "position", start_pos, FADE_DURATION)
