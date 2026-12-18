extends Node
signal player_position(location: Vector2)
signal dirbullet_targ(location : Vector2)
signal dialogue_terminal_finish
signal battlestats(sanitynew, maxsanitynew, mananew, maxmananew)
signal openmenu
signal closemenu
var continued : bool
var battle = false
var learned_magics = []
var enemy : Node = null
var character : Node = null

func _ready():
	self.connect("battlestats", Callable(GlobalStats, "_setstats"))
