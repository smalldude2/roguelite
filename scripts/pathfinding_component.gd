class_name PathfindingComponent extends Node

@export var navigation_agent: NavigationAgent2D
@export var target_group: String = "players"
@export var reaction_delay: float = 0.2
@export var target_nearest: bool = true

var timer := 0.0
var parent: Node2D

func _ready() -> void:
	parent = navigation_agent.get_parent()

func _physics_process(delta: float) -> void:
	
	timer += delta
	if timer >= reaction_delay:
		timer = 0.0
		update_target()
	

	if navigation_agent.is_navigation_finished():
		return

	# MUST be called each physics frame so the agent updates. Godot docs require this.[web:6]
	navigation_agent.set_velocity(Vector2.ZERO)

func get_direction() -> Vector2:
	if navigation_agent.is_navigation_finished():
		return Vector2.ZERO

	if parent == null:
		return Vector2.ZERO

	var next_pos := navigation_agent.get_next_path_position()
	if next_pos == parent.position:
		return Vector2.ZERO

	return parent.position.direction_to(next_pos)

func update_target() -> void:
	var target := get_target_node()
	if target:
		navigation_agent.target_position = target.position

func get_target_node() -> Node2D:
	var targets := get_tree().get_nodes_in_group(target_group)
	if targets.is_empty():
		return null

	if not target_nearest or targets.size() == 1:
		return targets[0]

	if parent == null:
		return targets[0]

	var nearest := targets[0]
	var nearest_dist := parent.position.distance_to(nearest.position)
	for i in range(1, targets.size()):
		var target := targets[i]
		var distance := parent.position.distance_to(target.position)
		if distance < nearest_dist:
			nearest = target
			nearest_dist = distance
	return nearest
