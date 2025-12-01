extends CanvasLayer

const SHIELD_ROW_SIZE = 8
const SHIELD_OFFSET = 16

@onready var SHIELD: Sprite2D = $Shield
@onready var player : Player = $"/root/Game/Player"

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	for i in player.health:
		var new_shield = Sprite2D.new()
		new_shield.texture = SHIELD.texture
		new_shield.hframes = SHIELD.hframes
		SHIELD.add_child(new_shield)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	for shield in SHIELD.get_children():
		var index = shield.get_index()
		var x =(index % SHIELD_ROW_SIZE) * SHIELD_OFFSET
		var y = (index / SHIELD_ROW_SIZE) * SHIELD_OFFSET
		shield.position = Vector2(x, y)
		
		var last_shield = floor(player.health)
		if index > last_shield:
			shield.frame = 0
		if index == last_shield:
			shield.frame = (player.health - last_shield) * 4
		if index < last_shield:
			shield.frame = 4
