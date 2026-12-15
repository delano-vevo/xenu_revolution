extends Node
## Preloads all resources in a singleton to frontload slowdown and prevent stuttering in the web build

const THETAN_TSCN: PackedScene = preload("res://gui/gameplay/thetans/Thetan.tscn")
const THETAN_TIMER_TSCN: PackedScene = preload("res://entities/components/ThetanTimer.tscn")
const HUNGRY_PORTAL_TSCN: PackedScene = preload("res://portal/HungryPortal.tscn")
# Entity types
const FOLLOWER_TSCN: PackedScene = preload("res://entities/follower/Follower.tscn")
const SIGNGUY_TSCN: PackedScene = preload("res://entities/sign_guy/SignGuy.tscn")
const DEACON_TSCN: PackedScene = preload("res://entities/deacon/Deacon.tscn")
# Objectives
const OBJECTIVES: Array[Script] = [
	
]
# UI nodes
const TODO_ITEM_TSCN: PackedScene = preload("res://gui/todo_list/TodoItem.tscn")
