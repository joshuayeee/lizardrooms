extends Menu

class_name OptionsMenu

enum Selectables {BACK}
var curr_select: Selectables = Selectables.BACK

@onready var back_label: Label = $BackLabel

func _input(_event: InputEvent) -> void:
	if (get_tree().paused and visible):
		pass

func check_select() -> void:
	match curr_select:
		Selectables.BACK:
			request_activate_menu.emit(PauseLayer.Menus.PAUSE)
	request_deactivate_menu.emit(PauseLayer.Menus.OPTIONS)

func set_selected(my_label: Label, my_select: Selectables) -> void:
	my_label.set("theme_override_colors/font_color", Color.WHITE)
	var new_text: String = ">%s" % my_label.text
	my_label.text = new_text
	curr_select = my_select

func set_unselected(my_label: Label) -> void:
	my_label.set("theme_override_colors/font_color", Color(0.333, 0.333, 0.333, 1.0))
	my_label.text = my_label.text.substr(1)
