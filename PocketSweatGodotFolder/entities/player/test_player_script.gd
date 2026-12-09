extends CharacterBody2D

# EXPORT VARIABLES

# movement
@export var SPEED: float = 300.0
@export var DASH_SPEED: float = 10.0
@export var DASH_LENGTH: float = 10.0
@export var DASH_COOLDOWN: float = 10.0

# stats
@export var MAX_HP:int = 100
@export var MAX_STAMINA:float = 100

# LOCAL VARIABLES

# dash
var speed_multiplier: float
var dash_lock: bool

# stamina
var stamina = MAX_STAMINA
var is_ready:bool = true;

# nodes
@onready var test_anim_sprite: AnimatedSprite2D = $test_anim_sprite
@onready var attack_shape: CollisionShape2D = $AttackArea/CollisionShape2D
@onready var hud=$"../CanvasLayer/Control/VBoxContainer/hud"



#CONSTS
#Zconst SPEED = 300.0
var numHearts=0

#STRINGS
@onready var stamina_inc_wait = $stamina_inc_wait
@onready var stamina_bar = $"../CanvasLayer/Control/VBoxContainer/MarginContainer/stamina_bar"

# strings
var sprite_dir : String

#VARIABLES
var knockback_velocity: Vector2 = Vector2.ZERO



# FUNCTIONS

func _ready() -> void:
	# Dash setup
	speed_multiplier = 1.0
	dash_lock = false
	
	# initilize sprite
	sprite_dir = "idle_R"
	
	
	_update_sprite()
	
	# temp, initilise player stats
	GlobalPlayerScript.setMaxHP(MAX_HP)
	GlobalPlayerScript.setCurrHP(MAX_HP)
	numHearts=GlobalPlayerScript.curr_hp/20
	stamina_bar.value = MAX_STAMINA



func _physics_process(delta: float) -> void:
	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var directionX := Input.get_axis("move_left", "move_right")
	var directionY := Input.get_axis("move_up", "move_down")
	
		
	if Input.is_key_pressed(KEY_Z):
		_attack()
	
		

	# repeatedly update stamina bar
	stamina_bar.value = stamina
	
	# stamina will only begin regenerating after a given wait time
	# wait time is determined by stamina_inc_wait
	if stamina < 100 and is_ready:
		stamina += 0.25
	
	print("stamina ", stamina)
	
	# only dash if enough stamina
	if Input.is_action_just_pressed("dash") and !dash_lock and stamina >= 25:
		_dash()
		stamina -= 25;
		is_ready = false;
		stamina_inc_wait.start()
	
	if directionX or directionY:
		velocity.x = (directionX * SPEED) * speed_multiplier
		velocity.y = (directionY * SPEED) * speed_multiplier
		
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		velocity.y = move_toward(velocity.y, 0, SPEED)
		
		
	velocity += knockback_velocity
	knockback_velocity = knockback_velocity.move_toward(Vector2.ZERO, 1000 * delta)

	move_and_slide()
	_update_sprite()



#attack function
func _attack():
	print("goeshere")

	attack_shape.disabled=false
	await get_tree().create_timer(0.16).timeout
	attack_shape.disabled=true

	
# PLAYER DOES NOT DIE RIGHT NOW. JUST STOPS TAKING DAMAGE.
# FIX WHEN WE HAVE A DEATH METHOD/ANIMATION
func _takeDamage(amount: int):
	if GlobalPlayerScript.curr_hp > 0:

		GlobalPlayerScript.setCurrHP(GlobalPlayerScript.curr_hp-amount)
		numHearts=GlobalPlayerScript.curr_hp/20

		#updates health
		hud.updateHearts(numHearts)
	
	


func apply_knockback(enemy_position: Vector2):
	var direction = (global_position - enemy_position).normalized()
	knockback_velocity = direction * 400
	
func _update_sprite() -> void:
	if (Input.is_action_pressed("move_up")):
		sprite_dir = "walk_U"
	elif (Input.is_action_pressed("move_down")):
		sprite_dir = "walk_D"
	elif (Input.is_action_pressed("move_left")):
		sprite_dir = "walk_L"
	elif (Input.is_action_pressed("move_right")):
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



func _dash() -> void:
	dash_lock = true
	speed_multiplier = DASH_SPEED
	await get_tree().create_timer(DASH_LENGTH).timeout
	speed_multiplier = 1.0
	await get_tree().create_timer(DASH_COOLDOWN).timeout
	dash_lock = false



func _on_stamina_inc_wait_timeout() -> void:
	is_ready = true
