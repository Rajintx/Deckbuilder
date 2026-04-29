class_name Card
extends Resource

@export var title: String
@export_multiline var description: String
@export var cost: int
@export var icon: Texture2D
@export var type: CardType

enum CardType { ATTACK, SKILL, POWER }

func apply_effects(targets: Array[Node], user: Node) -> void:
	pass
