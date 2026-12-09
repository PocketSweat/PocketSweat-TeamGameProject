extends Control

@export var fullHeart: Texture2D
@export var emptyHeart: Texture2D

@onready var heartsContainer: HBoxContainer = $HBoxContainer

func updateHearts(currentHealth: int) -> void:
	var hearts = heartsContainer.get_children()
	for i in range(hearts.size()):
		if i < currentHealth:
			hearts[i].texture = fullHeart
		else:
			hearts[i].texture = emptyHeart
