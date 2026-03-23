class_name GravityComponent extends Node

@export var floor_detector: RayCast2D
@export_group("Settings")
@export var gravity: float

var body: Node2D
var is_character_body: bool
var floor_detector_exists: bool

func _ready() -> void:
	body = get_parent()
	is_character_body = body is CharacterBody2D
	floor_detector_exists = floor_detector != null

func _physics_process(delta: float) -> void:
	if is_character_body:
		body.velocity.y += gravity * delta
	else:
		if floor_detector_exists and not floor_detector.is_colliding():
			print(floor_detector.is_colliding())
			body.position.y += gravity * get_physics_process_delta_time()
		
