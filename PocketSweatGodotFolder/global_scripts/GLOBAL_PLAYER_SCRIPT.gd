extends Node

# Allows player information to be stored and carried between scenes (eg: current health and max health)
var max_hp : int
var curr_hp : int



# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	#print("HP: ", curr_hp, "/", max_hp) # <--- DEBUG
	
	pass

#  Setter for player health	
func setMaxHP(new_max_hp: int) -> void:
	max_hp = new_max_hp
	
# Setter for current hp
func setCurrHP(new_curr_hp: int) -> void:
	curr_hp = new_curr_hp 
