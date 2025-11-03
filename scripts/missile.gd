extends AnimatableBody2D

const SPEED := 100
const EXPLOSION := preload("uid://d15xqw85idyh6")
@onready var sprite_2d: Sprite2D = $Sprite2D
@onready var missile_collision: CollisionShape2D = $missile_collision
@onready var collision: CollisionShape2D = $collision_detection/collision


var velocity := Vector2.ZERO
var direction := -1


func _process(delta: float) -> void:
	velocity.x = SPEED * direction * delta
	move_and_collide(velocity)

func set_direction(dir):
	direction = dir
	if direction == 1:
		sprite_2d.flip_h = true
	else:
		sprite_2d.flip_h = false



func _on_collision_detection_body_entered(body: Node2D) -> void:
	if body.name == "player":
		body.take_damage()
	visible=false
	var explosion_instance  = EXPLOSION.instantiate()
	get_parent().add_child(explosion_instance)
	explosion_instance.global_position = global_position
	missile_collision.set_deferred("disabled",true)
	collision.set_deferred("disabled",true)
	await explosion_instance.animation_finished
	queue_free()
