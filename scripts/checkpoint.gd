extends Area2D
@onready var anim: AnimatedSprite2D = $anim
@onready var marker_2d: Marker2D = $Marker2D

var is_active = false

func _on_body_entered(body: Node2D) -> void:
	if body.name != "player" or is_active:
		return
	activate_checkponit()
	
func activate_checkponit():
	Globals.current_checkpoint = marker_2d
	anim.play("raising")
	is_active = true
	


func _on_anim_animation_finished() -> void:
	if anim.animation == "raising":
		anim.play("checked")
