class_name MovementComponent
extends Node

@export var max_velocity: Vector2 = Vector2(200, 400) # max pixels per second for x and y axis
@export var acceleration: float = 800.0   # pixels per second^2
@export var deceleration: float = 1000.0  # pixels per second^2
@export var input_component: InputComponent

var body: Node2D
var is_character_body: bool = false
var velocity: Vector2 = Vector2.ZERO
var input_dir: float = 0.0
var target_speed: float
var accel: float
var can_jump: bool

func _ready() -> void:
	body = get_parent()
	is_character_body = body is CharacterBody2D
	

	if input_component == null:
		push_error("MovementComponent requires an InputComponent")
		return

	input_component.move_input.connect(_on_move_input)
	input_component.jump_pressed.connect(_on_jump_pressed)

func _physics_process(delta: float) -> void:
	target_speed = input_dir * max_velocity.x

	accel = acceleration
	if target_speed == 0.0:
		accel = deceleration

	if is_character_body:
		body.velocity.x = move_toward(body.velocity.x, target_speed, accel * delta)
		body.move_and_slide()
	else:
		velocity.x = move_toward(velocity.x, target_speed, accel * delta)
		body.position.x += velocity.x * delta

func snap_to_floor(on_floor: bool, floor: Node2D) -> void:
	# For Node2D with a floor detector, snap to floor if close
	if on_floor:
		if floor != null:
			var y_collider_pos = floor.global_position.y
			var y_pos = body.global_position.y
			var snap_distance = max_velocity.y * get_physics_process_delta_time()
			if abs(y_pos - y_collider_pos) < snap_distance:
				body.position.y = y_collider_pos - body.scale.y * 10

func _on_move_input(direction: float) -> void:
	input_dir = direction

func _on_jump_pressed() -> void:
	can_jump = false

	if is_character_body:
		can_jump = body.is_on_floor()
	else:
		can_jump = input_component.on_floor
	
	if can_jump:
		if not is_character_body:
			body.position.y -= max_velocity.y * get_physics_process_delta_time()
		else:
			body.velocity.y = -max_velocity.y
