extends Node2D

@export var base_spawn_rate: float = 1.8 # Balanced base rate
@export var spawn_variance: float = 0.4  # Adds randomness (+/- 0.4 seconds)

var current_time = 0

@onready var enemy = preload("res://Scenes/Enemy.tscn")

func _ready():
	set_next_spawn_time()

func _process(delta):
	current_time -= delta
	if current_time <= 0:
		var new_enemy = enemy.instantiate()
		add_child(new_enemy)
		set_next_spawn_time()

# This custom function randomizes the spawn rate slightly to keep the player engaged
func set_next_spawn_time():
	current_time = base_spawn_rate + randf_range(-spawn_variance, spawn_variance)
