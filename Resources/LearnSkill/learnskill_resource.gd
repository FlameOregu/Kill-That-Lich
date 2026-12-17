extends Resource
class_name LearnSkill
@export var title : String = ""
@export_multiline var desc : String = ""
@export_file("*.tscn") var skilldir : String = ""
@export_enum("Magicks", "Skate Trix", "Poses", "Traits") var skilltype : String = ""
@export var cost : int = 0
