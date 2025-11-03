extends CharacterBody2D

@onready var wall_detector: RayCast2D = $wall_detector
@onready var sprite: Sprite2D = $sprite
@onready var missile_point: Marker2D = %missile_point
@onready var bomb_point: Marker2D = %bomb_point
@onready var anim_tree: AnimationTree = $anim_tree

@onready var state_machine = anim_tree["parameters/playback"]

@export var boss_instance : PackedScene
func _ready():
	set_physics_process(false)
	


const MISSILE := preload("uid://plvc2pykl4i0")
const BOMB := preload("uid://bqkfoorawe16r")
const SPEED = 5000.0

var direction = -1
var turn_count := 0
var missile_count := 0
var bomb_count := 0 
var can_launch_missile := true
var can_launch_bomb:=true
var player_hit := false
var boss_life := 3

func _physics_process(delta: float) -> void:
	
	if wall_detector.is_colliding():
		direction *= -1
		wall_detector.scale.x *= -1
		turn_count += 1
	
	match state_machine.get_current_node():
		"moving":
			$hurtbox/CollisionShape2D.set_deferred("disabled", true)

			if direction == 1:
				velocity.x = SPEED * delta
				sprite.flip_h = true
			else:
				velocity.x = -SPEED * delta
				sprite.flip_h = false

		"missile_attack":
			velocity.x = 0
			await get_tree().create_timer(2.0).timeout
			if can_launch_missile:
				launch_missile()
				can_launch_missile = false
		"hide_bomb":
			velocity.x = 0
			await get_tree().create_timer(2.0).timeout
			if can_launch_bomb:
				throw_bomb()
				can_launch_bomb = false
		"vunerable":
			can_launch_missile = false
			can_launch_bomb = false
			await get_tree().create_timer(2.0).timeout
			player_hit = false
			$hurtbox/CollisionShape2D.set_deferred("disabled", false)

	if turn_count <= 2:
		anim_tree.set("parameters/conditions/can_move", true)
		anim_tree.set("parameters/conditions/time_missile", true)
	elif missile_count >= 4:
		anim_tree.set("parameters/conditions/time_bomb", true)
		missile_count = 0
	elif bomb_count >= 3:
		anim_tree.set("parameters/conditions/is_vulnerable", true)
	else:
		anim_tree.set("parameters/conditions/can_move", false)
		anim_tree.set("parameters/conditions/is_vulnerable", false)
		anim_tree.set("parameters/conditions/time_bomb", false)
		anim_tree.set("parameters/conditions/time_missile",true)
	
	if boss_life <=0:
		state_machine.travel("death")
		

	move_and_slide()
func throw_bomb():
	if bomb_count <=3:
		var bomb_instance = BOMB.instantiate()
		add_sibling(bomb_instance)
		bomb_instance.global_position = bomb_point.global_position
		bomb_instance.apply_impulse(Vector2(randi_range(direction * 30, direction * 200), randi_range(-200,-400)))
		$bomb_cooldown.start()
		bomb_count+=1

func _on_bomb_cooldown_timeout() -> void:
	can_launch_bomb = true
	
func launch_missile():
	if missile_count <= 4:
		var missile_instance = MISSILE.instantiate()
		add_sibling(missile_instance)
		missile_instance.global_position = missile_point.global_position
		missile_instance.set_direction(direction)
		$missile_cooldown.start()
	
		missile_count += 1

func _on_missile_cooldown_timeout() -> void:
	can_launch_missile = true


func _on_player_detector_body_entered(body: Node2D) -> void:
	set_physics_process(true)


func _on_hurtbox_body_entered(body: Node2D) -> void:
	body.velocity = Vector2(50,-50)
	boss_life -= 1
	player_hit = true
	turn_count = 0
	print("player hit me")
	
func create_lose_boss():
	var boss_scene = boss_instance.instantiate()
	add_child(boss_scene)
	boss_scene.global_position = position
