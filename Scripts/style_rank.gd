extends Label
var style_rank : String = "F"
var style_points : int = 0
var styling : bool
var battleflair : int #flair stat of character, makes getting style easier
@export var style_time : ProgressBar
@export var style_timer : Timer
var rank_thresholds = { #minimum to meet for each rank
	"F": 50,
	"E": 150,
	"D": 450,
	"C": 1350,
	"B": 4050,
	"A": 12150,
	"S": 36450
}
signal style #updates the attack node style for the damage mult
signal style_pts #style points label

func _ready():
	battleflair = GlobalStats.stats.flair
	battleflair = snapped(battleflair, 5) #battleflair is a multiple of 5 to increase the curve for the style calculation less linearly
	if battleflair > GlobalStats.stats.flair: #rounds down to closest 5 below itself
		battleflair -= 5

func _on_attack(damage) -> void:
	styling = true
	style_points += damage + (GlobalStats.stats.flair * (15 + battleflair)) #e.g 10 + (1 * (15 + 0)) = 25 for damage of 10 and flair stat of 1, 70 at flair 4, 110 at flair of 5
	if style_points >= rank_thresholds[style_rank]: #if the style points meet the req of moving to the next rank
		for rank in rank_thresholds: #finds which rank is the next one
			if style_points >= rank_thresholds[rank]:
				style_rank = rank
			else:
				break
	style.emit(style_rank)
	style_pts.emit(style_points)
	style_timer.start()
	self.text = style_rank

func _process(_delta: float) -> void:
	if styling == true:
		style_time.value = style_timer.time_left

func _on_style_timer_timeout() -> void: #when the time runs out to keep the style up
	if style_rank == "F":
		style_points = 0
		styling = false
	else:
		style_points = rank_thresholds[style_rank]
		style_points = style_points / 3
		style_rank = rank_thresholds.find_key(style_points)
		style_timer.start()
	style_pts.emit(style_points)
	self.text = style_rank
