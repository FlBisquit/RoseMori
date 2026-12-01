extends Node3D

@export var path: PathFollow3D
@onready var zombie: CharacterBody3D = $"../../../zombie"

#var tween: Tween
@export var step_len = 15.0
@onready var eye: BoneAttachment3D = $eye_monster/Armature/Skeleton3D/eye
@onready var cube: MeshInstance3D = $eye_monster/Armature/Skeleton3D/Cube
@onready var step_cd: Timer = $step_cd
@onready var scream: AudioStreamPlayer = $scream
@onready var crack: AudioStreamPlayer = $crack


func step():
	#tween = create_tween()
	#tween.tween_property(path,'progress', path.progress+step_len,0.5)
	scream.play()
	step_len += 0.9
func _process(delta: float) -> void:
	path.progress += delta * step_len
	if step_cd.is_stopped():
		step_cd.wait_time -= 0.5
		step_cd.start()


func _on_step_cd_timeout() -> void:
	step()


func _on_area_3d_body_entered(body: Node3D) -> void:
	if body.name == "zombie" or body.name == "dummy":
		zombie.die()
		
