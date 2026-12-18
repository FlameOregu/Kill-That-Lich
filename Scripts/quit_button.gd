extends Button

func _on_focus_entered() -> void:
	$"../Button Beep".play()

func _on_button_down() -> void:
	get_tree().quit()
