@tool
extends EditorPlugin

var dock: VBoxContainer
var status_label: Label


func _enter_tree() -> void:
	dock = VBoxContainer.new()
	dock.name = "NexusMobileWorkspace"
	dock.custom_minimum_size = Vector2(230, 0)
	dock.add_theme_constant_override("separation", 10)

	var title := Label.new()
	title.text = "NEXUS WORKSPACE"
	title.add_theme_font_size_override("font_size", 18)
	dock.add_child(title)

	var subtitle := Label.new()
	subtitle.text = "Quick scene actions"
	subtitle.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	dock.add_child(subtitle)

	_add_action_button("Create 3D Scene", _create_3d_scene)
	_add_action_button("Add 3D Cube", _add_cube)
	_add_action_button("Add Camera", _add_camera)
	_add_action_button("Add Directional Light", _add_light)
	_add_action_button("Move Selection +X", _move_selection_x)
	_add_action_button("Inspect Selection", _inspect_selection)
	_add_action_button("Save Scene", _save_scene)
	_add_action_button("Run Main Scene", _run_main_scene)

	status_label = Label.new()
	status_label.text = "Open a 3D scene to begin."
	status_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	dock.add_child(status_label)

	add_control_to_dock(DOCK_SLOT_LEFT_UL, dock)


func _exit_tree() -> void:
	if dock != null:
		remove_control_from_docks(dock)
		dock.queue_free()
		dock = null


func _add_action_button(caption: String, action: Callable) -> void:
	var button := Button.new()
	button.text = caption
	button.custom_minimum_size.y = 48
	button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	button.pressed.connect(action)
	dock.add_child(button)




func _create_3d_scene() -> void:
	if EditorInterface.get_edited_scene_root() != null:
		status_label.text = "A scene is already open. Save or close it before creating a new one."
		return
	var root := Node3D.new()
	root.name = "Main"
	EditorInterface.add_root_node(root)
	var scenes_dir := ProjectSettings.globalize_path("res://scenes")
	if not DirAccess.dir_exists_absolute(scenes_dir):
		var dir_error := DirAccess.make_dir_recursive_absolute(scenes_dir)
		if dir_error != OK:
			status_label.text = "Could not create the scenes folder."
			return
	var scene_path := "res://scenes/nexus_main.tscn"
	var suffix := 2
	while FileAccess.file_exists(scene_path):
		scene_path = "res://scenes/nexus_main_" + str(suffix) + ".tscn"
		suffix += 1
	EditorInterface.save_scene_as(scene_path)
	_add_camera()
	_add_light()
	_add_cube()
	EditorInterface.save_scene()
	status_label.text = "Created a starter 3D scene: " + scene_path


func _get_3d_scene_root() -> Node3D:
	var root := EditorInterface.get_edited_scene_root()
	if root == null:
		status_label.text = "Open a scene before using NEXUS tools."
		return null
	if not root is Node3D:
		status_label.text = "This action requires a 3D scene."
		return null
	return root as Node3D


func _add_cube() -> void:
	var root := _get_3d_scene_root()
	if root == null:
		return
	var cube := MeshInstance3D.new()
	cube.name = "NexusCube"
	cube.mesh = BoxMesh.new()
	cube.position = Vector3(0, 0.5, 0)
	root.add_child(cube)
	cube.owner = root
	EditorInterface.get_selection().clear()
	EditorInterface.get_selection().add_node(cube)
	EditorInterface.mark_scene_as_unsaved()
	status_label.text = "Added a cube to the active scene."


func _add_camera() -> void:
	var root := _get_3d_scene_root()
	if root == null:
		return
	var camera := Camera3D.new()
	camera.name = "NexusCamera"
	camera.position = Vector3(0, 3, 8)
	root.add_child(camera)
	camera.owner = root
	camera.look_at(Vector3.ZERO, Vector3.UP)
	EditorInterface.get_selection().clear()
	EditorInterface.get_selection().add_node(camera)
	EditorInterface.mark_scene_as_unsaved()
	status_label.text = "Added a camera to the active scene."


func _add_light() -> void:
	var root := _get_3d_scene_root()
	if root == null:
		return
	var light := DirectionalLight3D.new()
	light.name = "NexusDirectionalLight"
	light.rotation_degrees = Vector3(-45, -30, 0)
	root.add_child(light)
	light.owner = root
	EditorInterface.get_selection().clear()
	EditorInterface.get_selection().add_node(light)
	EditorInterface.mark_scene_as_unsaved()
	status_label.text = "Added a directional light."


func _move_selection_x() -> void:
	var selected := EditorInterface.get_selection().get_selected_nodes()
	var changed := false
	for node in selected:
		if node is Node3D:
			(node as Node3D).position.x += 0.5
			changed = true
	if changed:
		EditorInterface.mark_scene_as_unsaved()
		status_label.text = "Moved selected 3D object(s) along X."
	else:
		status_label.text = "Select a 3D object first."


func _inspect_selection() -> void:
	var selected := EditorInterface.get_selection().get_selected_nodes()
	if selected.is_empty():
		status_label.text = "Select an object first."
		return
	EditorInterface.inspect_object(selected[0])


func _save_scene() -> void:
	var result := EditorInterface.save_scene()
	status_label.text = "Scene saved." if result == OK else "Save failed. Save the scene once from the editor first."


func _run_main_scene() -> void:
	EditorInterface.play_main_scene()
	status_label.text = "Starting the main scene."
