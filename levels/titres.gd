extends Camera3D

@onready var eyes: ColorRect = $Control/eyes
@onready var slides: Control = $Control/slides
@onready var slide_time: Timer = $Control/slide_time

@onready var slide_arr = [
	$Control/slides/ThanksForPlaying,
	$Control/slides/Rosemori
]

var current_slide := 0


func wake_up():
	var tween = create_tween()
	tween.set_parallel(true)
	tween.tween_property(self, "fov", 100.0, 0.5)
	tween.tween_property(eyes, "self_modulate:a", 0.0, 0.5)


func slide_show():
	if current_slide >= slide_arr.size():
		slide_time.stop()
		
		return

	var slide = slide_arr[current_slide]
	slide.show()
	slide.self_modulate.a = 1.0

	slide_time.start()


func _ready() -> void:
	slide_arr[0].self_modulate.a = 1.0
	slide_arr[1].self_modulate.a = 1.0
	slide_arr[0].show()
	slide_arr[1].show()
	wake_up()
	slide_show()


func _on_slide_time_timeout() -> void:
	var slide = slide_arr[current_slide]
	var tween = create_tween()
	tween.tween_property(slide, "self_modulate:a", 0.0, 1.0)
	await tween.finished
	slide.hide()
	current_slide += 1
	if current_slide >= slide_arr.size():
		slide_time.stop()
		return
	slide_show()
