extends Node2D
var target_pos : Vector2
var target : Vector2
@export var speed : float #0.6 is medium/fast
@export var toughness : int = 1
var duration = 20
var locked_on = false

func _process(delta):
	self.visible = true
	translate(target_pos * speed * delta)
	if locked_on == false:
		target_pos = (target - global_position) #USE THE GOD DAMN TARGET AND TARGET POS
		self.look_at(target) #use target for looking, target pos for translate
		locked_on = true
	duration -= delta
	if duration < 0:
		queue_free()

func _on_area_entered(area: Area2D) -> void:
	if area.name == "hurtbox":
		queue_free()

func _ready():
	self.visible = false
	GlobalSignals.connect("dirbullet_targ", Callable(self, "_targetting"))
	
func _targetting(location : Vector2):
	target = location
