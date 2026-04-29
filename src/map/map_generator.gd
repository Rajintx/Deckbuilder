class_name MapGenerator
extends Node

@export var map_width: int = 5
@export var map_height: int = 10

func generate_map() -> Array[Array]:
	var layers = []
	for y in range(map_height):
		var layer = []
		var count = randi_range(2, map_width)
		for x in range(count):
			var node = MapNode.new()
			node.type = MapNode.NodeType.BATTLE
			node.position = Vector2(x, y)
			layer.append(node)
		layers.append(layer)
	
	# Connect layers
	for y in range(map_height - 1):
		for node in layers[y]:
			var next_layer = layers[y+1]
			# Simple connection: connect to 1-2 random nodes in next layer
			var target = next_layer[randi() % next_layer.size()]
			node.next_nodes.append(target)
			
	return layers
