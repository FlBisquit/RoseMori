extends Node3D

@onready var rooted: Control = $"../zombie/rooted"
@onready var timer: Timer = $Timer

@export var next_level:PackedScene
func interact():
	rooted.pulsating()
	timer.start()


func _on_timer_timeout() -> void:
	get_tree().change_scene_to_packed(next_level)
