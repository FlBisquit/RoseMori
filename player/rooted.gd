extends Control

@export var opacity = 0.2
@export var scroll_speed = 0.1
var pulsation_offset :=Vector2.ZERO
var tween: Tween
# Called when the node enters the scene tree for the first time.
@onready var texture_rect: TextureRect = $TextureRect

var shader

func _ready() -> void:
	shader = ShaderMaterial.new()
	shader.shader = preload('res://player/texture_scroll.gdshader')
	texture_rect.material = shader
func pulsating():
	$TextureRect.visible = true

func _process(delta: float) -> void:
	pulsation_offset.x += scroll_speed * delta
	shader.set_shader_parameter("offset",pulsation_offset)
