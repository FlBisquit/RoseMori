extends Control

var levels:Array = [
	load("res://levels/level_1.tscn"),
	load("res://levels/level_2.tscn"),
	load("res://levels/level_3.tscn"),
	load("res://levels/level_4.tscn"),
	load("res://levels/level_5.tscn"),
	load("res://levels/credits.tscn")
]

func _ready() -> void:
	SaveManager.load()
	var level_count = 1
	for level in levels:
		var level_button = Button.new()
		level_button.text = "%s" %[level_count] 
		
		level_button.visible = level_count <= SaveManager.max_level
		level_button.custom_minimum_size = Vector2(160,160)
		level_button.pressed.connect(change_level.bind(level))
		add_child(level_button)
		level_count +=1

func change_level(level):
	get_tree().change_scene_to_packed(level)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
