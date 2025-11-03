extends CharacterBody2D
class_name EnemyBase


@onready var anim := $anim

var wall_detector
var texture

const SPEED = 700.0
const JUMP_VELOCITY = -400.0

var direction := -1

var can_spawn = false
var spawn_instance : PackedScene = null
var spawn_instance_position

func _apply_gravity(delta):
	if not is_on_floor():
		velocity += get_gravity() * delta

func movement(delta):
	velocity.x = direction * SPEED * delta
	move_and_slide()
	
func flip_direction():
		if wall_detector.is_colliding():
			direction *= -1
			wall_detector.scale.x *= -1
	
		if direction == 1:
			texture.flip_h = true
		else:
			texture.flip_h = false
			
		
func kill_ground_enemy(anim_name: StringName) -> void:
		kill_and_score()
		
func kill_air_enemy() -> void:
	kill_and_score()
	
func spawn_new_enemy():
	var instance_scene = spawn_instance.instantiate()
	get_tree().root.add_child(instance_scene)
	instance_scene.global_position = spawn_instance_position.global_position
	
func kill_and_score():
	Globals.score +=100
	if can_spawn:
		spawn_new_enemy()
		get_parent().queue_free()
	else:
		queue_free()
	

	
