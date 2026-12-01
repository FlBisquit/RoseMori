extends Node3D

signal interacted
signal state_changed(is_active:bool)

@onready var lever_axi: Node3D = $lever_axi

@export var one_shot := false

var tween: Tween
var is_active :=false
var is_used :=false

func interact():
	if one_shot and is_used:
		return
	is_active = !is_active
	is_used = true
	if is_active:
		if tween!=null and tween.is_running():
			tween.kill()
		tween = create_tween()
		tween.tween_property(lever_axi,'rotation_degrees',Vector3(0,0,50),0.5)
	else:
		if tween!=null and tween.is_running():
			tween.kill()
		tween = create_tween()
		tween.tween_property(lever_axi,'rotation_degrees',Vector3(0,0,0),0.5)
	interacted.emit()
	state_changed.emit(is_active)
