extends Node2D
var arrow_string : String
var current_atk : String
var last_atk : String
var damage = 0.0
var atk_repeat = 0
var skatecombo : Array #active 
var character : Node2D
var combo_active : bool
var stylemult : float = 1
var basedmg : int
var valid_trix = []
var trick_name : String
var trick_inputs : Array
var trick_basedmg : int
var key_to_arrow = {
	"up": "↑",
	"down": "↓",
	"left": "←",
	"right": "→"
	}
var ranks = {
	"F": 1,
	"E": 1.2,
	"D": 1.4,
	"C": 1.7,
	"B": 2.0,
	"A": 2.5,
	"S": 3.0
}
signal enemyhit(damage: int)
signal style
signal combo(combo: String) #sends combo text, and plays combo sound

func _ready():
	character = GlobalSignals.character
	for trick in GlobalStats.stats.equipped_skate_trix:
		valid_trix.append(SkateTrixDict.skate_trix_data.get(trick))

func _combostart():
	if Input.is_action_just_pressed("left") == true:
		skatecombo.append("left")
		arrow_string += key_to_arrow["left"]
	elif Input.is_action_just_pressed("right") == true:
		skatecombo.append("right")
		arrow_string += key_to_arrow["right"]
	elif Input.is_action_just_pressed("down") == true:
		skatecombo.append("down")
		arrow_string += key_to_arrow["down"]
	elif Input.is_action_just_pressed("up") == true:
		skatecombo.append("up")
		arrow_string += key_to_arrow["up"]
	$"../../Combo Arrows".text = arrow_string

func _trick_complete():
	for i in valid_trix: #iterates through all equipped tricks
		trick_inputs = i.get("Inputs")
		if skatecombo == trick_inputs: #if current inputs match one of the inputs of equipped trix
			trick_name = i.get("Name")
			trick_basedmg = i.get("Base DMG")
			
			current_atk = trick_name #name of atk
			if current_atk == last_atk: #if same attack as last attack
				atk_repeat += 1 #lowers dmg exponentially
			else:
				atk_repeat = 0 #resets atk repeat counter
			damage = trick_basedmg * max(1.0 -(atk_repeat * 0.2), 0.1) * stylemult #dmg calculation
			enemyhit.emit(damage) #enemy takes damage
			combo.emit(trick_name + "!\n" + str(damage) + "Dmg") #displays to user the dmg and name of atk
			style.emit(damage) #emits damage to style for style point calc
			last_atk = trick_name

func _input(event):
	if Input.is_action_just_pressed("interact") == true: #startcombo
		character.speed = 180
		combo_active = true
		skatecombo.clear()
	
	if combo_active == true:
		_combostart()
	
	if Input.is_action_just_released("interact") == true: #endcombo/attack
		_trick_complete()
		arrow_string = ""
		combo_active = false
		character.speed = character.basespeed

func _on_style(rank) -> void:
	stylemult = ranks[rank]
