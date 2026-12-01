extends Node3D

@onready var explowers_heart: Node3D = $"explowers heart"
@onready var heart_light: AreaLight3D = $"explowers heart/heart_light"
@onready var static_body_3d: StaticBody3D = $StaticBody3D
@onready var heart_beat_sound: AudioStreamPlayer3D = $AudioStreamPlayer3D

var is_warned = false
var exploded = false
var tween: Tween

func explode():
	if exploded:
		return
	exploded = true
	explowers_heart.queue_free()
func heart_beat(state):
	if exploded: 
		return
	if state:
		if tween and tween.is_running():
			return
		tween = create_tween()
		tween.set_loops()
		tween.tween_property(explowers_heart,'scale', Vector3(0.15,0.15,0.15), 0.5)
		heart_light.light_energy = 15.0
		tween.tween_property(explowers_heart,'scale', Vector3(0.1,0.1,0.1), 0.5)
		heart_light.light_energy = 5
	else:
		if tween and tween.is_running():
			tween.kill()
			tween = null
func _process(delta: float) -> void:
	heart_beat(is_warned)


func _on_trigger_zone_body_entered(body: Node3D) -> void:
	if body.name == "zombie":
		if !exploded:
			explode()
			var dir = body.global_position - explowers_heart.global_position
			dir.y = 0
			dir = dir.normalized()
			
			body.knockback = dir * 15.0


func _on_warning_zone_body_entered(body: Node3D) -> void:
	if body.name == "zombie":
		if exploded:
			heart_beat_sound.stop()
			return
		is_warned = true
		heart_beat_sound.play()
		#print("d")


func _on_warning_zone_body_exited(body: Node3D) -> void:
	if body.name == "zombie":
		is_warned = false
