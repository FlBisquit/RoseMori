extends Node3D

@export var next_level:PackedScene
# Called when the node enters the scene tree for the first time.

func _on_area_3d_body_entered(body: Node3D) -> void:
	if body.name == "zombie":
		print("меняю левел")
		get_tree().change_scene_to_packed(next_level)
