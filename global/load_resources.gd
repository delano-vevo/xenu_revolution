extends Node
## Preloads all resources in a singleton to frontload slowdown and prevent stuttering in the web build

const GRAB_SOUND: AudioStream = preload("res://sounds/grab_release.wav")
const CUTSCENE_TSCN: PackedScene = preload("res://gui/screens/start_of_game/IntroCutscene.tscn")
const THETAN_TSCN: PackedScene = preload("res://gui/gameplay/thetans/Thetan.tscn")
const THETAN_TIMER_TSCN: PackedScene = preload("res://entities/components/ThetanTimer.tscn")
const HUNGRY_PORTAL_TSCN: PackedScene = preload("res://portal/HungryPortal.tscn")
const CAR_TSCN: PackedScene = preload("res://levels/Car.tscn")
const SPAWN_TIMER_TSCN: PackedScene = preload("res://control/spawners/SpawnTimer.tscn")
# Entity types
const FOLLOWER_TYPES: Dictionary[Enum.UnitType, PackedScene] = {
	Enum.UnitType.FOLLOWER: preload("res://entities/follower/Follower.tscn"),
	Enum.UnitType.SIGNBEARER: preload("res://entities/sign_guy/SignGuy.tscn"),
	Enum.UnitType.DEACON: preload("res://entities/deacon/Deacon.tscn"),
	Enum.UnitType.ACOLYTE: preload("res://entities/acolyte/Acolyte.tscn"),
}
const PEDESTRIAN_TSCN: PackedScene = preload("res://entities/pedestrian/Pedestrian.tscn")
# Entity icons
const FOLLOWER_ICONS: Dictionary[Enum.UnitType, Texture2D] = {
	Enum.UnitType.FOLLOWER: preload("res://entities/assets/icons/follower_icon.png"),
	Enum.UnitType.SIGNBEARER: preload("res://entities/assets/icons/sign_guy_icon.png"),
	Enum.UnitType.DEACON: preload("res://entities/assets/icons/deacon_icon.png"),
	Enum.UnitType.ACOLYTE: preload("res://entities/assets/icons/acolyte_icon.png"),
}
# Objectives
const OBJECTIVES: Array[Script] = [
	
]
# UI nodes
const TODO_ITEM_TSCN: PackedScene = preload("res://gui/todo_list/TodoItem.tscn")
const BOON_SELECT_TSCN: PackedScene = preload("res://gui/boons/BoonSelect.tscn")
const BOON_OPTION_TSCN: PackedScene = preload("res://gui/boons/BoonOption.tscn")
# Levels
const CHURCH_LVL_1: PackedScene = preload("res://levels/ChurchLvl1.tscn")
const CHURCH_WEST_WING: PackedScene = preload("res://levels/ChurchWestWing.tscn")
const CHURCH_EAST_WING: PackedScene = preload("res://levels/ChurchEastWing.tscn")
# Boons
const BOONS: Dictionary[Enum.BoonType, Resource] = {
	Enum.BoonType.FOLLOWERS: preload("res://boons/boon_followers.gd"),
	Enum.BoonType.COOLDOWN: preload("res://boons/boon_cooldown.gd"),
	Enum.BoonType.BASE_GEN: preload("res://boons/boon_base_gen.gd"),
}
# Shop
const EMPTY_TIER_PIP: Texture2D = preload("res://gui/assets/shop/tier_pip_empty.png")
const FULL_TIER_PIP: Texture2D = preload("res://gui/assets/shop/tier_pip_full.png")
