extends Node3D

@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var audio_stream_player: AudioStreamPlayer = $AnimationPlayer/AudioStreamPlayer


func _on_timer_timeout() -> void:
	animation_player.play("traveling")
	audio_stream_player.playing = true
	


func _on_animation_player_animation_finished(_anim_name: StringName) -> void:
	scene_loader.load_map(scene_loader.map_list.museum)
	
