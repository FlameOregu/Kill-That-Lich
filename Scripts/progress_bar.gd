extends TextureProgressBar
@export var battlecharacter: Player

func _on_character_health_changed():
	value = battlecharacter.currenthealth

func _ready():
	value = GlobalStats.stats.sanity
	max_value = GlobalStats.stats.maxsanity
