class_name Enemy extends CharacterBody2D

func _ready() -> void:
	self.add_to_group("enemies", true)
	
	print(self.get_groups())
