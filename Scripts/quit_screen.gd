extends Screen

class_name QuitScreen

@onready var yes_label: Label = $CanvasLayer/YesLabel
@onready var no_label: Label = $CanvasLayer/NoLabel

enum Selectables {YES, NO}
var curr_select: Selectables = Selectables.YES

func _input(event: InputEvent) -> void:
	if (event.is_action_pressed("start")):
		match curr_select:
			Selectables.YES:
				get_tree().quit()
			Selectables.NO:
				load_screen_request.emit("title_screen")
	elif (event.is_action_pressed("left")):
		match curr_select:
			Selectables.NO:
				set_selected(yes_label, Selectables.YES)
				set_unselected(no_label)
	elif (event.is_action_pressed("right")):
		match curr_select:
			Selectables.YES:
				set_selected(no_label, Selectables.NO)
				set_unselected(yes_label)

func set_selected(my_label: Label, my_select: Selectables) -> void:
	my_label.set("theme_override_colors/font_color", Color.WHITE)
	var new_text: String = ">%s" % my_label.text
	my_label.text = new_text
	curr_select = my_select

func set_unselected(my_label: Label) -> void:
	my_label.set("theme_override_colors/font_color", Color(0.333, 0.333, 0.333, 1.0))
	my_label.text = my_label.text.substr(1)
