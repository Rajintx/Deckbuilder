extends Control

@onready var container = $Scroll/NodeContainer
var map_generator = preload("res://src/map/map_generator.gd").new()

func _ready() -> void:
	var layers = map_generator.generate_map()
	draw_map(layers)

func draw_map(layers: Array) -> void:
	var spacing = Vector2(150, 100)
	for y in range(layers.size()):
		for x in range(layers[y].size()):
			var node_data = layers[y][x]
			var btn = Button.new()
			btn.text = "Battle"
			btn.position = Vector2(x * spacing.x + 100, y * spacing.y + 50)
			btn.pressed.connect(_on_node_pressed.bind(node_data))
			container.add_child(btn)

func _on_node_pressed(node_data: MapNode) -> void:
	get_tree().change_scene_to_file("res://src/battle/battle.tscn")
