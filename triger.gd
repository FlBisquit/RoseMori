extends Node3D

signal interacted
signal state_changed(is_active:bool)

@onready var lever_axi: Node3D = $lever_axi
@export var one_shot := false

var is_active :=false
var is_used :=false

func _on_area_3d_body_entered(body: Node3D) -> void:
	if one_shot and is_used:
		return
	is_active = !is_active
	is_used = true
	interacted.emit()
	state_changed.emit(is_active)
