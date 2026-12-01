extends Node3D

signal interacted
signal state_changed(is_active:bool)

var is_active = false

@onready var cog_1 = $cog_1
@onready var cog_2 = $cog_2
@onready var cog_3 = $cog_3
@onready var cpu_particles_3d: CPUParticles3D = $CPUParticles3D

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	cog_1.rotation.x +=0.1
	cog_2.rotation.x -=0.1
	if is_active:
		cog_3.rotation.x +=0.1

func _on_cog_2_placeholder_body_entered(body: Node3D) -> void:
	if body.name == "cog":
		body.queue_free()
		cog_2.visible = true
		is_active = true
		cpu_particles_3d.emitting = true
		interacted.emit()
		state_changed.emit(is_active)
