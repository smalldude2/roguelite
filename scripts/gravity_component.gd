class_name GravityComponent
extends Node

@export var input_component: InputComponent
@export_group("Settings")
@export var gravity: float = 980.0

var body: Node2D
var is_character_body: bool
var velocity: Vector2 = Vector2.ZERO

func _ready() -> void:
	body = get_parent()
	is_character_body = body is CharacterBody2D

func _physics_process(delta: float) -> void:
	if is_character_body:
		body.velocity.y += gravity * delta
	else:
		# Apply gravity as acceleration
		if not input_component.on_floor:
			velocity.y += gravity * delta
		else:
			velocity.y = 0.0

		# Integrate velocity into position
		body.position += velocity * delta
