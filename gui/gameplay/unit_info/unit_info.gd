class_name UnitInfo
extends Control
## Displays detailed information about a specific unit on mouse-over

## Child nodes
@export var info_label: Label ## The Label where the actual unit info is displayed
@export var cost_label: Label ## The Label that displays the cost of this unit

# TODO: use tweens to make more animated transitions once this is up and running?
## Show the elaborated description for a specified unit
func show_unit(unit: Entity) -> void:
	info_label.set_text(unit.desc_str())
	cost_label.set_text("%.0f" % Global.get_main().get_discounted_price(unit.thetan_cost, unit.unit_type))
	visible = true

## Hide the panel
func hide_panel() -> void:
	visible = false
