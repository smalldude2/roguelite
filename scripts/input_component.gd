class_name InputComponent extends Node

signal move_input(direction: float)
signal jump_pressed

@export var pathfinding_component: PathfindingComponent

func _process(delta: float) -> void:
	if not pathfinding_component:
		var dir := Input.get_axis("Move Left", "Move Right")
		move_input.emit(dir)
		if Input.is_action_just_pressed("Jump"):
			jump_pressed.emit()

	else:
		move_input.emit(pathfinding_component.get_direction().x)
