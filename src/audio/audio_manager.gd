extends Node

# Dictionary to store audio players for simple SFX pooling if needed
var sfx_players: Array[AudioStreamPlayer] = []

func _ready() -> void:
	# Pre-create some players
	for i in range(5):
		var p = AudioStreamPlayer.new()
		add_child(p)
		sfx_players.append(p)

func play_sfx(stream: AudioStream) -> void:
	if not stream: return
	
	for p in sfx_players:
		if not p.playing:
			p.stream = stream
			p.play()
			return

func play_music(stream: AudioStream) -> void:
	var music_player = get_node_or_null("MusicPlayer")
	if not music_player:
		music_player = AudioStreamPlayer.new()
		music_player.name = "MusicPlayer"
		add_child(music_player)
	
	music_player.stream = stream
	music_player.play()
