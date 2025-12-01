class_name RoomEntrance
extends Node2D

@onready var door = $Door
@onready var door_shut = get_node("Door/Door_Shut")
@onready var barrier = get_node("Barrier")
@onready var player_spawn = $PlayerSpawn
@onready var room_scene: Room = $".."

@onready var camera = $"/root/Game/Camera2D"

@onready var door_shut_collision_shape: CollisionShape2D = $Door/Door_Shut/CollisionShape2D

func _has_door():
	$Door.visible = true
	$Barrier.queue_free()

func _open_door():
	door_shut.visible = false
	door_shut_collision_shape.disabled = true

func _close_door():
	door_shut.visible = true
	door_shut_collision_shape.disabled = false

func _on_exit_trigger_body_entered(body: Node2D) -> void:
	if body is Player:
		if room_scene.player_in_room == true:
			room_scene.player_in_room = false
			print (room_scene.player_in_room)
		else:
			body.global_position = $PlayerSpawn.global_position
			camera.global_position = room_scene.global_position
