extends Button
@export var SkillData : LearnSkill
var title : String
var desc : String
var skilldir : String
var skilltype : String
var cost : int
var learnbutton : Button
var titlelabel : Label
var desclabel : Label

func _ready() -> void:
	titlelabel = $"../../Node Desc Panel/Title Panel/Title Text"
	desclabel = $"../../Node Desc Panel/Description Panel/Description Text"
	learnbutton = $"../../Node Desc Panel/Learn"
	title = SkillData.title
	desc = SkillData.desc
	skilldir = SkillData.skilldir
	skilltype = SkillData.skilltype
	cost = SkillData.cost

func _on_button_down() -> void:
	learnbutton.grab_focus()

func _on_focus_entered() -> void:
	titlelabel.text = title
	desclabel.text = desc
	if skilltype == "Skate Trix" and title in GlobalStats.stats.learned_skate_trix: #in case a skate trick is named the same as a pose or magic
			learnbutton.text = "Learned"
	elif skilltype == "Magicks" and skilldir in GlobalStats.stats.learned_magics: #same as line 25
			learnbutton.text = "Learned"
	elif skilltype == "Poses" and skilldir in GlobalStats.stats.learned_poses: #same as line 25
		learnbutton.text = "Learned"
	else: #if the skill isn't learned yet, display info
		learnbutton.text = "Learn"
		learnbutton.Skill = SkillData
