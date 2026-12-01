extends Node3D

@onready var zombie: CharacterBody3D = $entities/zombie
var rng = RandomNumberGenerator.new()
@onready var seizure_cd: Timer = $seizure_cd

func _ready() -> void:
	start_seizure()

func start_seizure():
	if seizure_cd.is_processing():
		return
		
	var seizure_rate = rng.randf_range(6.0, 12.0)
	seizure_cd.wait_time = seizure_rate 
	seizure_cd.start()


func _on_seizure_cd_timeout() -> void:
	zombie.seizure_()
