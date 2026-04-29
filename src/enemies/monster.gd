#!gdscript
extends Node2D
class_name Monster

enum IntentType { ATTACK, DEFEND, BUFF, DEBUFF }

@onready var health_bar: Control = $HealthBar
@onready var intent_label: Label = $IntentLabel
@onready var health_component: HealthComponent = $HealthComponent

var current_intent: IntentType
var intent_value: int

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
		else:
			health_bar.get_node("Block").visible = false

func on_died() -> void:
	print("Monster Died!")
	# Emit signal or handle monster death in Battle scene

func take_damage(amount: int) -> void:
	health_component.take_damage(amount)

func select_next_intent() -> void:
	# Simple random intent for now
	var intents = [IntentType.ATTACK, IntentType.DEFEND]
	current_intent = intents.pick_random()
	
	match current_intent:
		IntentType.ATTACK:
			intent_value = randi_range(5, 10) # Placeholder damage
			if intent_label:
				intent_label.text = "Attack %d" % intent_value
		IntentType.DEFEND:
			intent_value = randi_range(5, 10) # Placeholder block
			if intent_label:
				intent_label.text = "Defend %d" % intent_value
		_:
			if intent_label:
				intent_label.text = "Idle"

func execute_intent(target: Node) -> void:
	match current_intent:
		IntentType.ATTACK:
			if target.has_method("take_damage"):
				target.take_damage(intent_value)
		IntentType.DEFEND:
			health_component.add_block(intent_value)
		_:
			pass # Do nothing