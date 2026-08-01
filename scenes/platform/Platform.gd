extends StaticBody3D
class_name Platform
#signal new_platform(platform_pos:Vector3)
var hit_player:bool=false
const WAIT_TIME:float=4
const WAIT_TIME_VAR:float=1.5

@onready var timer: Timer = $Timer
@onready var animation_player: AnimationPlayer = $AnimationPlayer

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	timer.wait_time=WAIT_TIME
	timer.wait_time+=randf_range(-WAIT_TIME_VAR,WAIT_TIME_VAR)
	print(timer.wait_time)
	

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass



func _on_player_detector_body_entered(body: Node3D) -> void:
	if body is Player and !hit_player:
		print("timerstart")
		$Timer.start()
		hit_player=true# Replace with function body.
		#new_platform.emit(global_position)
		Signalhub.emit_new_platform(global_position)

func _on_timer_timeout() -> void:
	animation_player.play("vanish")# Replace with function body.


func _on_animation_player_animation_finished(anim_name: StringName) -> void:
	queue_free() # Replace with function body.
