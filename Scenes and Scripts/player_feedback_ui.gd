extends VBoxContainer

var score : int = 0
var combogoal : int = 1000
@onready var accuracy: Label = $Accuracy
@onready var score_label: Label = $Score
@onready var main: Node2D = $"../../../.."
@onready var timer: Timer = $Accuracy/Timer
@export var scene_to_instance : PackedScene
@onready var sfx: AnimationPlayer = $"../../../../sfx"
	
func _ready() -> void:
	main.hit.connect(on_hit)
		
func on_hit(accuracy_text : String, points : int):
	accuracy.text = accuracy_text
	timer.start()
	score = score + points
	score_label.text = "Score: " + str(score)
	await timer.timeout
	accuracy.text = ""
	if score >= combogoal:
		combogoal += 1000
		print("COMBO")
		sfx.play("ComboSFX")
		
	
	
