extends CharacterBody2D

const UP = Vector2(0, -1)
const ACCELERATION = 400.0
const DECELERATION = 400.0

@export var speed: float = 400.0 
@export var gravity: int = 1400
@export var jump_speed: int = -600

@onready var animator = self.get_node("Animator")
@onready var sprite = self.get_node("Sprite2D")
@onready var particle = $GPUParticles2D 

func get_input():
	if is_on_floor() and Input.is_action_just_pressed("jump"):
		velocity.y = jump_speed
		
	if Input.is_action_pressed("right"):
		sprite.flip_h = false
		velocity.x = lerp(velocity.x, speed, ACCELERATION / speed)
	elif Input.is_action_pressed("left"):
		sprite.flip_h = true
		velocity.x = lerp(velocity.x, -speed, ACCELERATION / speed)
	else:
		velocity.x = lerp(velocity.x, 0.0, DECELERATION / speed)

# For Latihan 2
func set_particles():
	# Note: Because lerp doesn't always hit EXACTLY 400.0, using >= speed - 1.0 is much safer than == speed
	if abs(velocity.x) >= speed - 1.0 and is_on_floor():
		particle.emitting = true
	else:
		particle.emitting = false

func _physics_process(delta):
	velocity.y += delta * gravity
	get_input()
	set_particles()
	
	# Godot 4 streamlined movement:
	up_direction = UP
	move_and_slide()

func _process(_delta):
	if not is_on_floor():
		animator.play("Jump")
	elif abs(velocity.x) > 10: # Prevents walking animation while slowly decelerating to 0
		animator.play("Walk")
	else:
		animator.play("Idle")
