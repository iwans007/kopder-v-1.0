extends CharacterBody2D

@export var grafity: float = 980
@export var max_fall_speed: float = 1200
@export var jump_velocity: float = -450

func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity.y = min(velocity.y + grafity * delta, max_fall_speed)
	else:
		if velocity.y > 0.0:
			velocity.y = 0.0

	move_and_slide()

func trigger_jump() -> void:
	if is_on_floor():
		velocity.y = jump_velocity
