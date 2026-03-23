class_name InputComponent extends Node

signal move_input(direction: float)
signal jump_pressed
signal floor_detected(collider: Node2D)

@export var floor_detector: RayCast2D

var on_floor: bool

func _ready() -> void:
	if floor_detector == null:
		push_error("RayCast2D not found for Input Component")

func _process(delta: float) -> void:
	var dir := Input.get_axis("Move Left", "Move Right")
	move_input.emit(dir)
	
	if Input.is_action_just_pressed("Jump"):
		jump_pressed.emit()
	
	if floor_detector != null:
		on_floor = floor_detector.is_colliding()
		if on_floor:
			floor_detected.emit(floor_detector.get_collider())
