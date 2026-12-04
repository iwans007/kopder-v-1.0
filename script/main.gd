extends Node2D

const OBSTACLE := preload("res://scene/obstacle.tscn")

@export var min_spawn_timer: float = 1.0
@export var max_spawn_timer: float = 3.0
@export var spawn_margin: float = 64.0

var spawn_timer: Timer

func _ready() -> void:
	randomize()

	spawn_timer = Timer.new()
	spawn_timer.name = "SpawnTimer"
	spawn_timer.one_shot = true
	spawn_timer.timeout.connect(_on_spawn_timer_timeout)
	add_child(spawn_timer)

	_schedule_next_spawn()

func _schedule_next_spawn() -> void:
	spawn_timer.wait_time = randf_range(min_spawn_timer, max_spawn_timer)
	spawn_timer.start()

func _on_spawn_timer_timeout() -> void:
	_spawn_obstacle()
	_schedule_next_spawn()

func _spawn_obstacle() -> void:
	var obstacle_instance := OBSTACLE.instantiate()
	add_child(obstacle_instance)

	if obstacle_instance is Node2D:
		var viewport_rect := get_viewport_rect()
		var spawn_x := viewport_rect.position.x + viewport_rect.size.x + spawn_margin
		obstacle_instance.global_position = Vector2(spawn_x, 390)

