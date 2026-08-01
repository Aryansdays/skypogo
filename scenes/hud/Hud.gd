extends Control

@onready var score_label: Label = $MarginContainer/ScoreLabel
@onready var best_label: Label = $MarginContainer/BestLabel
@onready var color_rect: ColorRect = $ColorRect
@onready var gameoverlabel: Label = $ColorRect/gameoverlabel

var current_score:int =0
var _hsr:HighScoreRes=HighScoreRes.load_or_create()

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("reload"):
		get_tree().reload_current_scene()

func _enter_tree() -> void:
	Signalhub.update_score.connect(new_height_reached)# Called when the node enters the scene tree for the first time.
	Signalhub.game_over.connect(game_over)




func _ready() -> void:
	best_label.text="Best : %05d"%int(_hsr.highscore)# Replace with function body.




func new_height_reached(height:float)->void:
	current_score=int(height)
	score_label.text="%05d"%current_score
	
func game_over()->void:
	if _hsr.check_and_update(current_score):
		gameoverlabel.text="                  Congratulations !!
		you have reached a new high score!!"
		color_rect.show()
	color_rect.show()# Called every frame. 'delta' is the elapsed time since the previous frame.



func _process(delta: float) -> void:
	pass
