extends CSGBox3D

@onready var morgo_music: AudioStreamPlayer = $"../../OtherNodes/MorgoMusic"
@onready var animation_player: AnimationPlayer = $"../../Environtment/TRAIN/AnimationPlayer"
@onready var main_hall_anim_player: AnimationPlayer = $"../MainHall/MainHallAnimPlayer"

func _on_area_3d_body_entered(_body: Node3D) -> void:
	$"../../OtherNodes/BackgroundMusic".stop()
	$"../../OtherNodes/FirstEntrance".stop()
	
	morgo_music.play()
	
	get_tree().create_timer(20).timeout.connect(goback)
	

func goback() -> void:
	global.player.queue_free()
	main_hall_anim_player.play_backwards("shadow")
	morgo_music.stop()
	animation_player.play("arrive")
	


func _on_animation_player_animation_finished(anim_name: StringName) -> void:
	if anim_name == "arrive":
		scene_loader.load_map(scene_loader.map_list.outro)
