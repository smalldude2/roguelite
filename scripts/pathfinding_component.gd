class_name PathfindingComponent extends Node

@export_category("AI")
@export var input_component: InputComponent
@export var navigation_agent: NavigationAgent2D
@export var target_group: String = "players"
@export var reaction_delay: float = 0.2
@export var target_nearest: bool = true
@export var jump_enabled: bool = false
## The offset from the floor when floor is detected (is divided by 4 to compensate for size of RayCast2D)
@export var snap_offset = 12

@export_category("Movement")
@export var max_velocity: Vector2 = Vector2(200, 400) # max pixels per second for x and y axis
@export var acceleration: float = 800.0   # pixels per second^2
@export var deceleration: float = 1000.0  # pixels per second^2

var timer := 0.0
var body: Node2D

var velocity: Vector2 = Vector2.ZERO
var input_dir: float = 0.0
var target_speed: float
var accel: float
var can_jump: bool

func _ready() -> void:
	body = get_parent()
	input_component.floor_detected.connect(_floor_detected)

func get_direction() -> Vector2:
	if navigation_agent.is_navigation_finished():
		return Vector2.ZERO

	if body == null:
		return Vector2.ZERO

	var next_pos := navigation_agent.get_next_path_position()
	if body.position.distance_to(next_pos) < 1.0:
		return Vector2.ZERO

	return body.position.direction_to(next_pos)

func update_target() -> void:
	var target := get_target_node()
	if target:
		navigation_agent.target_position = target.position

func get_target_node() -> Node2D:
	var targets := get_tree().get_nodes_in_group(target_group).filter(func(n): return n is Node2D)
	if targets.is_empty():
		return null

	if not target_nearest or targets.size() == 1:
		return targets[0]

	if body == null:
		return targets[0]

	var nearest : Node2D = targets[0]
	var nearest_dist := body.position.distance_to(nearest.position)
	for i in range(1, targets.size()):
		var target : Node2D = targets[i]
		var distance := body.position.distance_to(target.position)
		if distance < nearest_dist:
			nearest = target
			nearest_dist = distance
	return nearest

func move_to_target(delta: float) -> void:
	target_speed = input_dir * max_velocity.x

	accel = acceleration
	if target_speed == 0.0:
		accel = deceleration

	if body is CharacterBody2D:
		body.velocity.x = move_toward(body.velocity.x, target_speed, accel * delta)
		body.move_and_slide()
	else:
		velocity.x = move_toward(velocity.x, target_speed, accel * delta)
		body.position.x += velocity.x * delta

func snap_to_floor(floor: Node2D) -> void:
	# For Node2D with a floor detector, snap to floor if close
		if floor != null:
			var y_collider_pos = floor.global_position.y
			var y_pos = body.global_position.y
			var snap_distance = max_velocity.y * get_physics_process_delta_time()
			if abs(y_pos - y_collider_pos) < snap_distance:
				body.position.y = y_collider_pos + (snap_offset / 4)

func handle_jump(delta: float) -> void:
	if input_component.on_floor:
		pass

func _floor_detected(collider: Node2D):
	snap_to_floor(collider)
	pass

func _process(delta: float) -> void:
	
	input_dir = get_direction().x
	
	timer += delta
	if timer >= reaction_delay:
		timer = 0.0
		update_target()
	
	if navigation_agent.is_navigation_finished():
		return

func _physics_process(delta: float) -> void:
	move_to_target(delta)
	
	# MUST be called each physics frame so the agent updates. Godot docs require this.[web:6]
	#navigation_agent.set_velocity(Vector2.ZERO)
