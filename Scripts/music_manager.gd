extends Node

class_name MusicManager

@export var screen: Screen = null
@export var song: AudioStream = null
@export var loop: bool = false

func _ready() -> void:
	screen.make_song_request(song, loop)
