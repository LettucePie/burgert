extends AudioStreamPlayer
class_name IngredientSFX

@export var main_sfx : AudioStreamWAV
@export var scratches : Array[AudioStreamWAV]


func return_random_sfx() -> AudioStreamWAV:
	var result = main_sfx
	if randf() > 0.5:
		result = scratches.pick_random()
	return result


func _ready() -> void:
	stream = return_random_sfx()
