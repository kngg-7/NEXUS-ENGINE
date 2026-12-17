extends Control

const BG := Color("#0B1220")
const PANEL := Color("#142033")
const PANEL_ALT := Color("#1B2B43")
const TEXT := Color("#F4F7FB")
const MUTED := Color("#9AAAC0")
const ACCENT := Color("#72E0B2")

var page_body: VBoxContainer
var status_label: Label
var current_page := "home"


func _ready() -> void:
	_build_shell()
	_show_page("home")


func _build_shell() -> void:
	var background := ColorRect.new()
	background.color = BG
	background.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	add_child(background)

	var margin := MarginContainer.new()
	margin.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	margin.add_theme_constant_override("margin_left", 22)
	margin.add_theme_constant_override("margin_top", 22)
	margin.add_theme_constant_override("margin_right", 22)
	margin.add_theme_constant_override("margin_bottom", 18)
	add_child(margin)

	var layout := VBoxContainer.new()
	layout.add_theme_constant_override("separation", 14)
	margin.add_child(layout)

	var header := HBoxContainer.new()
	layout.add_child(header)

	var brand := Label.new()
	brand.text = "NEXUS  /  ENGINE"
	brand.add_theme_color_override("font_color", TEXT)
	brand.add_theme_font_size_override("font_size", 21)
	header.add_child(brand)

	var flexible_space := Control.new()
	flexible_space.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	header.add_child(flexible_space)

	var version := Label.new()
	version.text = "EARLY BUILD"
	version.add_theme_color_override("font_color", ACCENT)
	version.add_theme_font_size_override("font_size", 11)
	header.add_child(version)

	var separator := HSeparator.new()
	separator.modulate = PANEL_ALT
	layout.add_child(separator)

	var scroll := ScrollContainer.new()
	scroll.size_flags_vertical = Control.SIZE_EXPAND_FILL
	scroll.horizontal_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
	layout.add_child(scroll)

	page_body = VBoxContainer.new()
	page_body.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	page_body.add_theme_constant_override("separation", 14)
	scroll.add_child(page_body)

	status_label = Label.new()
	status_label.text = "Local prototype • No account required"
	status_label.add_theme_color_override("font_color", MUTED)
	status_label.add_theme_font_size_override("font_size", 11)
	layout.add_child(status_label)

	var nav := HBoxContainer.new()
	nav.add_theme_constant_override("separation", 8)
	layout.add_child(nav)
	_add_nav_button(nav, "Home", "home")
	_add_nav_button(nav, "Projects", "projects")
	_add_nav_button(nav, "Assets", "assets")
	_add_nav_button(nav, "Settings", "settings")


func _add_nav_button(parent: HBoxContainer, caption: String, destination: String) -> void:
	var button := Button.new()
	button.text = caption
	button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	button.custom_minimum_size.y = 48
	button.pressed.connect(_show_page.bind(destination))
	parent.add_child(button)


func _show_page(destination: String) -> void:
	current_page = destination
	for child in page_body.get_children():
		child.queue_free()

	match destination:
		"home":
			_add_home_page()
		"projects":
			_add_projects_page()
		"project_details":
			_add_text("Select a project from the Projects page.")
		"assets":
			_add_info_page("Asset Library", "GLB / glTF import, materials, textures, and license tracking will be added in the asset pipeline milestone.")
		"settings":
			_add_info_page("Settings", "The prototype currently runs locally. Device profiling, renderer selection, language, and backup controls are planned.")
		_:
			_add_home_page()


func _add_home_page() -> void:
	_add_heading("Create without limits.", "A mobile-first workspace for building 2D and 3D games.")
	_add_card("2D starter", "Create a lightweight 2D project with a sample shape.", "Create 2D", _create_demo_project.bind("2d"))
	_add_card("3D starter", "Create a 3D project with a camera, light, and sample cube.", "Create 3D", _create_demo_project.bind("3d"))
	_add_card("Your workspace", "Browse projects stored locally on this device.", "View projects", _show_page.bind("projects"))
	_add_section_label("THE NEXUS APPROACH")
	_add_text("• Touch-first editing\n• Lightweight game runtime\n• Desktop project compatibility\n• Optional tools, never mandatory subscriptions")


func _add_projects_page() -> void:
	_add_heading("Projects", "Projects stored locally on this device.")
	_add_card("New 2D project", "Create a fresh 2D starter project.", "Create 2D", _create_demo_project.bind("2d"))
	_add_card("New 3D project", "Create a fresh 3D starter project.", "Create 3D", _create_demo_project.bind("3d"))

	var root_path := "user://NEXUSProjects"
	var directory := DirAccess.open(root_path)
	if directory == null:
		_add_text("No local projects yet. Create your first project above.")
		return

	var found_project := false
	directory.list_dir_begin()
	while true:
		var entry := directory.get_next()
		if entry.is_empty():
			break
		if directory.current_is_dir() and not entry.begins_with("."):
			var project_path := root_path.path_join(entry)
			if FileAccess.file_exists(project_path.path_join("project.godot")):
				found_project = true
				_add_card(entry, "Local Godot project", "Project details", _show_project_details.bind(project_path))
	directory.list_dir_end()

	if not found_project:
		_add_text("No local projects yet. Create your first project above.")


func _show_project_details(project_path: String) -> void:
	_show_page("project_details")
	_add_heading("Project details", project_path)
	_add_card("Editor connection pending", "The project exists locally and has a project.godot file. Opening it in the integrated scene editor is not implemented yet.", "Back to projects", _show_page.bind("projects"))


func _add_info_page(title_text: String, description: String) -> void:
	_add_heading(title_text, description)
	_add_card("Under development", "This section is a real navigation destination in the shell prototype. Its production tools will be connected in later milestones.", "Back to home", _show_page.bind("home"))


func _add_heading(title_text: String, subtitle: String) -> void:
	var title := Label.new()
	title.text = title_text
	title.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	title.add_theme_color_override("font_color", TEXT)
	title.add_theme_font_size_override("font_size", 29)
	page_body.add_child(title)

	var detail := Label.new()
	detail.text = subtitle
	detail.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	detail.add_theme_color_override("font_color", MUTED)
	detail.add_theme_font_size_override("font_size", 14)
	page_body.add_child(detail)


func _add_section_label(value: String) -> void:
	var label := Label.new()
	label.text = value
	label.add_theme_color_override("font_color", ACCENT)
	label.add_theme_font_size_override("font_size", 11)
	page_body.add_child(label)


func _add_text(value: String) -> void:
	var label := Label.new()
	label.text = value
	label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	label.add_theme_color_override("font_color", MUTED)
	label.add_theme_font_size_override("font_size", 13)
	page_body.add_child(label)


func _add_card(title_text: String, description: String, action_text: String, action: Callable) -> void:
	var panel := PanelContainer.new()
	var style := StyleBoxFlat.new()
	style.bg_color = PANEL
	style.set_corner_radius_all(14)
	style.content_margin_left = 16
	style.content_margin_top = 16
	style.content_margin_right = 16
	style.content_margin_bottom = 16
	panel.add_theme_stylebox_override("panel", style)
	page_body.add_child(panel)

	var stack := VBoxContainer.new()
	stack.add_theme_constant_override("separation", 10)
	panel.add_child(stack)

	var title := Label.new()
	title.text = title_text
	title.add_theme_color_override("font_color", TEXT)
	title.add_theme_font_size_override("font_size", 18)
	stack.add_child(title)

	var detail := Label.new()
	detail.text = description
	detail.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	detail.add_theme_color_override("font_color", MUTED)
	detail.add_theme_font_size_override("font_size", 13)
	stack.add_child(detail)

	var button := Button.new()
	button.text = action_text
	button.custom_minimum_size.y = 46
	button.pressed.connect(action)
	stack.add_child(button)


func _create_demo_project(template: String = "3d") -> void:
	var root_path := "user://NEXUSProjects"
	var template_name := "2D" if template == "2d" else "3D"
	var project_name := "First" + template_name + "Project"
	var project_path := root_path.path_join(project_name)
	var suffix := 2
	while DirAccess.dir_exists_absolute(ProjectSettings.globalize_path(project_path)):
		project_name = "First" + template_name + "Project-" + str(suffix)
		project_path = root_path.path_join(project_name)
		suffix += 1

	var absolute_path := ProjectSettings.globalize_path(project_path)
	var scenes_path := absolute_path.path_join("scenes")
	if DirAccess.make_dir_recursive_absolute(scenes_path) != OK:
		status_label.text = "Could not create the project folder. Check device storage permissions."
		return

	var project_file := FileAccess.open(absolute_path.path_join("project.godot"), FileAccess.WRITE)
	if project_file == null:
		status_label.text = "Could not write project.godot."
		return
	project_file.store_string('; NEXUS starter project\nconfig_version=5\n\n[application]\nconfig/name="' + project_name + '"\nrun/main_scene="res://scenes/main.tscn"\n\n[rendering]\nrenderer/rendering_method="gl_compatibility"\nrenderer/rendering_method.mobile="gl_compatibility"\n')
	project_file.close()

	var scene_file := FileAccess.open(scenes_path.path_join("main.tscn"), FileAccess.WRITE)
	if scene_file == null:
		status_label.text = "Project created, but the main scene could not be written."
		return
	var scene_text: String
	if template == "2d":
		scene_text = '[gd_scene format=3]\n\n[node name="Main" type="Node2D"]\n\n[node name="DemoShape" type="Polygon2D" parent="."]\nposition = Vector2(576, 324)\ncolor = Color(0.18, 0.55, 0.92, 1)\npolygon = PackedVector2Array(-120, -80, 120, -80, 120, 80, -120, 80)\n'
	else:
		scene_text = '[gd_scene load_steps=2 format=3]\n\n[sub_resource type="BoxMesh" id="BoxMesh_main"]\n\n[node name="Main" type="Node3D"]\n\n[node name="DemoCube" type="MeshInstance3D" parent="."]\nmesh = SubResource("BoxMesh_main")\n'
	scene_file.store_string(scene_text)
	scene_file.close()

	status_label.text = "Created locally: " + project_name
	_show_page("projects")
