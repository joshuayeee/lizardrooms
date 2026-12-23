extends CanvasLayer

class_name PauseLayer

func _ready() -> void:
	unpause_game()

func _input(_event: InputEvent) -> void:
	if (Global.game_active):
		if (get_tree().paused):
			if (Input.is_action_just_pressed("start")):
				unpause_game()
		else:
			if (Input.is_action_just_pressed("start")):
				pause_game()

func pause_game() -> void:
	visible = true
	get_tree().paused = true

func unpause_game() -> void:
	visible = false
	get_tree().paused = false
