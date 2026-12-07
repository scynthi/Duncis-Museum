extends CSGBox3D

@onready var main_hall_anim_player: AnimationPlayer = $MainHallAnimPlayer
@onready var first_entrance: AudioStreamPlayer = $"../../OtherNodes/FirstEntrance"

func _on_area_3d_body_entered(_body: Node3D) -> void:
	$"../../OtherNodes/ArrivedTimer".stop()
	$"../../OtherNodes/ArrivedMusic".stop()
	main_hall_anim_player.play("shadow")
	get_tree().create_timer(2).timeout.connect(func(): first_entrance.play())
	get_tree().create_timer(11.5).timeout.connect(func(): main_hall_anim_player.play("Lights"))
	
