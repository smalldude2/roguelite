class_name Player extends CharacterBody2D

@export var health_component: HealthComponent

func _ready() -> void:
	self.add_to_group("players", true)
	
	print(self.get_groups())
