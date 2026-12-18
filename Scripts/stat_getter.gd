extends Node
@export var flair : Node
@export var nrg : Node
@export var buff : Node
@export var aura : Node
@export var tough : Node
@export var equipped_board : Node
@export var equipped_armour : Node
@export var sanity : Node
@export var mana : Node

func _on_stat_show() -> void:
	flair.text = "Flair: " + str(GlobalStats.stats.flair)
	nrg.text = "NRG: " + str(GlobalStats.stats.nrg)
	buff.text = "Buff: " + str(GlobalStats.stats.buff)
	aura.text = "Aura: " + str(GlobalStats.stats.aura)
	tough.text = "Tough: " + str(GlobalStats.stats.toughness)
	sanity.text = "Sanity: {sanity}/{maxsanity}".format({"sanity" : GlobalStats.stats.sanity, "maxsanity" : GlobalStats.stats.maxsanity})
	mana.text = "Mana: {mana} /{maxmana}".format({"mana" : GlobalStats.stats.mana, "maxmana" : GlobalStats.stats.maxmana})
	#add equipped board and armour when equipment tracking is fully implemented
