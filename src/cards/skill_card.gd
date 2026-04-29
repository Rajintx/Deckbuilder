class_name SkillCard
extends Card

@export var block: int

func apply_effects(targets: Array[Node], user: Node) -> void:
	if user.has_method("add_block"):
		user.add_block(block)
