extends Node3D

func open_windows() -> void:
	for object in get_children():
		if object is not Gate: continue
		object.is_open = true
		await get_tree().create_timer(0.25).timeout


func _on_area_3d_body_entered(_body: Node3D) -> void:
	open_windows()
	$Area3D/CollisionShape3D.disabled = true
	
