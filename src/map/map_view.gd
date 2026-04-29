extends Control

@onready var container = $Scroll/NodeContainer
@onready var tile_map: TileMap = $Scroll/NodeContainer/TileMap
var map_generator = preload("res://src/map/map_generator.gd").new()

func _ready() -> void:
	var layers = map_generator.generate_map()
	draw_map(layers)

func draw_map(layers: Array) -> void:
	tile_map.clear() # Clear existing tiles

	var tile_size = Vector2(64, 64) # Default if tileset not configured yet
	if tile_map.tile_set and tile_map.tile_set.get_tiles_count() > 0:
		# Assuming first tile has region data for source 0, atlas coord (0,0)
		tile_size = tile_map.tile_set.get_source(0).get_tile_atlas_coords(Vector2i(0,0)).size 

	# Remove existing buttons to avoid duplicates on redraws
	for child in container.get_children():
		if child is Button:
			child.queue_free()

	for y in range(layers.size()):
		for x in range(layers[y].size()):
			if x < layers[y].size(): # Ensure x is within bounds
				var node_data = layers[y][x]
				
				# Set the tile on the TileMap
				# Assuming layer 0, source_id 0, and atlas_coords (0,0) for a generic "battle" tile.
				# This will need to be configured properly in the editor.
				tile_map.set_cell(0, Vector2i(x, y), 0, Vector2i(0, 0)) 

				var btn = Button.new()
				btn.text = "Battle"
				# Position the button over the tile
				btn.position = Vector2(x * tile_size.x, y * tile_size.y)
				btn.pressed.connect(_on_node_pressed.bind(node_data))
				container.add_child(btn)


func _on_node_pressed(node_data: MapNode) -> void:
	get_tree().change_scene_to_file("res://src/battle/battle.tscn")
