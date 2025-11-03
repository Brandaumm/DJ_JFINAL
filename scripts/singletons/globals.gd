extends Node

signal coins_updated
signal score_updated
signal life_updated

var coins := 0

var score := 0

var player_lifes := 3

var player = null

var current_checkpoint = null

func respawn_player():
	if current_checkpoint != null:
		player.global_position = current_checkpoint.global_position
