extends Node

var max_level = 1
const SAVE_PATH = 'user://save.cfg'

func save():
	var config = ConfigFile.new()
	config.set_value("progress", "max_level", max_level)
	config.save(SAVE_PATH)

func load():
	var config = ConfigFile.new()
	var error = config.load(SAVE_PATH)
	if error ==OK:
		max_level = config.get_value("progress","max_level", 1)
	else:
		max_level = 1
