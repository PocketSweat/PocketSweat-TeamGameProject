extends Node

# Stores information on the game settings that can be transfered between scenes (eg: game volume)

# Called when the node enters the scene tree for the first time.


# CONTROLS SETTINGS----------------------------------------

#	MOVEMENT
var move_up : Key = KEY_W
var move_left : Key = KEY_A
var move_down : Key = KEY_S
var move_right : Key = KEY_D

func getMoveUpKey() -> Key: return move_up
func getMoveLeftKey() -> Key: return move_left
func getMoveDownKey() -> Key: return move_down
func getMoveRightKey() -> Key: return move_right

func setMoveUpKey(key: Key) -> void: move_up = key
func setMoveLeftKey(key: Key) -> void: move_left = key
func setMoveDownKey(key: Key) -> void: move_down = key
func setMoveRightKey(key: Key) -> void: move_right = key


func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
