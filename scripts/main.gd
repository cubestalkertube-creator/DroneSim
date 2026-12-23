extends Node3D


func _ready() -> void:
	if "--smoke-test" not in OS.get_cmdline_user_args():
		return

	var mesh := get_node_or_null("Model/CalibrationCube") as MeshInstance3D
	if not mesh or not mesh.mesh or mesh.mesh.get_surface_count() < 2:
		push_error("Calibration cube or its two material surfaces are missing.")
		get_tree().quit(1)
		return

	var body := mesh.get_active_material(0) as StandardMaterial3D
	var labels := mesh.get_active_material(1) as StandardMaterial3D
	if not body or not labels or body.albedo_color.is_equal_approx(labels.albedo_color):
		push_error("Cube and axis labels need distinct base colors.")
		get_tree().quit(1)
		return

	if not get_viewport().get_camera_3d():
		push_error("No active camera.")
		get_tree().quit(1)
		return

	print("DroneSim smoke test OK: camera active, cube surfaces = ", mesh.mesh.get_surface_count())
	get_tree().quit()
