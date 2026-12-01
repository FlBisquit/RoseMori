extends Control

var level = preload("res://levels/level_1.tscn")

func _ready() -> void:
	pass

func _process(delta: float) -> void:
	pass


func _on_play_button_pressed() -> void:
	get_tree().change_scene_to_packed(level)


func _on_quit_button_pressed() -> void:
	get_tree().quit()
