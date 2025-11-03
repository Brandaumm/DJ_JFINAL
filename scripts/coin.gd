extends Area2D

@onready var anim: AnimatedSprite2D = $anim
@onready var collision_shape_2d: CollisionShape2D = $CollisionShape2D
@onready var audio_stream_player: AudioStreamPlayer = $AudioStreamPlayer

var coins := 1

func _on_body_entered(body: Node2D) -> void:
	anim.play("collect")
	audio_stream_player.play()
	collision_shape_2d.queue_free()
	Globals.coins += coins


func _on_anim_animation_finished() -> void:
	queue_free()
