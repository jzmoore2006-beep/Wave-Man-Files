class_name Room
extends StaticBody2D

var player_in_room : bool = false

var can_spawn_enemies : bool = true
var spawned_enemies : bool = false

var current_enemies : Array[Enemy]

@onready var detect_player: Area2D = $"Detect Player"
@onready var timer: Timer = $Timer

func _ready() -> void:
	_check_enemy_count()

func _has_north():
	$Entrance_North._has_door()

func _has_south():
	$Entrance_South._has_door()

func _has_east():
	$Entrance_East._has_door()

func _has_west():
	$Entrance_West._has_door()


func _on_detect_player_body_entered(body: Node2D) -> void:
	if body is Player:
		player_in_room = true
		print (player_in_room)
		
		for child in get_children():
			if child is Enemy_Spawner and can_spawn_enemies == true:
				child._spawn_enemies()
		
		can_spawn_enemies = false
		_check_enemy_count()

func _check_enemy_count():
	for body in detect_player.get_overlapping_bodies():
		current_enemies.append(body)
	
	if current_enemies.is_empty():
		for child in get_children():
			if child is RoomEntrance:
				child._open_door()
	else:
		for child in get_children():
			if child is RoomEntrance:
				child._close_door()
		
		timer.start()

func _delete_self():
	queue_free()

func _on_timer_timeout() -> void:
	current_enemies.clear()
	_check_enemy_count()
