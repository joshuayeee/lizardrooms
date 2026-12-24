extends CanvasLayer

class_name PauseLayer

signal player_request_exit()
signal player_request_restart()

@onready var pause_menu: PauseMenu = $PauseMenu
@onready var exit_pop_up: ExitPopUp = $ExitPopUp
@onready var restart_pop_up: RestartPopUp = $RestartPopUp
@onready var options_menu: OptionsMenu = $OptionsMenu

enum Menus {PAUSE, OPTIONS, RESTART, EXIT}

var active_menu: Menu = null

func _ready() -> void:
	connect_pause_menu()
	connect_exit_pop_up()
	connect_restart_pop_up()
	connect_options_menu()

func _input(_event: InputEvent) -> void:
	if (Global.game_active):
		if (not get_tree().paused):
			if (Input.is_action_just_pressed("start")):
				activate_menu(Menus.PAUSE)
				handle_pause()
		else:
			if (Input.is_action_just_pressed("start")):
				if (active_menu != null):
					active_menu.check_select()

func activate_menu(my_menu: Menus) -> void:
	match my_menu:
		Menus.PAUSE:
			pause_menu.visible = true
			active_menu = pause_menu
		Menus.OPTIONS:
			options_menu.visible = true
			active_menu = options_menu
		Menus.RESTART:
			restart_pop_up.visible = true
			active_menu = restart_pop_up
		Menus.EXIT:
			exit_pop_up.visible = true
			active_menu = exit_pop_up

func deactivate_menu(my_menu: Menus) -> void:
	match my_menu:
		Menus.PAUSE:
			pause_menu.visible = false
		Menus.OPTIONS:
			options_menu.visible = false
		Menus.RESTART:
			restart_pop_up.visible = false
		Menus.EXIT:
			exit_pop_up.visible = false

func connect_pause_menu() -> void:
	pause_menu.request_unpause.connect(handle_unpause)
	pause_menu.request_activate_menu.connect(activate_menu)
	pause_menu.request_deactivate_menu.connect(deactivate_menu)

func connect_exit_pop_up() -> void:
	exit_pop_up.request_exit.connect(handle_exit)
	exit_pop_up.request_activate_menu.connect(activate_menu)
	exit_pop_up.request_deactivate_menu.connect(deactivate_menu)

func connect_restart_pop_up() -> void:
	restart_pop_up.request_restart.connect(handle_restart)
	restart_pop_up.request_activate_menu.connect(activate_menu)
	restart_pop_up.request_deactivate_menu.connect(deactivate_menu)

func connect_options_menu() -> void:
	options_menu.request_activate_menu.connect(activate_menu)
	options_menu.request_deactivate_menu.connect(deactivate_menu)

func handle_pause() -> void:
	get_tree().paused = true

func handle_unpause() -> void:
	get_tree().paused = false

func handle_exit() -> void:
	handle_unpause()
	player_request_exit.emit()

func handle_restart() -> void:
	handle_unpause()
	player_request_restart.emit()
