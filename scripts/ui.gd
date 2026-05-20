extends Control

func _on_option_button_item_selected(index):
	if index == 0:
		DisplayServer.window_set_size(Vector2i(1920, 1080))
		print(DisplayServer.window_get_size())
	elif index == 1:
		DisplayServer.window_set_size(Vector2i(1152, 648))
		print(DisplayServer.window_get_size())

func _on_option_button_2_item_selected(index):
	if index == 0:
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_WINDOWED)
	elif index == 1:
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_FULLSCREEN)
	elif index == 2:
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_MAXIMIZED)
