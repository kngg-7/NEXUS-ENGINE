@tool
extends EditorPlugin

var dock: VBoxContainer
var status_label: Label
var ui_language := "en"
var ai_endpoint_input: LineEdit
var ai_model_input: LineEdit
var ai_key_input: LineEdit
var ai_prompt_input: TextEdit
var ai_output: TextEdit
var ai_request: HTTPRequest


const AR_TRANSLATIONS := {
	"Q WORKSPACE": "مساحة عمل Q",
	"Optional AI Assistant": "مساعد ذكاء اصطناعي اختياري",
	"OpenAI-compatible endpoint": "عنوان مزود متوافق مع OpenAI",
	"Model": "النموذج",
	"API key (session only)": "مفتاح API (لهذه الجلسة فقط)",
	"Key is held in memory only and cleared when Q closes.": "يُحفظ المفتاح في الذاكرة فقط ويُمسح عند إغلاق Q.",
	"Prompt": "اكتب طلبك هنا...",
	"Ask AI": "اسأل المساعد",
	"Set Q_AI_API_KEY in the app environment. The key is never saved in the project.": "اضبط Q_AI_API_KEY في بيئة التشغيل. لا يُحفظ المفتاح داخل المشروع.",
	"AI response received. Review it; Q never applies generated changes automatically.": "وصل الرد. راجعه؛ Q لا يطبق التغييرات تلقائياً.",
	"Set Q_AI_API_KEY before using the assistant.": "اضبط Q_AI_API_KEY قبل استخدام المساعد.",
	"Enter a prompt first.": "اكتب طلباً أولاً.",
	"AI is busy.": "المساعد يعمل حالياً.",
	"AI request sent.": "تم إرسال الطلب.",
	"AI request failed: ": "فشل طلب المساعد: ",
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
	"Open a scene before using Q tools.": "افتح مشهداً قبل استخدام أدوات Q.",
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
	"Undid the last Q action.": "تم التراجع عن آخر عملية في Q.",
	"Nothing to undo.": "لا توجد عملية للتراجع عنها.",
	"Redid the last Q action.": "تمت إعادة آخر عملية في Q.",
	"Nothing to redo.": "لا توجد عملية لإعادتها."
}


func _tr(value: String) -> String:
	return AR_TRANSLATIONS.get(value, value) if ui_language == "ar" else value


func _enter_tree() -> void:
	ui_language = "ar" if OS.get_locale_language().begins_with("ar") or OS.get_cmdline_user_args().has("--smoke-arabic") else "en"
	dock = VBoxContainer.new()
	dock.layout_direction = Control.LAYOUT_DIRECTION_RTL if ui_language == "ar" else Control.LAYOUT_DIRECTION_LTR
	dock.name = "QMobileWorkspace"
	dock.custom_minimum_size = Vector2(230, 0)
	dock.add_theme_constant_override("separation", 10)

	var title := Label.new()
	title.text = _tr("Q WORKSPACE")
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
	_add_ai_assistant()

	status_label = Label.new()
	status_label.text = _tr("Open a 3D scene to begin.")
	status_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	dock.add_child(status_label)

	add_control_to_dock(DOCK_SLOT_LEFT_UL, dock)
	if OS.get_cmdline_user_args().has("--smoke-plugin-2d"):
		call_deferred("_run_plugin_2d_smoke_test")
	elif OS.get_cmdline_user_args().has("--smoke-plugin"):
		call_deferred("_run_plugin_smoke_test")
	elif OS.get_cmdline_user_args().has("--smoke-ai-ui"):
		call_deferred("_run_ai_ui_smoke_test")


func _exit_tree() -> void:
	if ai_request != null:
		ai_request.cancel_request()
		ai_request.queue_free()
		ai_request = null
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




func _add_ai_assistant() -> void:
	var separator := HSeparator.new()
	dock.add_child(separator)
	var heading := Label.new()
	heading.text = _tr("Optional AI Assistant")
	heading.add_theme_font_size_override("font_size", 16)
	dock.add_child(heading)
	ai_endpoint_input = LineEdit.new()
	ai_endpoint_input.placeholder_text = _tr("OpenAI-compatible endpoint")
	ai_endpoint_input.text = "https://api.openai.com/v1"
	dock.add_child(ai_endpoint_input)
	ai_model_input = LineEdit.new()
	ai_model_input.placeholder_text = _tr("Model")
	ai_model_input.text = "gpt-4.1-mini"
	dock.add_child(ai_model_input)
	ai_key_input = LineEdit.new()
	ai_key_input.placeholder_text = _tr("API key (session only)")
	ai_key_input.secret = true
	dock.add_child(ai_key_input)
	ai_prompt_input = TextEdit.new()
	ai_prompt_input.placeholder_text = _tr("Prompt")
	ai_prompt_input.custom_minimum_size = Vector2(0, 100)
	ai_prompt_input.wrap_mode = TextEdit.LINE_WRAPPING_BOUNDARY
	dock.add_child(ai_prompt_input)
	var ask := Button.new()
	ask.text = _tr("Ask AI")
	ask.custom_minimum_size.y = 48
	ask.pressed.connect(_ask_ai)
	dock.add_child(ask)
	var privacy := Label.new()
	privacy.text = _tr("Key is held in memory only and cleared when Q closes.")
	privacy.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	dock.add_child(privacy)
	ai_output = TextEdit.new()
	ai_output.editable = false
	ai_output.custom_minimum_size = Vector2(0, 180)
	ai_output.wrap_mode = TextEdit.LINE_WRAPPING_BOUNDARY
	dock.add_child(ai_output)
	ai_request = HTTPRequest.new()
	ai_request.timeout = 90.0
	ai_request.request_completed.connect(_on_ai_request_completed)
	add_child(ai_request)


func _ask_ai() -> void:
	if ai_request == null or ai_request.get_http_client_status() != HTTPClient.STATUS_DISCONNECTED:
		status_label.text = _tr("AI is busy.")
		return
	var prompt := ai_prompt_input.text.strip_edges()
	if prompt.is_empty():
		status_label.text = _tr("Enter a prompt first.")
		return
	var api_key := ai_key_input.text.strip_edges()
	if api_key.is_empty():
		api_key = OS.get_environment("Q_AI_API_KEY").strip_edges()
	if api_key.is_empty():
		status_label.text = _tr("Set Q_AI_API_KEY before using the assistant.")
		return
	var endpoint := ai_endpoint_input.text.strip_edges().trim_suffix("/")
	var model := ai_model_input.text.strip_edges()
	if endpoint.is_empty() or model.is_empty():
		status_label.text = _tr("Select an AI endpoint and model.")
		return
	var scene_context := "No scene is currently open."
	var root := EditorInterface.get_edited_scene_root()
	if root != null:
		scene_context = "Active scene: " + root.scene_file_path + "\nScene root: " + root.name + "\nRoot type: " + root.get_class()
	var payload := {
		"model": model,
		"messages": [
			{"role": "system", "content": "You are the optional Q game-development assistant. Give concise, accurate Godot 4 guidance and code. Never claim code was applied. Return suggestions only; the user must review and apply them."},
			{"role": "user", "content": "Project context:\n" + scene_context + "\n\nRequest:\n" + prompt}
		],
		"temperature": 0.2
	}
	var headers := PackedStringArray(["Content-Type: application/json", "Authorization: Bearer " + api_key])
	var error := ai_request.request(endpoint + "/chat/completions", headers, HTTPClient.METHOD_POST, JSON.stringify(payload))
	if error != OK:
		status_label.text = _tr("AI request failed: ") + str(error)
		return
	status_label.text = _tr("AI request sent.")


func _on_ai_request_completed(result: int, response_code: int, _headers: PackedStringArray, body: PackedByteArray) -> void:
	if result != HTTPRequest.RESULT_SUCCESS:
		status_label.text = _tr("AI request failed: ") + str(result)
		return
	var parsed = JSON.parse_string(body.get_string_from_utf8())
	if response_code < 200 or response_code >= 300:
		status_label.text = _tr("AI request failed: ") + str(response_code)
		ai_output.text = JSON.stringify(parsed, "\t") if parsed != null else body.get_string_from_utf8()
		return
	if not parsed is Dictionary or not parsed.has("choices") or parsed["choices"].is_empty():
		status_label.text = _tr("AI request failed: invalid response")
		ai_output.text = body.get_string_from_utf8()
		return
	var message = parsed["choices"][0].get("message", {})
	ai_output.text = str(message.get("content", "No text returned."))
	status_label.text = _tr("AI response received. Review it; Q never applies generated changes automatically.")



func _run_ai_ui_smoke_test() -> void:
	if ai_endpoint_input == null or ai_model_input == null or ai_key_input == null or ai_prompt_input == null or ai_output == null or ai_request == null:
		push_error("Q AI UI smoke test failed: required controls were not created.")
		get_tree().quit(1)
		return
	if ai_endpoint_input.text.is_empty() or ai_model_input.text.is_empty():
		push_error("Q AI UI smoke test failed: endpoint or model default is empty.")
		get_tree().quit(1)
		return
	if ai_output.editable:
		push_error("Q AI UI smoke test failed: response panel must be review-only.")
		get_tree().quit(1)
	print("Q_AI_UI_SMOKE_OK")
	get_tree().quit(0)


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
	shape.name = "QShape2D"
	shape.polygon = PackedVector2Array([Vector2(-90, -60), Vector2(90, -60), Vector2(90, 60), Vector2(-90, 60)])
	shape.color = Color("#72E0B2")
	shape.position = Vector2(320, 220)
	_add_node_with_undo(root, shape, "Q: Add 2D Shape")
	EditorInterface.get_selection().clear()
	EditorInterface.get_selection().add_node(shape)
	status_label.text = _tr("Added a 2D shape. Undo is available.")


func _get_3d_scene_root() -> Node3D:
	var root := EditorInterface.get_edited_scene_root()
	if root == null:
		status_label.text = _tr("Open a scene before using Q tools.")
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
	cube.name = "QCube"
	cube.mesh = BoxMesh.new()
	cube.position = Vector3(0, 0.5, 0)
	_add_node_with_undo(root, cube, "Q: Add 3D Cube")
	EditorInterface.get_selection().clear()
	EditorInterface.get_selection().add_node(cube)
	status_label.text = _tr("Added a cube. Use Undo to reverse this action.")


func _add_camera() -> void:
	var root := _get_3d_scene_root()
	if root == null:
		return
	var camera := Camera3D.new()
	camera.name = "QCamera"
	camera.position = Vector3(0, 3, 8)
	camera.rotation_degrees = Vector3(-20, 0, 0)
	_add_node_with_undo(root, camera, "Q: Add Camera")
	EditorInterface.get_selection().clear()
	EditorInterface.get_selection().add_node(camera)
	status_label.text = _tr("Added a camera to the active scene.")


func _add_light() -> void:
	var root := _get_3d_scene_root()
	if root == null:
		return
	var light := DirectionalLight3D.new()
	light.name = "QDirectionalLight"
	light.rotation_degrees = Vector3(-45, -30, 0)
	_add_node_with_undo(root, light, "Q: Add Directional Light")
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
				undo_redo.create_action("Q: Move selection +X")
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
		status_label.text = _tr("Undid the last Q action.")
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
		status_label.text = _tr("Redid the last Q action.")
	else:
		status_label.text = _tr("Nothing to redo.")


func _run_plugin_2d_smoke_test() -> void:
	EditorInterface.open_scene_from_path("res://scenes/editor_test_2d.tscn")
	await get_tree().process_frame
	var root := EditorInterface.get_edited_scene_root() as Node2D
	if root == null:
		push_error("Q plugin 2D smoke test could not open its scene.")
		get_tree().quit(1)
		return
	_add_2d_shape()
	var shape := root.get_node_or_null("QShape2D") as Polygon2D
	if shape == null:
		push_error("Q plugin 2D smoke test failed to add a shape.")
		get_tree().quit(1)
		return
	_undo_action()
	var removed := root.get_node_or_null("QShape2D") == null
	_redo_action()
	var restored := root.get_node_or_null("QShape2D") is Polygon2D
	if not removed or not restored:
		push_error("Q plugin 2D undo/redo smoke test failed.")
		get_tree().quit(1)
	else:
		print("Q_PLUGIN_2D_SMOKE_OK")
		get_tree().quit(0)


func _run_plugin_smoke_test() -> void:
	EditorInterface.open_scene_from_path("res://scenes/editor_test_3d.tscn")
	await get_tree().process_frame
	var root := EditorInterface.get_edited_scene_root() as Node3D
	if root == null:
		push_error("Q plugin smoke test could not open its 3D scene.")
		get_tree().quit(1)
		return
	_add_cube()
	var cube := root.get_node_or_null("QCube") as MeshInstance3D
	if cube == null:
		push_error("Q plugin smoke test failed to add a cube.")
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
		push_error("Q plugin undo/redo smoke test failed.")
		get_tree().quit(1)
	else:
		print("Q_PLUGIN_SMOKE_OK")
		get_tree().quit(0)
