extends Node3D

@onready var hint: VBoxContainer = $Control/Hint
@onready var aesthatic_player: AudioStreamPlayer = $AesthaticPlayer
@onready var depart_anim_player: AnimationPlayer = $DepartAnimPlayer

func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("space"):
		start()
		
	

func start() -> void:
	hint.hide()
	aesthatic_player.stop()
	depart_anim_player.play("depart")
	
	

func _on_depart_anim_player_animation_finished(_anim_name: StringName) -> void:
	scene_loader.load_map(scene_loader.map_list.intro2)
	
