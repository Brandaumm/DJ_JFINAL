extends Area2D
@onready var spikes: Sprite2D = $spikes
@onready var collision: CollisionShape2D = $collision

func _ready():
	collision.shape.size = spikes.get_rect().size
