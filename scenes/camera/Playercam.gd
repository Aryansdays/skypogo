extends Camera3D
var base_position: Vector3

@export var buffer :Vector3=Vector3(4,2,0)
@export var smooth_speed:float=2

@onready var playercam: Camera3D = $"."

func _on_new_platform(platform_pos: Vector3) -> void:
	base_position+=platform_pos
	print("camera",playercam.global_position)
	
func _enter_tree() -> void:
	Signalhub.new_platform.connect(_on_spawner_new_platform_position)


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	base_position=position # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	position=position.lerp(base_position,smooth_speed*delta)


func _on_spawner_new_platform_position(platform_position: Vector3) -> void:
	base_position=platform_position+buffer
	 # Replace with function body.
