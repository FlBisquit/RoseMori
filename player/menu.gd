extends Control


func _input(event):
	if event.is_action_pressed("ui_cancel"):
		visible = !visible
		if visible:
			Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
		else:
			Input.mouse_mode = Input.MOUSE_MODE_CAPTURED

func _on_resumes_btn_pressed() -> void:
	visible = !visible


func _on_menu_btn_pressed() -> void:
	var main_menu:PackedScene = load("res://main_menu.tscn")
	get_tree().change_scene_to_packed(main_menu)
