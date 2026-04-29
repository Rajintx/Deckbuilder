class_name MapNode
extends Resource

enum NodeType { BATTLE, TREASURE, REST, SHOP, BOSS }

@export var type: NodeType
@export var position: Vector2
@export var next_nodes: Array[MapNode] = []
