extends Node2D

#Main gameplay vars
var main_note : bool = false
var sub_note : bool = false
var perfect_count : int = 0
var good_count : int = 0
var miss_count : int = 0
@onready var area_2d: Area2D = $Detector/Area2D
@onready var judgement_line: Node2D = $Detector/JudgementLine
@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var sfx: AnimationPlayer = $sfx
@onready var note_clear: Area2D = $NoteClear
@export var perfect : int = 100
@export var good : int = 25
@export var miss : int = -10
@onready var results: Timer = $Events/Results
signal hit(accuracy_text : String, score : int)
signal missed(accuracy_text : String, score : int)
	
func _ready() -> void:
	note_clear.missed.connect(note_missed)
	miss_count += 1
	
func note_missed():
	sfx.play("MissSFX")
	print("MISSED")
	missed.emit("Miss", miss)
	hit.emit("Miss", miss)
#Note clicky
func _input(event: InputEvent) -> void:
	if event.is_action_pressed("Main"):
		main_note = true
	else:
		main_note = false
		
	if event.is_action_pressed("Sub"):
		sub_note = true
	else:
		sub_note = false
		
#Note get clicky infor
func _process(_delta: float) -> void:
	for x in area_2d.get_overlapping_areas():
		if x.get_parent().can_score == true:
			if main_note == true and x.name.contains("MainNote"):
				var tween = create_tween()
				var clear = x.get_parent()
				judgement_line.animation_player.play("Hit")
				print("HIT")
				send_to_ui(x)
				x.get_parent().can_score = false
				tween.tween_property(x.get_parent(), "modulate:a", 0, 0.05)
				tween.tween_callback(clear.queue_free)
			if sub_note == true and x.name.contains("SubNote"):
				var tween = create_tween()
				var clear = x.get_parent()
				judgement_line.animation_player.play("Hit")
				print("HIT2")
				send_to_ui(x)
				x.get_parent().can_score = false
				tween.tween_property(x.get_parent(), "modulate:a", 0, 0.05)
				tween.tween_callback(clear.queue_free)
#Accuracy send to UI
func send_to_ui(area : Area2D):
	if area.name.contains("Perfect"):
		hit.emit("Perfect", perfect)
		perfect_count += 1
	elif area.name.contains("Good"):
		hit.emit("Good", good)
		good_count += 1
		
	
