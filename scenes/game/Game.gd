extends Node
@onready var player: Player = $player
@onready var best_label: Label = $MarginContainer/BestLabel


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	get_tree().paused=false# Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func restartgame()->void:
	#get_tree().reload_current_scene()
	get_tree().call_deferred("reload_current_scene")

func _on_deathplane_body_entered(body: Node3D) -> void:
	if body is Player:#if u use is we give class(Player) to compare ....if u use == we give variable (player)
		print("restart")
		Signalhub.emit_game_over()
		get_tree().paused=true
