extends Node3D

@export var scroll_speed = 0.1

var pulsation_offset :=Vector2.ZERO
@export var dont_rotate = false
@onready var cube: MeshInstance3D = $Cube

var shader:ShaderMaterial

func _ready() -> void:
	shader = cube.material_overlay as ShaderMaterial

func _process(delta: float) -> void:
	if !dont_rotate:
		cube.rotate_x(delta/2)
	pulsation_offset.x += scroll_speed * delta
	shader.set_shader_parameter("offset",pulsation_offset)
@onready var zombie: CharacterBody3D = $"../../zombie"

func kill(body):
	if body.name == "zombie" or body.name == "dummy":
		zombie.die()

func _on_area_3d_body_entered(body: Node3D) -> void:
	kill(body)


func _on_area_3d_2_body_entered(body: Node3D) -> void:
	kill(body)


func _on_area_3d_3_body_entered(body: Node3D) -> void:
	kill(body)


func _on_area_3d_4_body_entered(body: Node3D) -> void:
	kill(body)
