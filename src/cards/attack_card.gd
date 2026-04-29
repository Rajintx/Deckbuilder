class_name AttackCard
extends Card

@export var damage: int

func apply_effects(targets: Array[Node], user: Node) -> void:
	for target in targets:
		if target.has_method("take_damage"):
			target.take_damage(damage)
