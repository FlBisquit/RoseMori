extends Control

#var level = preload("res://levels/level_1.tscn")
#get_tree().change_scene_to_packed(level)
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.
@onready var main: Control = $"../main"




# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_menu_button_pressed() -> void:
	visible= !visible
	main.visible = !main.visible
