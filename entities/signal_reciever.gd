extends Node3D

@export var source: Node3D
var is_moving_forward = false
@export var is_rotating = false
@export var is_moving_by_cords = false
@export var is_moving_by_path = false

@export var path:PathFollow3D

@export var x_rot_from: float
@export var y_rot_from: float
@export var z_rot_from: float

@export var x_rot_to: float
@export var y_rot_to: float
@export var z_rot_to: float

@export var x_pos_from: float
@export var y_pos_from: float
@export var z_pos_from: float

@export var x_pos_to: float
@export var y_pos_to: float
@export var z_pos_to: float

@export var speed = 1.5 
var tween: Tween
func _ready() -> void:
	if source:
		source.state_changed.connect(on_source_state_changed)

func on_source_state_changed(active:bool):
	if active:
		open()
	else:
		close()


func move_forward(delta):
	if not path:
		return

	if is_moving_forward:
		path.progress_ratio = min(path.progress_ratio + delta * speed / path.get_parent().curve.get_baked_length(), 1.0)
	else:
		path.progress_ratio = max(path.progress_ratio - delta * speed / path.get_parent().curve.get_baked_length(), 0.0)
func open():
	if tween:
		tween.kill()
	if is_rotating or is_moving_by_cords:
		tween = create_tween()
		if is_rotating:
			tween.tween_property(self, "rotation_degrees", Vector3(x_rot_to, y_rot_to, z_rot_to), speed)
		if is_moving_by_cords:
			tween.tween_property(self, "position", Vector3(x_pos_to, y_pos_to, z_pos_to), speed)
	if is_moving_by_path:
		is_moving_forward = true

func close():
	if tween:
		tween.kill()

	if is_rotating or is_moving_by_cords:
		tween = create_tween()
		if is_rotating:
			tween.tween_property(self, "rotation_degrees", Vector3(x_rot_from, y_rot_from, z_rot_from), speed)
		if is_moving_by_cords:
			tween.tween_property(self, "position", Vector3(x_pos_from, y_pos_from, z_pos_from), speed)
	if is_moving_by_path:
		is_moving_forward = false

func _on_area_3d_body_entered(body: Node3D) -> void:
	pass # Replace with function body.

func _process(delta: float) -> void:
	move_forward(delta)
