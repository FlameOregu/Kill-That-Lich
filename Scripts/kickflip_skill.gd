extends Button
var title = "Kickflip"
var desc = "↑ ↓ → ← - Base Damage (40), A basic pop, flick and a catch! Landing sold separately."
var skilldir = "Kickflip"
var skilltype = "Skate Trix"
var cost = 0

var learnbutton : Button

var titlelabel : Label
var desclabel : Label

func _ready() -> void:
	titlelabel = $"../../Node Desc Panel/Title Panel/Title Text"
	desclabel = $"../../Node Desc Panel/Description Panel/Description Text"
	learnbutton = $"../../Node Desc Panel/Learn"

func _on_button_down() -> void:
	learnbutton.grab_focus()

func _on_focus_entered() -> void:
	titlelabel.text = title
	desclabel.text = desc
	if skilldir in GlobalSignals.learned_skate_trix:
		learnbutton.text = "Learned"
	else:
		learnbutton.text = "Learn"
		learnbutton.skilldir = skilldir
		learnbutton.skillcost = cost
		learnbutton.skilltype = skilltype
