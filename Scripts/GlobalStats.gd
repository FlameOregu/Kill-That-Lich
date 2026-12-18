extends Node
var stats : PlayerStats
const SAVE_PATH = "user://ktl_savefile.tres"

func _ready():
	_load_stats()

func _setstats(sanitynew, maxsanitynew, mananew, maxmananew):
	stats.maxsanity = maxsanitynew
	stats.sanity = sanitynew
	stats.mana = mananew
	stats.maxmana = maxmananew

func _load_stats():
	if FileAccess.file_exists(SAVE_PATH):
		stats = load(SAVE_PATH)
	else:
		stats = PlayerStats.new()

func _save_stats():
	ResourceSaver.save(stats, SAVE_PATH)
