extends Button

func _on_focus_entered() -> void:
	$"../Button Beep".play()

func _on_button_down() -> void:
	GlobalSignals.continued = true
	GlobalStats._load_stats()
	get_tree().change_scene_to_file("res://Scenes/Game.tscn")
