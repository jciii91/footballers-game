extends Node2D

const SPEED = 60

var direction = 0
@onready var ray_cast_left: RayCast2D = $RayCastLeft
@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D
@onready var player: Node = $"../../Player"

func _ready() -> void:
	animated_sprite.flip_h = true

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if player and direction == 0:
		var ram_eyeline: float = ray_cast_left.global_position.y
		var player_hitbox_bottom: float = player.global_position.y
		var player_hitbox_top: float = player_hitbox_bottom - 10.0

		var player_in_eyeline: bool = player_hitbox_top <= ram_eyeline and ram_eyeline <= player_hitbox_bottom
		var player_in_front: bool = player.global_position.x < global_position.x
		
		if (player_in_eyeline and player_in_front):
			direction = -1

	if ray_cast_left.is_colliding():
		direction = 0

	position.x += direction * SPEED * delta
