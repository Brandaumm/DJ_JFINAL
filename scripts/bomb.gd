extends RigidBody2D

const EXPLOSION = preload("uid://d15xqw85idyh6")
@onready var collision: CollisionShape2D = $collision

func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_body_entered(body: Node) -> void:
	if body.name == "player":
		body.take_damage()
	visible=false
	var explosion_instance  = EXPLOSION.instantiate()
	get_parent().add_child(explosion_instance)
	explosion_instance.global_position = global_position
	collision.set_deferred("disabled", true)
	await explosion_instance.animation_finished
	queue_free()
