extends Node3D

@onready var animation_player: AnimationPlayer = $AnimationPlayer

func _on_area_3d_body_entered(_body: Node3D) -> void:
	animation_player.play("open")
	

func _on_area_3d_body_exited(_body: Node3D) -> void:
	animation_player.play_backwards("open")
	
