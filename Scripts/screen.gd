extends Node2D

class_name Screen

signal load_screen_request(screen_name: String)
signal load_level_request(world_level_text: String, world_title_text: String, level_name: String)
signal load_transition_request(world_level_text: String, world_title_text: String, level_name: String)
signal load_bonus_request(world_level_text: String, world_title_text: String, level_name: String)
signal load_bonus_transition_request(world_level_text: String, world_title_text: String, level_name: String)
signal reset_request()
signal connect_player_request(player: Player)
signal update_labels_request()
signal connect_end_manager_request(end_manager: EndManager)
signal request_song(song: AudioStream, loop: bool)
signal request_stop_song()

var player_state: PlayerStateCom.States

func make_song_request(song, loop) -> void:
	request_song.emit(song, loop)
