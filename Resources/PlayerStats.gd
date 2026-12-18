extends Resource
class_name PlayerStats

@export var continued : bool
@export var maxsanity = 100
@export var maxmana = 100
@export var sanity = maxsanity
@export var mana = maxmana
@export var char_pos : Vector2
@export var base_action_points = 5 #default amount, to be set after every turn in fight.
@export var flair : int = 1
@export var buff : int = 1
@export var nrg : int = 1
@export var aura : int = 1
@export var toughness : int = 1
@export var learned_magics = []
@export var equipped_magics = ["res://Scenes/fireball.tscn"]
@export var learned_poses = ["res://Scenes/rest_pose.tscn"]
@export var equipped_poses = ["res://Scenes/rest_pose.tscn"]
@export var skillpoints = 1
@export var inventory = ["crap skateboard"]
@export var learned_skate_trix = ["Ollie", "Kickflip"]
@export var equipped_skate_trix = ["Ollie", "Kickflip"]
