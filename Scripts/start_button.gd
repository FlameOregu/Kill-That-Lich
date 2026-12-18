extends Button

func _ready():
	grab_focus()

func _on_focus_entered() -> void:
	$"../Button Beep".play()

func _start():
	GlobalStats._load_stats()
	get_tree().change_scene_to_file("res://Scenes/Game.tscn")

func _on_button_down() -> void:
	_start()
