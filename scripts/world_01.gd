extends Node2D

@onready var player: CharacterBody2D = $player
@onready var player_scene = preload("res://actors/player.tscn")
@onready var camera: Camera2D = $camera
@onready var control: Control = $HUD/Control

func _ready():
	Globals.player = player
	Globals.player.follow_camera(camera)
	Globals.player.player_has_died.connect(reload_game)
	control.time_is_up.connect(reload_game)
	Globals.coins = 0
	Globals.score = 0
	Globals.player_lifes = 3

func _on_spike_area_body_entered(body: Node2D) -> void:
	if body.name == "player" &&  body.has_method("take_damage"):
		body.take_damage(Vector2(0,-250))

func reload_game():
	await get_tree().create_timer(1.0).timeout
	var player = player_scene.instantiate()
	add_child(player)
	Globals.player = player
	Globals.player.follow_camera(camera)
	Globals.player.player_has_died.connect(reload_game)
	Globals.coins = 0
	Globals.score = 0
	Globals.player_lifes = 3
	Globals.respawn_player()
	
	
	#get_tree().reload_current_scene()
