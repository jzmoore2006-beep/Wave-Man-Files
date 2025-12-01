extends Node2D

@onready var deadtimer: Timer = $DeadTimer

var player_dead : bool = false

func _restart_all():
	get_tree().call_group("Rooms", "_delete_self")
	get_tree().call_group("Enemies", "_delete_self")
	get_tree().reload_current_scene()
