extends Node

class_name Main

const MAX_DONUTS: int = 100

@onready var sound_player: AudioStreamPlayer = $SoundPlayer
@onready var player_state_com: PlayerStateCom = $PlayerStateCom
@onready var player_state: PlayerStateCom.States = player_state_com.States.NORMAL
@onready var music_player: AudioStreamPlayer = $MusicPlayer

var screen: Screen = null

var lives: int = 2
var donuts: int = 0
var checkpoint_num: int = 0

var music_loop: bool = false

func _ready() -> void:
	EventsBus.play_sound_request.connect(play_sound)
	load_screen("title_screen")

func unload_screen() -> void:
	if (screen != null):
		screen.queue_free()
		screen = null

func load_screen(screen_name: String) -> void:
	unload_screen()
	var screen_path: String = "res://Scenes/Screens/%s.tscn" % screen_name
	screen = load(screen_path).instantiate()
	connect_screen_signals()
	add_child(screen)

func load_level(world_level_text: String, 
					world_title_text: String, 
					level_name: String) -> void:
	unload_screen()
	var level_path: String = "res://Scenes/Levels/%s.tscn" % level_name
	screen = load(level_path).instantiate()
	connect_screen_signals()
	screen.checkpoint_num = checkpoint_num
	screen.world_level_text = world_level_text
	screen.world_title_text = world_title_text
	screen.level_name = level_name
	screen.player_state = player_state
	add_child(screen)

func load_transition(world_level_text: String, 
						world_title_text: String,
						level_name: String) -> void:
	unload_screen()
	var screen_path: String = "res://Scenes/Screens/transition_screen.tscn"
	screen = load(screen_path).instantiate()
	connect_screen_signals()
	screen.world_level_text = world_level_text
	screen.world_title_text = world_title_text
	screen.level_name = level_name
	add_child(screen)

func load_bonus_transition(world_level_text: String, 
						world_title_text: String,
						level_name: String) -> void:
	unload_screen()
	var screen_path: String = "res://Scenes/Screens/bonus_transition_screen.tscn"
	screen = load(screen_path).instantiate()
	connect_screen_signals()
	screen.world_level_text = world_level_text
	screen.world_title_text = world_title_text
	screen.level_name = level_name
	add_child(screen)

func load_bonus(world_level_text: String, 
					world_title_text: String, 
					level_name: String) -> void:
	unload_screen()
	var level_path: String = "res://Scenes/Levels/bonus_level.tscn"
	screen = load(level_path).instantiate()
	connect_screen_signals()
	screen.checkpoint_num = checkpoint_num
	screen.world_level_text = world_level_text
	screen.world_title_text = world_title_text
	screen.level_name = level_name
	screen.player_state = player_state
	add_child(screen)

func connect_screen_signals() -> void:
	screen.load_screen_request.connect(load_screen)
	screen.load_level_request.connect(load_level)
	screen.load_transition_request.connect(load_transition)
	screen.load_bonus_request.connect(load_bonus)
	screen.load_bonus_transition_request.connect(load_bonus_transition)
	screen.reset_request.connect(reset_stats)
	screen.connect_player_request.connect(connect_player_signals)
	screen.update_labels_request.connect(update_level_labels)
	screen.connect_end_manager_request.connect(connect_end_manager)
	screen.request_song.connect(play_song)
	screen.request_stop_song.connect(stop_song)

func reset_stats() -> void:
	lives = 2
	donuts = 0
	checkpoint_num = 0

func connect_end_manager(end_manager: EndManager) -> void:
	end_manager.request_next_level.connect(go_to_next_level)

func connect_player_signals(player: Player) -> void:
	player.collected_donut.connect(player_collected_donut)
	player.collected_heart.connect(player_collected_heart)
	player.player_loses.connect(handle_player_loss)
	player.reached_checkpoint.connect(player_reached_checkpoint)
	player.reached_door.connect(go_to_next_level)

func player_collected_donut() -> void:
	donuts += 1
	screen.update_donuts_label(donuts)
	check_max_donuts()

func player_collected_heart(lives_amount: int) -> void:
	lives += lives_amount
	screen.update_lives_label(lives)

func handle_player_loss() -> void:
	player_state = player_state_com.States.NORMAL
	lives -= 1
	
	if (lives < 0):
		screen.game_over()
		reset_stats()
	else:
		screen.respawn()
		donuts = 0

func player_reached_checkpoint(my_num: int) -> void:
	if (my_num > checkpoint_num):
		checkpoint_num = my_num

func go_to_next_level(next_wl: String,
							next_wt: String,
							next_name: String,
							my_state: PlayerStateCom.States,
							is_bonus: bool) -> void:
	checkpoint_num = 0
	player_state = my_state
	
	if (is_bonus):
		load_bonus_transition(next_wl, next_wt, next_name)
	else:
		load_transition(next_wl, next_wt, next_name)

func update_level_labels() -> void:
	screen.update_donuts_label(donuts)
	screen.update_lives_label(lives)

func check_max_donuts() -> void:
	if (donuts >= MAX_DONUTS):
		donuts = 0
		lives += 1
		update_level_labels()

func play_sound(stream: AudioStream) -> void:
	sound_player.stream = stream
	sound_player.play()

func play_song(stream: AudioStream, loop: bool) -> void:
	music_player.stream = stream
	music_player.play()
	music_loop = loop

func stop_song() -> void:
	music_player.stop()

func _on_music_player_finished() -> void:
	if (music_loop):
		music_player.play()

#debug
func _input(_event: InputEvent) -> void:
	if (Input.is_action_pressed("quit")):
		get_tree().quit()
