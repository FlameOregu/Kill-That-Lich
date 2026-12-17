extends Button
@export var buttonbeep : Node2D
var Skill : LearnSkill
var title : String
var skilldir : String
var skillcost : int
var skilltype : String
signal cant
signal cando
signal beep

func _on_focus_entered() -> void:
	beep.emit()

func _on_button_down() -> void:
	if self.text == "Learn" and GlobalSignals.skillpoints >= Skill.cost:#success
		if Skill.skilltype == "Magicks":
			_learnmagic()
		elif Skill.skilltype == "Skate Trix":
			_learntrix()
	else:#fail
		cant.emit()

func _learnmagic():
	GlobalSignals.learned_magics.append(Skill.skilldir)
	GlobalSignals.skillpoints =- Skill.cost
	self.text = "Learned!"
	cando.emit()

func _learntrix():
	GlobalSignals.learned_skate_trix.append(Skill.title)
	GlobalSignals.skillpoints -= Skill.cost
	self.text = "learned!"
	cando.emit()

func _on_panel_node_skillshow() -> void:
	self.grab_focus()
