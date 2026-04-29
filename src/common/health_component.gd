class_name HealthComponent
extends Node

signal health_changed(current: int, max: int)
signal block_changed(current: int)
signal died

@export var max_health: int = 50
@onready var current_health: int = max_health

var current_block: int = 0

func take_damage(amount: int) -> void:
	if current_block > 0:
		var damage_to_block = min(amount, current_block)
		current_block -= damage_to_block
		amount -= damage_to_block
		emit_signal("block_changed", current_block)
	
	if amount > 0:
		current_health = max(0, current_health - amount)
		emit_signal("health_changed", current_health, max_health)
		
		if current_health <= 0:
			emit_signal("died")

func add_block(amount: int) -> void:
	current_block += amount
	emit_signal("block_changed", current_block)

func clear_block() -> void:
	current_block = 0
	emit_signal("block_changed", current_block)
