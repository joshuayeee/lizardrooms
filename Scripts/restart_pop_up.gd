extends Menu

class_name RestartPopUp

signal request_restart()

enum Selectables {YES, NO}
var curr_select: Selectables = Selectables.YES

@onready var yes_label: Label = $YesLabel
@onready var no_label: Label = $NoLabel

func _input(event: InputEvent) -> void:
	if (get_tree().paused and visible):
		if (event.is_action_pressed("right") and curr_select == Selectables.YES):
			set_selected(no_label, Selectables.NO)
			set_unselected(yes_label)
		elif (event.is_action_pressed("left") and curr_select == Selectables.NO):
			set_selected(yes_label, Selectables.YES)
			set_unselected(no_label)

func check_select() -> void:
	match curr_select:
		Selectables.YES:
			request_restart.emit()
		Selectables.NO:
			request_activate_menu.emit(PauseLayer.Menus.PAUSE)
	request_deactivate_menu.emit(PauseLayer.Menus.RESTART)

func set_selected(my_label: Label, my_select: Selectables) -> void:
	my_label.set("theme_override_colors/font_color", Color.WHITE)
	var new_text: String = ">%s" % my_label.text
	my_label.text = new_text
	curr_select = my_select

func set_unselected(my_label: Label) -> void:
	my_label.set("theme_override_colors/font_color", Color(0.333, 0.333, 0.333, 1.0))
	my_label.text = my_label.text.substr(1)
