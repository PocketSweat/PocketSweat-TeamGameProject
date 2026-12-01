extends CharacterBody2D

#NODES
@onready var test_anim_sprite: AnimatedSprite2D = $test_anim_sprite



#CONSTS
const SPEED = 300.0
const JUMP_VELOCITY = -400.0

#STRINGS
var sprite_dir : String


func _ready() -> void:
	sprite_dir = "idle_R"
	update_sprite()


func _physics_process(delta: float) -> void:
	# Handle jump.
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var directionX := Input.get_axis("ui_left", "ui_right")
	var directionY := Input.get_axis("ui_up", "ui_down")
	if directionX or directionY:
		velocity.x = directionX * SPEED
		velocity.y = directionY * SPEED
			
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		velocity.y = move_toward(velocity.y, 0, SPEED)
	

	move_and_slide()
	update_sprite()
	
func update_sprite() -> void:
	if (Input.is_action_pressed("ui_up")):
		sprite_dir = "walk_U"
	elif (Input.is_action_pressed("ui_down")):
		sprite_dir = "walk_D"
	elif (Input.is_action_pressed("ui_left")):
		sprite_dir = "walk_L"
	elif (Input.is_action_pressed("ui_right")):
		sprite_dir = "walk_R"
	else:
		match sprite_dir:
			"walk_L" : sprite_dir = "idle_L"
			"walk_R" : sprite_dir = "idle_R"
			"walk_U" : sprite_dir = "idle_U"
			"walk_D" : sprite_dir = "idle_D"
			
	match sprite_dir:
		"walk_L": test_anim_sprite.play("walk_L")
		"walk_R": test_anim_sprite.play("walk_R")
		"walk_U": test_anim_sprite.play("walk_U")
		"walk_D": test_anim_sprite.play("walk_D")
		"idle_L": test_anim_sprite.play("idle_L")
		"idle_R": test_anim_sprite.play("idle_R")
		"idle_U": test_anim_sprite.play("idle_U")
		"idle_D": test_anim_sprite.play("idle_D")
