@tool
extends EditorPlugin

var dock: VBoxContainer
var status_label: Label
var ui_language := "en"


const AR_TRANSLATIONS := {
	"NEXUS WORKSPACE": "مساحة عمل NEXUS",
	"Quick scene actions": "أدوات سريعة للمشهد",
	"Create 3D Scene": "إنشاء مشهد 3D",
	"Create 2D Scene": "إنشاء مشهد 2D",
	"Add 2D Shape": "إضافة شكل 2D",
	"Open a 2D scene to begin.": "افتح مشهداً ثنائي الأبعاد للبدء.",
	"Added a 2D shape. Undo is available.": "تمت إضافة شكل ثنائي الأبعاد. يمكنك التراجع.",
	"Add 3D Cube": "إضافة مكعب 3D",
	"Add Camera": "إضافة كاميرا",
	"Add Directional Light": "إضافة إضاءة اتجاهية",
	"Move Selection +X": "تحريك المحدد +X",
	"Undo": "تراجع",
	"Redo": "إعادة",
	"Inspect Selection": "فحص العنصر المحدد",
	"Save Scene": "حفظ المشهد",
	"Run Main Scene": "تشغيل المشهد الرئيسي",
	"Open a 3D scene to begin.": "افتح مشهداً ثلاثي الأبعاد للبدء.",
	"A scene is already open. Save or close it before creating a new one.": "يوجد مشهد مفتوح بالفعل. احفظه أو أغلقه قبل إنشاء مشهد جديد.",
	"Could not create the scenes folder.": "تعذّر إنشاء مجلد المشاهد.",
	"Created a starter 3D scene: ": "تم إنشاء مشهد ثلاثي الأبعاد: ",
	"Open a scene before using NEXUS tools.": "افتح مشهداً قبل استخدام أدوات NEXUS.",
	"This action requires a 3D scene.": "يتطلب هذا الإجراء مشهداً ثلاثي الأبعاد.",
	"Added a cube. Use Undo to reverse this action.": "تمت إضافة مكعب. استخدم التراجع لإلغاء العملية.",
	"Added a camera to the active scene.": "تمت إضافة كاميرا إلى المشهد الحالي.",
	"Added a directional light.": "تمت إضافة إضاءة اتجاهية.",
	"Moved selection. Undo is available.": "تم تحريك العنصر المحدد. يمكنك التراجع عن العملية.",
	"Select a 3D object first.": "حدد مجسماً ثلاثي الأبعاد أولاً.",
	"Select an object first.": "حدد عنصراً أولاً.",
	"Scene saved.": "تم حفظ المشهد.",
	"Save failed. Save the scene once from the editor first.": "فشل الحفظ. احفظ المشهد أولاً من المحرر.",
	"Starting the main scene.": "جارٍ تشغيل المشهد الرئيسي.",
	"Undid the last NEXUS action.": "تم التراجع عن آخر عملية في NEXUS.",
	"Nothing to undo.": "لا توجد عملية للتراجع عنها.",
	"Redid the last NEXUS action.": "تمت إعادة آخر عملية في NEXUS.",
	"Nothing to redo.": "لا توجد عملية لإعادتها."
}


func _tr(value: String) -> String:
	return AR_TRANSLATIONS.get(value, value) if ui_language == "ar" else value


func _enter_tree() -> void:
	ui_language = "ar" if OS.get_locale_language().begins_with("ar") or OS.get_cmdline_user_args().has("--smoke-arabic") else "en"
	dock = VBoxContainer.new()
	dock.layout_direction = Control.LAYOUT_DIRECTION_RTL if ui_language == "ar" else Control.LAYOUT_DIRECTION_LTR
	dock.name = "NexusMobileWorkspace"
	dock.custom_minimum_size = Vector2(230, 0)
	dock.add_theme_constant_override("separation", 10)

	var title := Label.new()
	title.text = _tr("NEXUS WORKSPACE")
	title.add_theme_font_size_override("font_size", 18)
	dock.add_child(title)

	var subtitle := Label.new()
	subtitle.text = _tr("Quick scene actions")
	subtitle.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	dock.add_child(subtitle)

	_add_action_button("Create 2D Scene", _create_2d_scene)
	_add_action_button("Add 2D Shape", _add_2d_shape)
	_add_action_button("Create 3D Scene", _create_3d_scene)
	_add_action_button("Add 3D Cube", _add_cube)
	_add_action_button("Add Camera", _add_camera)
	_add_action_button("Add Directional Light", _add_light)
	_add_action_button("Move Selection +X", _move_selection_x)
	_add_action_button("Undo", _undo_action)
	_add_action_button("Redo", _redo_action)
	_add_action_button("Inspect Selection", _inspect_selection)
	_add_action_button("Save Scene", _save_scene)
	_add_action_button("Run Main Scene", _run_main_scene)

	status_label = Label.new()
	status_label.text = _tr("Open a 3D scene to begin.")
	status_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	dock.add_child(status_label)

	add_control_to_dock(DOCK_SLOT_LEFT_UL, dock)
	if OS.get_cmdline_user_args().has("--smoke-plugin-2d"):
		call_deferred("_run_plugin_2d_smoke_test")
	elif OS.get_cmdline_user_args().has("--smoke-plugin"):
		call_deferred("_run_plugin_smoke_test")


func _exit_tree() -> void:
	if dock != null:
		remove_control_from_docks(dock)
		dock.queue_free()
		dock = null


func _add_action_button(caption: String, action: Callable) -> void:
	var button := Button.new()
	button.text = _tr(caption)
	button.custom_minimum_size.y = 48
	button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	button.pressed.connect(action)
	dock.add_child(button)




func _create_3d_scene() -> void:
	if EditorInterface.get_edited_scene_root() != null:
		status_label.text = _tr("A scene is already open. Save or close it before creating a new one.")
		return
	var root := Node3D.new()
	root.name = "Main"
	EditorInterface.add_root_node(root)
	var scenes_dir := ProjectSettings.globalize_path("res://scenes")
	if not DirAccess.dir_exists_absolute(scenes_dir):
		var dir_error := DirAccess.make_dir_recursive_absolute(scenes_dir)
		if dir_error != OK:
			status_label.text = _tr("Could not create the scenes folder.")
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
	status_label.text = _tr("Created a starter 3D scene: ") + scene_path


func _create_2d_scene() -> void:
	if EditorInterface.get_edited_scene_root() != null:
		status_label.text = _tr("A scene is already open. Save or close it before creating a new one.")
		return
	var root := Node2D.new()
	root.name = "Main2D"
	EditorInterface.add_root_node(root)
	var scenes_dir := ProjectSettings.globalize_path("res://scenes")
	if not DirAccess.dir_exists_absolute(scenes_dir):
		var dir_error := DirAccess.make_dir_recursive_absolute(scenes_dir)
		if dir_error != OK:
			status_label.text = _tr("Could not create the scenes folder.")
			return
	var scene_path := "res://scenes/nexus_2d_main.tscn"
	var suffix := 2
	while FileAccess.file_exists(scene_path):
		scene_path = "res://scenes/nexus_2d_main_" + str(suffix) + ".tscn"
		suffix += 1
	EditorInterface.save_scene_as(scene_path)
	_add_2d_shape()
	EditorInterface.save_scene()
	status_label.text = _tr("Created a starter 2D scene: ") + scene_path


func _get_2d_scene_root() -> Node2D:
	var root := EditorInterface.get_edited_scene_root()
	if root == null:
		status_label.text = _tr("Open a 2D scene to begin.")
		return null
	if not root is Node2D:
		status_label.text = _tr("This action requires a 2D scene.")
		return null
	return root as Node2D


func _add_2d_shape() -> void:
	var root := _get_2d_scene_root()
	if root == null:
		return
	var shape := Polygon2D.new()
	shape.name = "NexusShape2D"
	shape.polygon = PackedVector2Array([Vector2(-90, -60), Vector2(90, -60), Vector2(90, 60), Vector2(-90, 60)])
	shape.color = Color("#72E0B2")
	shape.position = Vector2(320, 220)
	_add_node_with_undo(root, shape, "NEXUS: Add 2D Shape")
	EditorInterface.get_selection().clear()
	EditorInterface.get_selection().add_node(shape)
	status_label.text = _tr("Added a 2D shape. Undo is available.")


func _get_3d_scene_root() -> Node3D:
	var root := EditorInterface.get_edited_scene_root()
	if root == null:
		status_label.text = _tr("Open a scene before using NEXUS tools.")
		return null
	if not root is Node3D:
		status_label.text = _tr("This action requires a 3D scene.")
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
	_add_node_with_undo(root, cube, "NEXUS: Add 3D Cube")
	EditorInterface.get_selection().clear()
	EditorInterface.get_selection().add_node(cube)
	status_label.text = _tr("Added a cube. Use Undo to reverse this action.")


func _add_camera() -> void:
	var root := _get_3d_scene_root()
	if root == null:
		return
	var camera := Camera3D.new()
	camera.name = "NexusCamera"
	camera.position = Vector3(0, 3, 8)
	camera.rotation_degrees = Vector3(-20, 0, 0)
	_add_node_with_undo(root, camera, "NEXUS: Add Camera")
	EditorInterface.get_selection().clear()
	EditorInterface.get_selection().add_node(camera)
	status_label.text = _tr("Added a camera to the active scene.")


func _add_light() -> void:
	var root := _get_3d_scene_root()
	if root == null:
		return
	var light := DirectionalLight3D.new()
	light.name = "NexusDirectionalLight"
	light.rotation_degrees = Vector3(-45, -30, 0)
	_add_node_with_undo(root, light, "NEXUS: Add Directional Light")
	EditorInterface.get_selection().clear()
	EditorInterface.get_selection().add_node(light)
	status_label.text = _tr("Added a directional light.")


func _move_selection_x() -> void:
	var selected := EditorInterface.get_selection().get_selected_nodes()
	var undo_redo := get_undo_redo()
	var changed := false
	for node in selected:
		if node is Node3D:
			if not changed:
				undo_redo.create_action("NEXUS: Move selection +X")
			changed = true
			var target := (node as Node3D).position + Vector3(0.5, 0, 0)
			undo_redo.add_do_property(node, "position", target)
			undo_redo.add_undo_property(node, "position", (node as Node3D).position)
	if changed:
		undo_redo.commit_action()
		status_label.text = _tr("Moved selection. Undo is available.")
	else:
		status_label.text = _tr("Select a 3D object first.")


func _inspect_selection() -> void:
	var selected := EditorInterface.get_selection().get_selected_nodes()
	if selected.is_empty():
		status_label.text = _tr("Select an object first.")
		return
	EditorInterface.inspect_object(selected[0])


func _save_scene() -> void:
	var result := EditorInterface.save_scene()
	status_label.text = _tr("Scene saved.") if result == OK else _tr("Save failed. Save the scene once from the editor first.")


func _run_main_scene() -> void:
	EditorInterface.play_main_scene()
	status_label.text = _tr("Starting the main scene.")


func _add_node_with_undo(root: Node, node: Node, action_name: String) -> void:
	var undo_redo := get_undo_redo()
	undo_redo.create_action(action_name)
	undo_redo.add_do_method(root, "add_child", node)
	undo_redo.add_do_method(node, "set_owner", root)
	undo_redo.add_undo_method(root, "remove_child", node)
	undo_redo.add_do_reference(node)
	undo_redo.commit_action()


func _undo_action() -> void:
	var root := EditorInterface.get_edited_scene_root()
	if root == null:
		return
	var manager := get_undo_redo()
	var history := manager.get_history_undo_redo(manager.get_object_history_id(root))
	if history != null and history.has_undo():
		history.undo()
		status_label.text = _tr("Undid the last NEXUS action.")
	else:
		status_label.text = _tr("Nothing to undo.")


func _redo_action() -> void:
	var root := EditorInterface.get_edited_scene_root()
	if root == null:
		return
	var manager := get_undo_redo()
	var history := manager.get_history_undo_redo(manager.get_object_history_id(root))
	if history != null and history.has_redo():
		history.redo()
		status_label.text = _tr("Redid the last NEXUS action.")
	else:
		status_label.text = _tr("Nothing to redo.")


func _run_plugin_2d_smoke_test() -> void:
	EditorInterface.open_scene_from_path("res://scenes/editor_test_2d.tscn")
	await get_tree().process_frame
	var root := EditorInterface.get_edited_scene_root() as Node2D
	if root == null:
		push_error("NEXUS plugin 2D smoke test could not open its scene.")
		get_tree().quit(1)
		return
	_add_2d_shape()
	var shape := root.get_node_or_null("NexusShape2D") as Polygon2D
	if shape == null:
		push_error("NEXUS plugin 2D smoke test failed to add a shape.")
		get_tree().quit(1)
		return
	_undo_action()
	var removed := root.get_node_or_null("NexusShape2D") == null
	_redo_action()
	var restored := root.get_node_or_null("NexusShape2D") is Polygon2D
	if not removed or not restored:
		push_error("NEXUS plugin 2D undo/redo smoke test failed.")
		get_tree().quit(1)
	else:
		print("NEXUS_PLUGIN_2D_SMOKE_OK")
		get_tree().quit(0)


func _run_plugin_smoke_test() -> void:
	EditorInterface.open_scene_from_path("res://scenes/editor_test_3d.tscn")
	await get_tree().process_frame
	var root := EditorInterface.get_edited_scene_root() as Node3D
	if root == null:
		push_error("NEXUS plugin smoke test could not open its 3D scene.")
		get_tree().quit(1)
		return
	_add_cube()
	var cube := root.get_node_or_null("NexusCube") as MeshInstance3D
	if cube == null:
		push_error("NEXUS plugin smoke test failed to add a cube.")
		get_tree().quit(1)
		return
	var initial_x := cube.position.x
	_move_selection_x()
	var moved_x := cube.position.x
	_undo_action()
	var undone_x := cube.position.x
	_redo_action()
	var redone_x := cube.position.x
	if is_equal_approx(initial_x, moved_x) or not is_equal_approx(initial_x, undone_x) or not is_equal_approx(moved_x, redone_x):
		push_error("NEXUS plugin undo/redo smoke test failed.")
		get_tree().quit(1)
	else:
		print("NEXUS_PLUGIN_SMOKE_OK")
		get_tree().quit(0)
