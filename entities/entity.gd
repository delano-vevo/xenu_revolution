class_name Entity
extends Node2D
## Implements basic functionality & properties for all entity types

## Signals
@warning_ignore("unused_signal") # Warning suppressed, as this is called from child nodes
signal thetans_gained(amount: float, entity: Entity) ## Signalled when the Entity generates Thetans

## Child nodes
@export var anim_player: AnimationPlayer
@export var mouse_area: MouseArea ## Used for mouse input detection; leave null to keep it from getting clicked

## Gameplay variables
@export var thetan_cost: float = -1.0 ## The cost to purchase this follower; -1 will be unpurchaseable
@onready var bought: bool = false ## Tracks whether the player has yet purchased this follower

## Initialize
func _ready() -> void:
	pass # Placeholder for now so I don't forget to put super() in child classes
