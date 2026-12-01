extends Control

@onready var main: Control = $main
@onready var level_choice: Control = $level_choice
@onready var level_root = load("res://levels/level_1.tscn")
func _ready() -> void:
	SaveManager.load()

func _process(delta: float) -> void:
	pass


func _on_play_button_pressed() -> void:
	#get_tree().change_scene_to_packed(level_root)
	main.visible = !main.visible
	level_choice.visible = !level_choice.visible


func _on_quit_button_pressed() -> void:
	get_tree().quit()
