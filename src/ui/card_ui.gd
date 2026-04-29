class_name CardUI
extends Control

signal card_played(card: Card)

@onready var title_label: Label = $Margin/VBox/Title
@onready var description_label: Label = $Margin/VBox/Description
@onready var cost_label: Label = $Margin/VBox/Cost
@onready var icon_rect: TextureRect = $Margin/VBox/Icon

var card_data: Card

func set_card(card: Card) -> void:
	card_data = card
	title_label.text = card.title
	description_label.text = card.description
	cost_label.text = str(card.cost)
	if card.icon:
		icon_rect.texture = card.icon

func _gui_input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
		emit_signal("card_played", card_data)
