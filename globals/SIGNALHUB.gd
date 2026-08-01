extends Node


signal new_platform(platform_pos:Vector3)
signal spawner_loaded(y_position:float)
signal update_score(new_best:float)
signal game_over
func emit_new_platform(platform_pos:Vector3)->void:
	new_platform.emit(platform_pos)

func emit_spawner_loaded(y_position:float):
	spawner_loaded.emit(y_position)

func emit_update_score(new_best:float):
	update_score.emit(new_best)
func emit_game_over()->void:
	game_over.emit()
