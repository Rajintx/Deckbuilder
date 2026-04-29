class_name DeckManager
extends Node

signal hand_updated(hand: Array[Card])
signal draw_pile_updated(count: int)
signal discard_pile_updated(count: int)

@export var starter_deck: Array[Card]

var draw_pile: Array[Card] = []
var hand: Array[Card] = []
var discard_pile: Array[Card] = []

func initialize() -> void:
	draw_pile = starter_deck.duplicate()
	draw_pile.shuffle()
	emit_signal("draw_pile_updated", draw_pile.size())

func draw_cards(amount: int) -> void:
	for i in range(amount):
		if draw_pile.is_empty():
			reshuffle_discard_into_draw()
		
		if not draw_pile.is_empty():
			var card = draw_pile.pop_back()
			hand.append(card)
	
	emit_signal("hand_updated", hand)
	emit_signal("draw_pile_updated", draw_pile.size())

func discard_card(card: Card) -> void:
	hand.erase(card)
	discard_pile.append(card)
	emit_signal("hand_updated", hand)
	emit_signal("discard_pile_updated", discard_pile.size())

func reshuffle_discard_into_draw() -> void:
	draw_pile = discard_pile.duplicate()
	discard_pile.clear()
	draw_pile.shuffle()
	emit_signal("discard_pile_updated", 0)
	emit_signal("draw_pile_updated", draw_pile.size())

func discard_hand() -> void:
	discard_pile.append_array(hand)
	hand.clear()
	emit_signal("hand_updated", hand)
	emit_signal("discard_pile_updated", discard_pile.size())
