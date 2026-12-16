extends Node
@export var flair : Node
@export var nrg : Node
@export var buff : Node
@export var aura : Node
@export var tough : Node

func _on_stat_show() -> void:
	flair.text = "Flair: " + str(GlobalSignals.flair)
	nrg.text = "NRG: " + str(GlobalSignals.nrg)
	buff.text = "Buff: " + str(GlobalSignals.buff)
	aura.text = "Aura: " + str(GlobalSignals.aura)
	tough.text = "Tough: " + str(GlobalSignals.toughness)
	#add equipped board and armour when equipment tracking is fully implemented
