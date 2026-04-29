extends Node  #
@onready var deck_manager: DeckManager = $DeckManager
@onready var hand_container: HBoxContainer = $UI/HandContainer
@onready var energy_label: Label = $UI/EnergyLabel
@onready var victory_screen: ColorRect = $UI/VictoryScreen
@onready var map_button: Button = $UI/VictoryScreen/Center/VBox/MapButton
@onready var end_turn_button: Button = $UI/EndTurnButton
@onready var player_node = $Player
@onready var monster_node = $Monster

var card_ui_scene = preload("res://src/ui/card_ui.tscn")
var is_battle_over = false
var player_max_energy: int = 3
var player_energy: int = 0

func _ready() -> void:
	deck_manager.hand_updated.connect(_on_hand_updated)
	end_turn_button.pressed.connect(_on_end_turn_pressed)
	map_button.pressed.connect(_on_map_button_pressed)
	
	deck_manager.initialize()
	start_player_turn()

func _on_map_button_pressed() -> void:
	get_tree().change_scene_to_file("res://src/map/map.tscn")

func _on_hand_updated(hand: Array[Card]) -> void:
	# Clear existing card UI
	for child in hand_container.get_children():
		child.queue_free()
	
	# Add new card UI for each card in hand
	for card in hand:
		var card_ui = card_ui_scene.instantiate()
		hand_container.add_child(card_ui)
		card_ui.set_card(card)
		card_ui.card_played.connect(_on_card_played)

func start_player_turn() -> void:
	if is_battle_over: return
	player_energy = player_max_energy
	player_node.health_component.clear_block() # Clear player block at turn start
	
	# Monster selects its intent at the start of the player's turn
	monster_node.select_next_intent()
	
	update_ui()
	deck_manager.draw_cards(5)

func _on_card_played(card: Card) -> void:
	if is_battle_over: return
	
	if player_energy >= card.cost:
		player_energy -= card.cost
		
		if card is AttackCard:
			monster_node.take_damage(card.damage)
		elif card is SkillCard:
			player_node.health_component.add_block(card.block) # Apply block to player
		
		deck_manager.discard_card(card)
		update_ui()
		
		if monster_node.health_component.current_health <= 0:
			victory()

func victory() -> void:
	is_battle_over = true
	victory_screen.visible = true
	end_turn_button.disabled = true
	# Clear hand visuals
	for child in hand_container.get_children():
		child.queue_free()

func _on_end_turn_pressed() -> void:
	if is_battle_over: return
	deck_manager.discard_hand()
	enemy_turn()

func enemy_turn() -> void:
	if is_battle_over: return
	# Clear monster block at start of enemy turn (if applied by player)
	monster_node.health_component.clear_block()
	
	# Monster executes its intent
	monster_node.execute_intent(player_node) # Monster attacks player_node (which has HealthComponent)
	
	update_ui()
	
	if player_node.health_component.current_health <= 0:
		game_over()
	else:
		start_player_turn()

func game_over() -> void:
	is_battle_over = true
	print("Game Over!")
	# TODO: Implement actual game over screen

func update_ui() -> void:
	energy_label.text = "Energy: %d / %d" % [player_energy, player_max_energy]
	update_health_bar_display(player_node.health_bar, player_node.health_component.current_health, player_node.health_component.max_health, player_node.health_component.current_block)
	update_health_bar_display(monster_node.health_bar, monster_node.health_component.current_health, monster_node.health_component.max_health, monster_node.health_component.current_block)

func update_health_bar_display(bar, hp, max_hp, block) -> void:
	var progress = bar.get_node("Progress")
	var label = bar.get_node("Label")
	var block_rect = bar.get_node("Block")
	
	var ratio = float(hp) / max_hp
	progress.size.x = bar.custom_minimum_size.x * ratio
	label.text = "%d / %d" % [hp, max_hp]
	
	if block > 0:
		block_rect.visible = true
		block_rect.size.x = bar.custom_minimum_size.x * (float(block) / max_hp)
		label.text += " (+%d)" % block
	else:
		block_rect.visible = false
