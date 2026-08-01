extends Node


@export var platform_scenes: Array[PackedScene]#inputs a tscn file in the inspector
@onready var platform_3_layer: Platform = $platform3layer

signal new_platform_position(platform_position:Vector3)


const OFFSET_UP:Vector2=Vector2(2.5,4)
const OFFSET_SIDE:Vector2=Vector2(1.7,3.7)

func _ready() -> void:
	Signalhub.emit_spawner_loaded(platform_3_layer.position.y)


func _enter_tree() -> void:
	Signalhub.new_platform.connect(_on_new_platform)



func get_offset(offset:Vector2)->float:
	if randf()<.5:
		return randf_range(-offset.x,-offset.y)
	else:
		return randf_range(offset.y,offset.x)



func spawn_platform(old_platform_position:Vector3)->void:
	if platform_scenes.size()==0:
		return
	var platform_scene=platform_scenes.pick_random()
	var new_platform: Platform= platform_scene.instantiate()
	var new_y=randf_range(OFFSET_UP.x,OFFSET_UP.y)
	var new_x=get_offset(OFFSET_SIDE)
	var new_z=get_offset(OFFSET_SIDE)
	add_child(new_platform)
	
	new_platform.global_position=old_platform_position+ Vector3(new_x,new_y,new_z)
	#new_platform.new_platform.connect(_on_new_platform)
	print("platform:",new_platform.global_position)
	var position_vector=new_platform.global_position-old_platform_position
	new_platform_position.emit(new_platform.global_position)
	
	
func _on_new_platform(platform_pos: Vector3) -> void:
	spawn_platform(platform_pos)#this platform_pos is emitted by the platform as its position check the code
