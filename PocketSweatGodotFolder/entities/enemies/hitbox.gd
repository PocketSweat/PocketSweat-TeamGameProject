extends Area2D

func _ready() -> void:
	# Changed from area_entered to body_entered
	body_entered.connect(_on_body_entered)

#allows the enemy to damage the player 
func _on_body_entered(body: Node2D):
	if body.has_method("_takeDamage"):
		body._takeDamage(20)
		
# removes the enemy when it is hit
func _remove():
	print("goeshere")
	queue_free()
	
