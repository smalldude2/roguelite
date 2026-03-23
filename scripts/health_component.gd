class_name HealthComponent extends Node

@export var max_health: float = 100
@export var invincibility_duration: float = 1.0

var current_health: float
var is_invincible: bool = false
var is_dead: bool = false

signal health_changed(new_health: float)
signal damaged(amount: float)
signal healed(amount: float)
signal died()

func _ready() -> void:
	current_health = max_health

func take_damage(body: CharacterBody2D, amount: float) -> void:
	if is_invincible or is_dead:
		return

	current_health = max(0, current_health - amount)
	is_invincible = true
	get_tree().create_timer(invincibility_duration).timeout.connect(_on_invincibility_expired)

	health_changed.emit(current_health)
	damaged.emit(amount)

	if current_health <= 0:
		die()

func heal(amount: float) -> void:
	if is_dead:
		return

	current_health = min(max_health, current_health + amount)

	health_changed.emit(current_health)
	healed.emit(amount)

func die() -> void:
	is_dead = true
	died.emit()

func _on_invincibility_expired() -> void:
	is_invincible = false

func get_health_percentage() -> float:
	return current_health / max_health
