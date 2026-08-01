extends CharacterBody3D

class_name Player

var last_landed:float=0
var _start_height:float=0.0
var _best_height:float=0.0


const gravity:float=30.0
@export var jump_force:float=13
const rotate_speed:float=7
const move_speed:float=5
const LAND_BUFFER:float=1
const FALL_OFF_THR:float=-24
var was_on_floor:bool=false

@onready var player: Player = $"."
@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var land_effect: AudioStreamPlayer3D = $landEffect
@onready var long_fall: AudioStreamPlayer3D = $longFall


func update_best_height()->void:
	if position.y-_start_height>_best_height:
		_best_height=position.y-_start_height
		print(_best_height)
		Signalhub.emit_update_score(_best_height)

func _enter_tree() -> void:
	Signalhub.spawner_loaded.connect(_on_spawner_loaded)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	_start_height=position.y # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if player.is_on_floor() and !was_on_floor:
		land_effect.play()
	was_on_floor=player.is_on_floor()
func handle_animation()->void:
	animation_player.play("idle")
	if !player.is_on_floor():
		if velocity.y>0:
			animation_player.play("jump")
		elif velocity.y<0:
			
			animation_player.play("fall")
			if velocity.y<FALL_OFF_THR and !long_fall.playing:
				long_fall.play()
func handle_rotation(delta:float)->void:
	if Input.is_action_pressed("rotate_left"):
		rotate_y(rotate_speed*delta)
	if Input.is_action_pressed("rotate_right"):
		rotate_y(-rotate_speed*delta)
	
func handle_movement(delta:float)->void:
	if Input.is_action_pressed("forward"):
		animation_player.play("walk")
		player.position+=transform.basis.z*move_speed*delta
	if Input.is_action_pressed("back"):
		animation_player.play("walk")
		player.position+=transform.basis.z*-move_speed*delta
		
func handle_gravity(delta:float)->void:
	
	velocity.y-=gravity*delta
	if Input.is_action_just_pressed("jump") and player.is_on_floor()==true:
		
		velocity.y=jump_force
	

func _physics_process(delta: float) -> void:
	handle_movement(delta)
	handle_rotation(delta)
	move_and_slide()#inherited from characterbody 3d
	handle_animation()
	handle_gravity(delta)
	update_best_height()


func _on_spawner_loaded(y_pos:float)->void:
	last_landed=y_pos-LAND_BUFFER*2
