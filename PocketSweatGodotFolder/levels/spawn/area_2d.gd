extends Area2D

func _ready() -> void:
	# Changed from area_entered to body_entered
	body_entered.connect(_on_body_entered)

func _on_body_entered(body: Node2D):
	if body.has_method("_takeDamage"):
		body._takeDamage(10)
		
func _remove():
	print("goeshere")
	queue_free()
	
