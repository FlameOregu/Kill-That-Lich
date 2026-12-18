extends CharacterBody2D
class_name Player
@export var basespeed = 350 #character's normal speed before affected by changes
var speed : int = basespeed #this is the variable to change for temp speed changes
var direction:Vector2
var maxhealth
var maxmana
var currentmana
var currenthealth
var toughness : int
var toughnessMult : float
var base_action_points = GlobalStats.stats.base_action_points
var action_points = base_action_points
var invincible = false
var infight : bool
var damage_mult : bool
var style_points
signal manachanged(currentmana, battlemaxmana)
signal on_character_moving(is_moving:bool)
signal healthChanged
signal parry #currently, just sends out parry sound signal
signal hurt #currently, just sends out hurt sound signal

func _enter_tree() -> void:
	GlobalSignals.character = self
	_on_ap_change(0) #updates the text of the action points
	maxhealth = GlobalStats.stats.maxsanity
	maxmana = GlobalStats.stats.maxmana
	currenthealth = GlobalStats.stats.sanity
	currentmana = GlobalStats.stats.mana
	toughness = GlobalStats.stats.toughness

func _process(_delta):
	direction = Input.get_vector("left","right","up","down")
	if !direction.is_zero_approx():
		on_character_moving.emit(true)
	elif direction.is_zero_approx():
		on_character_moving.emit(false)

func _physics_process(_delta):
	velocity = direction * speed
	move_and_slide()
	GlobalSignals.emit_signal("player_position", global_position)

func _on_hurtbox_area_entered(area):
	if $Parrying.parry == true:
		$Parrying.parrycd = false
		parry.emit()
	if area.name == "hitbox" and invincible == false:
		var bulletToughness = request_toughness(area.get_parent())
		toughnessMult = toughness_calc(bulletToughness)
		_gethurt()

func request_toughness(bullet:Node2D) -> int:
	var bulletToughness = bullet.toughness
	return bulletToughness

func toughness_calc(bulletToughness:int) -> float:
	var toughnessDifference: float = toughness - bulletToughness
	var toughnessMultiplier : float
	toughnessDifference *= -1
	toughnessMultiplier = 2**toughnessDifference
	return toughnessMultiplier
	

func _gethurt():
	var damage = floor(10 * toughnessMult)
	_on_healthchange(damage)
	if currenthealth <= 0:
		_deathscreen()
	else:
		hurt.emit()
		invincible = true
		$"Character Sprite".self_modulate.a = 0.5
		await get_tree().create_timer(0.55).timeout
		invincible = false
		$"Character Sprite".self_modulate.a = 255

	
func _on_endfight() -> void:
	action_points = base_action_points
	_on_ap_change(0)
	invincible = true
	infight = false

func _on_engage() -> void:#start the fight phase
	$Parrying.parrycd = false
	$Parrying.parry = false
	invincible = false
	infight = true
	global_position = Vector2(560, 440)

func _on_manachange(cost: int) -> void:
	currentmana -= cost
	manachanged.emit(currentmana, maxmana)

func _on_healthchange(damage : int):
	currenthealth -= damage
	healthChanged.emit()

func _on_ap_change(cost : int):
	action_points -= cost
	$"../../Action Points".text = "Action Points: " + str(action_points)

func _on_endbattle() -> void:
	GlobalSignals.emit_signal("battlestats", currenthealth, maxhealth, currentmana, maxmana)

func _deathscreen():
	get_tree().change_scene_to_file("res://Scenes/death.tscn")
