extends Menu

class_name PauseMenu

signal request_unpause()

enum Selectables {RESUME, OPTIONS, RESTART, EXIT}
var curr_select: Selectables = Selectables.RESUME

@onready var resume_label: Label = $ResumeLabel
@onready var options_label: Label = $OptionsLabel
@onready var restart_label: Label = $RestartLabel
@onready var exit_label: Label = $ExitLabel

func _input(_event: InputEvent) -> void:
	if (get_tree().paused and visible):
		if (Input.is_action_just_pressed("down")):
			match curr_select:
				Selectables.RESUME:
					set_selected(options_label, Selectables.OPTIONS)
					set_unselected(resume_label)
				Selectables.OPTIONS:
					set_selected(restart_label, Selectables.RESTART)
					set_unselected(options_label)
				Selectables.RESTART:
					set_selected(exit_label, Selectables.EXIT)
					set_unselected(restart_label)
				Selectables.EXIT:
					set_selected(resume_label, Selectables.RESUME)
					set_unselected(exit_label)
		elif (Input.is_action_just_pressed("up")):
			match curr_select:
				Selectables.RESUME:
					set_selected(exit_label, Selectables.EXIT)
					set_unselected(resume_label)
				Selectables.OPTIONS:
					set_selected(resume_label, Selectables.RESUME)
					set_unselected(options_label)
				Selectables.RESTART:
					set_selected(options_label, Selectables.OPTIONS)
					set_unselected(restart_label)
				Selectables.EXIT:
					set_selected(restart_label, Selectables.RESTART)
					set_unselected(exit_label)

func check_select() -> void:
	match curr_select:
		Selectables.RESUME:
			request_unpause.emit()
		Selectables.OPTIONS:
			request_activate_menu.emit(PauseLayer.Menus.OPTIONS)
		Selectables.RESTART:
			request_activate_menu.emit(PauseLayer.Menus.RESTART)
		Selectables.EXIT:
			request_activate_menu.emit(PauseLayer.Menus.EXIT)
	request_deactivate_menu.emit(PauseLayer.Menus.PAUSE)

func set_selected(my_label: Label, my_select: Selectables) -> void:
	my_label.set("theme_override_colors/font_color", Color.WHITE)
	var new_text: String = ">%s" % my_label.text
	my_label.text = new_text
	curr_select = my_select

func set_unselected(my_label: Label) -> void:
	my_label.set("theme_override_colors/font_color", Color(0.333, 0.333, 0.333, 1.0))
	my_label.text = my_label.text.substr(1)
