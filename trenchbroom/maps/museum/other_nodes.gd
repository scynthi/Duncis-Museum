extends Node

@onready var arrived_music: AudioStreamPlayer = $ArrivedMusic
@onready var background_music: AudioStreamPlayer = $BackgroundMusic


func _on_arrived_timer_timeout() -> void:
	arrived_music.play()
	

func _on_first_entrance_finished() -> void:
	background_music.play()
	
