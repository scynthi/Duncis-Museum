extends Node3D

@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var audio_stream_player: AudioStreamPlayer = $AnimationPlayer/AudioStreamPlayer


func _on_timer_timeout() -> void:
	animation_player.play("traveling")
	audio_stream_player.playing = true
	
