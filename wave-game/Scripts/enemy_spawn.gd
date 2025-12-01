class_name Enemy_Spawner
extends Node2D

@onready var room_scene: Room = $".."

var enemy_list : Array = [preload("res://Scenes/enemy_ball.tscn")]

func _ready() -> void:
	pass

func _spawn_enemies():
	var enemy : Enemy = enemy_list.pick_random().instantiate()
	get_tree().root.add_child.call_deferred(enemy)
	room_scene.current_enemies.append(enemy)
	enemy.global_position = self.global_position
