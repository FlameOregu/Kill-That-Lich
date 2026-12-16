extends Node
signal player_position(location: Vector2)
signal dirbullet_targ(location : Vector2)
signal dialogue_terminal_finish
signal battlestats(sanitynew, maxsanitynew, mananew, maxmananew)
signal openmenu
signal closemenu
var continued : bool
var maxsanity = 100
var maxmana = 100
var sanity = maxsanity
var mana = maxmana
var battle = false
var char_pos
var base_action_points = 5 #default amount, to be set after every turn in fight.
var flair : int = 1
var buff : int = 1
var nrg : int = 1
var aura : int = 1
var toughness : int = 2
var learned_magics = ["res://Scenes/fireball.tscn"]
var equipped_magics = ["res://Scenes/fireball.tscn"]
var learned_poses = ["res://Scenes/rest_pose.tscn"]
var equipped_poses = ["res://Scenes/rest_pose.tscn"]
var save_path = "user://klc_savefile.save"
var skillpoints = 1
var inventory = ["crap skateboard"]
var enemy : Node = null
var character : Node = null
var learned_skate_trix = ["Ollie"]
var equipped_skate_trix = ["Ollie"]
func _ready():
	self.connect("battlestats", Callable(self, "_setstats"))

func _setstats(sanitynew, maxsanitynew, mananew, maxmananew):
	maxsanity = maxsanitynew
	sanity = sanitynew
	mana = mananew
	maxmana = maxmananew

func _save():
	var file = FileAccess.open(save_path, FileAccess.WRITE)
	file.store_var(var_to_str(char_pos))
	file.store_var(var_to_str(sanity))
	file.store_var(var_to_str(mana))
	file.store_var(var_to_str(maxsanity))
	file.store_var(var_to_str(maxmana))
	file.store_var(var_to_str(inventory))
	file.store_var(var_to_str(learned_skate_trix))
	file.store_var(var_to_str(equipped_skate_trix))
	file.store_var(var_to_str(learned_poses))
	file.store_var(var_to_str(equipped_poses))
	file.store_var(var_to_str(learned_magics))
	file.store_var(var_to_str(equipped_magics))
	file.store_var(var_to_str(skillpoints))
	file.store_var(var_to_str(base_action_points))
	file.store_var(var_to_str(flair))
	file.store_var(var_to_str(buff))
	file.store_var(var_to_str(nrg))
	file.store_var(var_to_str(aura))
	file.store_var(var_to_str(toughness))

func load_data():
	if FileAccess.file_exists(save_path):
		var file = FileAccess.open(save_path, FileAccess.READ)
		char_pos = str_to_var(file.get_var(true))
		sanity = str_to_var(file.get_var(true))
		mana = str_to_var(file.get_var(true))
		maxmana = str_to_var(file.get_var(true))
		maxsanity = str_to_var(file.get_var(true))
		inventory = str_to_var(file.get_var(true))
		learned_skate_trix = str_to_var(file.get_var(true))
		equipped_skate_trix = str_to_var(file.get_var(true))
		learned_poses = str_to_var(file.get_var(true))
		equipped_poses = str_to_var(file.get_var(true))
		learned_magics = str_to_var(file.get_var(true))
		equipped_magics = str_to_var(file.get_var(true))
		skillpoints = str_to_var(file.get_var(true))
		base_action_points = str_to_var(file.get_var(true))
		flair = str_to_var(file.get_var(true))
		buff = str_to_var(file.get_var(true))
		nrg = str_to_var(file.get_var(true))
		aura = str_to_var(file.get_var(true))
		toughness = str_to_var(file.get_var(true))
