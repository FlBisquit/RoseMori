extends Camera3D

var is_shaking := false

@onready var eyes: ColorRect = $"../../Control/eyes"

func wake_up():
	var tween = create_tween()
	tween.set_parallel(true	)
	tween.tween_property(self, 'fov', 100.0, 0.5)
	tween.tween_property(eyes, 'self_modulate:a', 0.0 , 0.5)

func close_eyes():
	var tween = create_tween()
	tween.set_parallel(true	)
	tween.tween_property(self ,'fov',75.0, 0.2)
	tween.tween_property(eyes,'self_modulate:a', 1.0, 0.2)
	await tween.finished
func shake_pos(intensity:float = 0.02, duration: float = 0.25):
	if not is_inside_tree():
		return
	if is_shaking: return
	is_shaking = true
	
	var time_left := duration
	var start_position = position
	
	while time_left > 0:
		var offset := Vector3(randf_range(-intensity, intensity), randf_range(-intensity, intensity) , 0.0)
		
		position = start_position + offset
		time_left -= get_process_delta_time()
		
		await get_tree().process_frame
		if not is_inside_tree():
			return
	
	position = start_position
	is_shaking = false
