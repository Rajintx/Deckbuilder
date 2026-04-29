#!gdscript
extends Node2D
class_name Player

@onready var health_bar: Control = $HealthBar
@onready var health_component: HealthComponent = $HealthComponent

func _ready() -> void:
	health_component.health_changed.connect(on_health_changed)
	health_component.block_changed.connect(on_block_changed)
	health_component.died.connect(on_died)

	on_health_changed(health_component.current_health, health_component.max_health)
	on_block_changed(health_component.current_block)

func on_health_changed(current: int, max: int) -> void:
	if health_bar and health_bar.get_node("Label"):
		health_bar.get_node("Label").text = "%d/%d" % [current, max]
		health_bar.get_node("Progress").size.x = health_bar.custom_minimum_size.x * float(current) / max

func on_block_changed(current: int) -> void:
	if health_bar and health_bar.get_node("Block"):
		if current > 0:
			health_bar.get_node("Block").visible = true
			health_bar.get_node("Block").size.x = health_bar.custom_minimum_size.x * (float(current) / health_component.max_health)
		else:
			health_bar.get_node("Block").visible = false

func on_died() -> void:
	print("Player Died!")
	# Emit signal or handle player death in Battle scene

func take_damage(amount: int) -> void:
	health_component.take_damage(amount)
