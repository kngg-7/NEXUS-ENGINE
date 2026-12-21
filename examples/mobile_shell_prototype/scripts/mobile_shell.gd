extends Control

const BG := Color("#0B1220")
const PANEL := Color("#142033")
const PANEL_ALT := Color("#1B2B43")
const TEXT := Color("#F4F7FB")
const MUTED := Color("#9AAAC0")
const ACCENT := Color("#72E0B2")

const AR_TRANSLATIONS := {
	"EARLY BUILD": "نسخة تجريبية",
	"Q mobile workspace • Offline projects": "مساحة عمل Q للهاتف • مشاريع دون اتصال",
	"Home": "الرئيسية",
	"Editor": "المحرر",
	"Projects": "المشاريع",
	"Assets": "الأصول",
	"Settings": "الإعدادات",
	"Select a project from the Projects page.": "اختر مشروعاً من صفحة المشاريع.",
	"Asset Library": "مكتبة الأصول",
	"GLB / glTF import, materials, textures, and license tracking will be added in the asset pipeline milestone.": "ستُضاف إمكانية استيراد GLB وglTF وإدارة المواد والخامات والتراخيص ضمن مرحلة مسار الأصول.",
	"The prototype currently runs locally. Device profiling, renderer selection, language, and backup controls are planned.": "يعمل النموذج محلياً حالياً. ستُضاف لاحقاً أدوات قياس أداء الجهاز واختيار محرك العرض واللغة والنسخ الاحتياطي.",
	"Create without limits.": "أنشئ ألعابك بلا حدود.",
	"A mobile-first workspace for building 2D and 3D games.": "مساحة عمل تبدأ من الهاتف لصناعة ألعاب ثنائية وثلاثية الأبعاد.",
	"2D starter": "قالب ثنائي الأبعاد",
	"Create a lightweight 2D project with a sample shape.": "أنشئ مشروعاً ثنائي الأبعاد مع شكل تجريبي بسيط.",
	"Create 2D": "إنشاء 2D",
	"3D starter": "قالب ثلاثي الأبعاد",
	"Create a 3D project with a camera, light, and sample cube.": "أنشئ مشروعاً ثلاثي الأبعاد مع كاميرا وإضاءة ومكعب تجريبي.",
	"Create 3D": "إنشاء 3D",
	"Scene editor sandbox": "محرر مشاهد تجريبي",
	"Try a basic touch-controlled 3D viewport and object transforms. This is a sandbox, not yet linked to saved projects.": "جرّب نافذة ثلاثية الأبعاد تعمل باللمس مع تعديل المجسمات. هذا مختبر تجريبي غير مرتبط بعد بالمشاريع المحفوظة.",
	"Open editor": "فتح المحرر",
	"Your workspace": "مساحة عملك",
	"Browse projects stored locally on this device.": "تصفّح المشاريع المخزنة محلياً على هذا الجهاز.",
	"View projects": "عرض المشاريع",
	"THE Q APPROACH": "فلسفة Q",
	"• Touch-first editing\n• Lightweight game runtime\n• Desktop project compatibility\n• Optional tools, never mandatory subscriptions": "• تصميم وتحرير باللمس أولاً\n• تشغيل ألعاب خفيف\n• توافق المشاريع مع الكمبيوتر\n• أدوات اختيارية دون اشتراكات إجبارية",
	"Projects stored locally on this device.": "المشاريع المخزنة محلياً على هذا الجهاز.",
	"New 2D project": "مشروع 2D جديد",
	"Create a fresh 2D starter project.": "أنشئ مشروعاً جديداً ثنائي الأبعاد.",
	"New 3D project": "مشروع 3D جديد",
	"Create a fresh 3D starter project.": "أنشئ مشروعاً جديداً ثلاثي الأبعاد.",
	"No local projects yet. Create your first project above.": "لا توجد مشاريع محلية بعد. أنشئ مشروعك الأول من الأعلى.",
	"Local game project": "مشروع ألعاب محلي",
	"Project details": "تفاصيل المشروع",
	"Editor connection pending": "ربط المحرر قيد التطوير",
	"The project exists locally and has a project.godot file. Opening it in the integrated scene editor is not implemented yet.": "المشروع موجود محلياً ويحتوي ملف project.godot. فتحه داخل محرر المشاهد المدمج لم يُنفّذ بعد.",
	"Back to projects": "العودة إلى المشاريع",
	"Under development": "قيد التطوير",
	"This section is a real navigation destination in the shell prototype. Its production tools will be connected in later milestones.": "هذا القسم يعمل ضمن التنقل في النموذج الأولي. ستُربط أدواته الفعلية في المراحل القادمة.",
	"Back to home": "العودة للرئيسية",
	"Scene editor": "محرر المشاهد",
	"Sandbox prototype • Add cubes, select them, and change transforms.": "نموذج تجريبي • أضف المكعبات وحددها وعدّل مواقعها ودورانها وحجمها.",
	"Add cube": "إضافة مكعب",
	"Delete": "حذف",
	"Reset": "إعادة ضبط",
	"Selected: none": "لا يوجد عنصر محدد",
	"Move": "تحريك",
	"Rotate": "تدوير",
	"Scale": "تحجيم",
	"Touch: tap to select, one-finger drag to orbit, two-finger drag to pan, pinch to zoom. Use Move / Rotate / Scale and X / Y / Z to edit the selected object.": "اللمس: اضغط لتحديد المجسم، اسحب بإصبع واحد لتدوير المشهد، وبإصبعين لتحريكه، وقرّب أو باعد إصبعيك للتكبير والتصغير. استخدم التحريك أو التدوير أو التحجيم مع المحاور X وY وZ لتعديل المجسم المحدد.",
	"Could not create the project folder. Check device storage permissions.": "تعذّر إنشاء مجلد المشروع. تحقق من مساحة التخزين وأذوناتها.",
	"Could not write project.godot.": "تعذّرت كتابة ملف project.godot.",
	"Project created, but the main scene could not be written.": "تم إنشاء المشروع، لكن تعذّرت كتابة المشهد الرئيسي.",
	"Created locally: ": "تم الإنشاء محلياً: ",
	"Interface language": "لغة الواجهة",
	"Choose the language used by Q.": "اختر لغة واجهة Q.",
	"Switch language": "تبديل اللغة",
	"Arabic": "العربية",
	"English": "الإنجليزية",
	"Current language: ": "اللغة الحالية: ",
	"Open project": "فتح المشروع",
	"Open the saved project in Q's touch editor.": "افتح المشروع المحفوظ في محرر Q باللمس.",
	"Return to your local projects.": "ارجع إلى مشاريعك المحلية.",
	"Save": "حفظ",
	"Opened project: ": "تم فتح المشروع: ",
	"Saved: ": "تم الحفظ: ",
	"Create or open a project before saving.": "أنشئ مشروعاً أو افتحه قبل الحفظ.",
	"Could not prepare the scenes folder.": "تعذّر تجهيز مجلد المشاهد.",
	"Could not save the scene.": "تعذّر حفظ المشهد.",
	"Hierarchy": "المشهد",
	"Properties": "الخصائص",
	"Scene tree": "شجرة المشهد",
	"Add a primitive to the scene:": "أضف شكلاً إلى المشهد:",
	"Cube": "مكعب",
	"Sphere": "كرة",
	"Cylinder": "أسطوانة",
	"No object selected": "لم يتم تحديد عنصر",
}



var page_body: VBoxContainer
var status_label: Label
var current_page := "home"
var ui_language := "en"

var editor_viewport: SubViewport
var editor_camera: Camera3D
var editor_camera_pivot: Node3D
var editor_scene_root: Node3D
var selected_object: Node3D
var editor_slider: HSlider
var editor_selection_label: Label
var editor_hierarchy: VBoxContainer
var editor_property_label: Label
var editor_viewport_container: SubViewportContainer
var editor_is_rebuilding := false
var editor_transform_mode := "move"
var editor_axis := 0
var editor_cube_count := 0
var editor_object_types: Dictionary = {}
var editor_objects: Array[Node3D] = []
var touch_start := Vector2.ZERO
var pending_pick := false
var pending_pick_position := Vector2.ZERO
var active_touches: Dictionary = {}
var active_project_path := ""
var active_project_name := ""
var active_project_template := "3d"
var last_created_project_path := ""


func _tr(value: String) -> String:
	if ui_language == "ar":
		return AR_TRANSLATIONS.get(value, value)
	return value


func _physics_process(_delta: float) -> void:
	if pending_pick:
		pending_pick = false
		_editor_select_at(pending_pick_position)


func _ready() -> void:
	var user_args := OS.get_cmdline_user_args()
	ui_language = "ar" if OS.get_locale_language().begins_with("ar") or user_args.has("--smoke-arabic") else "en"
	_build_shell()
	if user_args.has("--smoke-create-projects"):
		_create_demo_project("2d", false)
		_create_demo_project("3d", false)
		print("NEXUS_USER_DATA_DIR=", OS.get_user_data_dir())
		get_tree().quit()
	elif user_args.has("--smoke-editor"):
		_show_page("editor")
	elif user_args.has("--smoke-project-editor"):
		_smoke_project_editor_persistence()
	else:
		_show_page("home")

func _notification(what: int) -> void:
	if what == NOTIFICATION_WM_SIZE_CHANGED and current_page == "editor" and is_node_ready() and not editor_is_rebuilding:
		call_deferred("_rebuild_editor_for_orientation")


func _rebuild_editor_for_orientation() -> void:
	if current_page != "editor" or page_body == null:
		return
	editor_is_rebuilding = true
	_show_page("editor")
	editor_is_rebuilding = false


func _build_shell() -> void:
	layout_direction = Control.LAYOUT_DIRECTION_RTL if ui_language == "ar" else Control.LAYOUT_DIRECTION_LTR
	var background := ColorRect.new()
	background.color = BG
	background.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	add_child(background)
	var q_theme := Theme.new()
	q_theme.default_font_size = 18
	theme = q_theme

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

	var logo := TextureRect.new()
	logo.texture = load("res://assets/q_icon.svg")
	logo.custom_minimum_size = Vector2(36, 36)
	logo.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	logo.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	header.add_child(logo)

	var brand := Label.new()
	brand.text = "Q"
	brand.add_theme_color_override("font_color", TEXT)
	brand.add_theme_font_size_override("font_size", 26)
	header.add_child(brand)

	var flexible_space := Control.new()
	flexible_space.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	header.add_child(flexible_space)

	var version := Label.new()
	version.text = _tr("EARLY BUILD")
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
	status_label.text = _tr("Local prototype • No account required")
	status_label.add_theme_color_override("font_color", MUTED)
	status_label.add_theme_font_size_override("font_size", 11)
	layout.add_child(status_label)

	var nav := HBoxContainer.new()
	nav.add_theme_constant_override("separation", 8)
	layout.add_child(nav)
	_add_nav_button(nav, "Home", "home")
	_add_nav_button(nav, "Editor", "editor")
	_add_nav_button(nav, "Projects", "projects")
	_add_nav_button(nav, "Assets", "assets")
	_add_nav_button(nav, "Settings", "settings")


func _add_nav_button(parent: HBoxContainer, caption: String, destination: String) -> void:
	var button := Button.new()
	button.text = _tr(caption)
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
		"editor":
			_add_editor_page()
		"projects":
			_add_projects_page()
		"project_details":
			_add_text("Select a project from the Projects page.")
		"assets":
			_add_info_page("Asset Library", "GLB / glTF import, materials, textures, and license tracking will be added in the asset pipeline milestone.")
		"settings":
			_add_settings_page()
		_:
			_add_home_page()


func _add_home_page() -> void:
	_add_heading("Create without limits.", "A mobile-first workspace for building 2D and 3D games.")
	_add_card("2D starter", "Create a lightweight 2D project with a sample shape.", "Create 2D", _create_demo_project.bind("2d"))
	_add_card("3D starter", "Create a 3D project with a camera, light, and sample cube.", "Create 3D", _create_demo_project.bind("3d"))
	_add_card("Scene editor sandbox", "Try a basic touch-controlled 3D viewport and object transforms. This is a sandbox, not yet linked to saved projects.", "Open editor", _show_page.bind("editor"))
	_add_card("Your workspace", "Browse projects stored locally on this device.", "View projects", _show_page.bind("projects"))
	_add_section_label("THE Q APPROACH")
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
				_add_card(entry, "Local game project", "Project details", _show_project_details.bind(project_path))
	directory.list_dir_end()

	if not found_project:
		_add_text("No local projects yet. Create your first project above.")


func _show_project_details(project_path: String) -> void:
	var metadata_path := project_path.path_join(".nexus/project.json")
	var metadata_file := FileAccess.open(metadata_path, FileAccess.READ)
	if metadata_file != null:
		var parsed: Variant = JSON.parse_string(metadata_file.get_as_text())
		metadata_file.close()
		if parsed is Dictionary:
			active_project_template = str(parsed.get("template", "3d"))
	active_project_path = project_path
	active_project_name = project_path.get_file()
	_show_page("project_details")
	_add_heading("Project details", active_project_name)
	_add_text(project_path)
	_add_card("Open project", "Open the saved project in Q's touch editor.", "Open editor", _open_active_project)
	_add_card("Back to projects", "Return to your local projects.", "Projects", _show_page.bind("projects"))


func _open_active_project() -> void:
	if active_project_path.is_empty():
		return
	_show_page("editor")




func _add_settings_page() -> void:
	_add_heading("Settings", "Choose the language used by Q.")
	var language_name := "Arabic" if ui_language == "ar" else "English"
	_add_card("Interface language", _tr("Current language: ") + _tr(language_name), "Switch language", _toggle_language)


func _toggle_language() -> void:
	ui_language = "en" if ui_language == "ar" else "ar"
	var destination := current_page
	for child in get_children():
		child.queue_free()
	_build_shell()
	_show_page(destination)


func _add_info_page(title_text: String, description: String) -> void:
	_add_heading(title_text, description)
	_add_card("Under development", "This section is a real navigation destination in the shell prototype. Its production tools will be connected in later milestones.", "Back to home", _show_page.bind("home"))


func _add_heading(title_text: String, subtitle: String) -> void:
	var title := Label.new()
	title.text = _tr(title_text)
	title.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	title.add_theme_color_override("font_color", TEXT)
	title.add_theme_font_size_override("font_size", 29)
	page_body.add_child(title)

	var detail := Label.new()
	detail.text = _tr(subtitle)
	detail.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	detail.add_theme_color_override("font_color", MUTED)
	detail.add_theme_font_size_override("font_size", 14)
	page_body.add_child(detail)


func _add_section_label(value: String) -> void:
	var label := Label.new()
	label.text = _tr(value)
	label.add_theme_color_override("font_color", ACCENT)
	label.add_theme_font_size_override("font_size", 11)
	page_body.add_child(label)


func _add_text(value: String) -> void:
	var label := Label.new()
	label.text = _tr(value)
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
	title.text = _tr(title_text)
	title.add_theme_color_override("font_color", TEXT)
	title.add_theme_font_size_override("font_size", 18)
	stack.add_child(title)

	var detail := Label.new()
	detail.text = _tr(description)
	detail.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	detail.add_theme_color_override("font_color", MUTED)
	detail.add_theme_font_size_override("font_size", 13)
	stack.add_child(detail)

	var button := Button.new()
	button.text = _tr(action_text)
	button.custom_minimum_size.y = 46
	button.pressed.connect(action)
	stack.add_child(button)



func _add_editor_page() -> void:
	var screen_size := get_viewport_rect().size
	var landscape := screen_size.x > screen_size.y
	var stage: BoxContainer = HBoxContainer.new() if landscape else VBoxContainer.new()
	stage.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	stage.size_flags_vertical = Control.SIZE_EXPAND_FILL
	stage.add_theme_constant_override("separation", 8)
	page_body.add_child(stage)

	editor_viewport = SubViewport.new()
	editor_viewport.size = Vector2i(1280, 720) if landscape else Vector2i(720, 960)
	editor_viewport.render_target_update_mode = SubViewport.UPDATE_ALWAYS
	editor_viewport.own_world_3d = true
	editor_viewport_container = SubViewportContainer.new()
	editor_viewport_container.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	editor_viewport_container.size_flags_vertical = Control.SIZE_EXPAND_FILL
	editor_viewport_container.custom_minimum_size = Vector2(360, 360) if landscape else Vector2(0, maxf(300.0, screen_size.y * 0.48))
	editor_viewport_container.stretch = true
	editor_viewport_container.add_child(editor_viewport)
	editor_viewport_container.gui_input.connect(_on_editor_viewport_input)
	stage.add_child(editor_viewport_container)

	var side_panel := PanelContainer.new()
	side_panel.custom_minimum_size = Vector2(270, 0) if landscape else Vector2(0, 190)
	side_panel.size_flags_horizontal = Control.SIZE_SHRINK_END if landscape else Control.SIZE_EXPAND_FILL
	side_panel.size_flags_vertical = Control.SIZE_EXPAND_FILL if landscape else Control.SIZE_SHRINK_END
	stage.add_child(side_panel)
	var side := VBoxContainer.new()
	side.add_theme_constant_override("separation", 6)
	side_panel.add_child(side)

	var tabs := HBoxContainer.new()
	side.add_child(tabs)
	_add_editor_button(tabs, "Hierarchy", _editor_show_hierarchy)
	_add_editor_button(tabs, "Assets", _editor_show_assets)
	_add_editor_button(tabs, "Properties", _editor_show_properties)

	editor_selection_label = Label.new()
	editor_selection_label.text = _tr("Selected: none")
	editor_selection_label.add_theme_color_override("font_color", ACCENT)
	editor_selection_label.add_theme_font_size_override("font_size", 16)
	side.add_child(editor_selection_label)

	editor_hierarchy = VBoxContainer.new()
	editor_hierarchy.size_flags_vertical = Control.SIZE_EXPAND_FILL
	side.add_child(editor_hierarchy)
	_editor_refresh_hierarchy()

	var actions := HBoxContainer.new()
	side.add_child(actions)
	_add_editor_button(actions, "Cube", _editor_add_cube)
	_add_editor_button(actions, "Sphere", _editor_add_sphere)
	_add_editor_button(actions, "Cylinder", _editor_add_cylinder)

	var modes := HBoxContainer.new()
	side.add_child(modes)
	_add_editor_button(modes, "Move", _editor_set_mode.bind("move"))
	_add_editor_button(modes, "Rotate", _editor_set_mode.bind("rotate"))
	_add_editor_button(modes, "Scale", _editor_set_mode.bind("scale"))

	var axes := HBoxContainer.new()
	side.add_child(axes)
	_add_editor_button(axes, "X", _editor_set_axis.bind(0))
	_add_editor_button(axes, "Y", _editor_set_axis.bind(1))
	_add_editor_button(axes, "Z", _editor_set_axis.bind(2))

	editor_slider = HSlider.new()
	editor_slider.min_value = -5
	editor_slider.max_value = 5
	editor_slider.step = 0.1
	editor_slider.custom_minimum_size.y = 42
	editor_slider.value_changed.connect(_editor_apply_transform)
	side.add_child(editor_slider)

	editor_property_label = Label.new()
	editor_property_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	editor_property_label.add_theme_color_override("font_color", MUTED)
	side.add_child(editor_property_label)

	var footer := HBoxContainer.new()
	footer.add_theme_constant_override("separation", 6)
	page_body.add_child(footer)
	_add_editor_button(footer, "Delete", _editor_delete_selected)
	_add_editor_button(footer, "Reset", _editor_reset_scene)
	_add_editor_button(footer, "Save", _editor_save_project)
	_add_editor_button(footer, "Projects", _show_page.bind("projects"))

	_editor_create_world()
	if active_project_path.is_empty():
		_editor_reset_scene()
	else:
		_editor_load_project()
	_editor_refresh_hierarchy()


func _editor_show_hierarchy() -> void:
	_editor_refresh_hierarchy()


func _editor_show_assets() -> void:
	if editor_hierarchy == null:
		return
	for child in editor_hierarchy.get_children():
		child.queue_free()
	var hint := Label.new()
	hint.text = _tr("Add a primitive to the scene:")
	editor_hierarchy.add_child(hint)
	for item in ["Cube", "Sphere", "Cylinder"]:
		var button := Button.new()
		button.text = _tr(item)
		button.custom_minimum_size.y = 48
		button.pressed.connect(_editor_add_primitive.bind(item.to_lower()))
		editor_hierarchy.add_child(button)


func _editor_show_properties() -> void:
	_editor_update_properties()


func _editor_refresh_hierarchy() -> void:
	if editor_hierarchy == null:
		return
	for child in editor_hierarchy.get_children():
		child.queue_free()
	var title := Label.new()
	title.text = _tr("Scene tree")
	title.add_theme_font_size_override("font_size", 16)
	editor_hierarchy.add_child(title)
	for object in editor_objects:
		if not is_instance_valid(object):
			continue
		var item := Button.new()
		item.text = "◆ " + object.name
		item.custom_minimum_size.y = 42
		item.pressed.connect(_editor_select_object.bind(object))
		editor_hierarchy.add_child(item)


func _editor_update_properties() -> void:
	if editor_property_label == null:
		return
	if selected_object == null or not is_instance_valid(selected_object):
		editor_property_label.text = _tr("No object selected")
		return
	editor_property_label.text = "%s\nP: %s\nR: %s\nS: %s" % [
		selected_object.name,
		str(selected_object.position.snapped(Vector3.ONE * 0.01)),
		str(selected_object.rotation_degrees.snapped(Vector3.ONE * 0.1)),
		str(selected_object.scale.snapped(Vector3.ONE * 0.01))
	]

func _editor_create_world() -> void:
	editor_scene_root = Node3D.new()
	editor_scene_root.name = "QSceneRoot"
	editor_viewport.add_child(editor_scene_root)
	var world_environment := WorldEnvironment.new()
	var environment := Environment.new()
	environment.background_mode = Environment.BG_COLOR
	environment.background_color = Color("#9BC9E8")
	environment.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR
	environment.ambient_light_color = Color("#FFFFFF")
	environment.ambient_light_energy = 0.8
	world_environment.environment = environment
	editor_viewport.add_child(world_environment)
	var floor := MeshInstance3D.new()
	floor.name = "EditorFloor"
	var floor_mesh := PlaneMesh.new()
	floor_mesh.size = Vector2(24, 24)
	floor.mesh = floor_mesh
	var floor_material := StandardMaterial3D.new()
	floor_material.albedo_color = Color("#D5E1EC")
	floor_material.roughness = 1.0
	floor.material_override = floor_material
	floor.position.y = -0.03
	editor_viewport.add_child(floor)
	var grid := MeshInstance3D.new()
	grid.name = "EditorGrid"
	var grid_mesh := ImmediateMesh.new()
	grid_mesh.surface_begin(Mesh.PRIMITIVE_LINES)
	for step in range(-10, 11):
		grid_mesh.surface_add_vertex(Vector3(float(step), 0.005, -10))
		grid_mesh.surface_add_vertex(Vector3(float(step), 0.005, 10))
		grid_mesh.surface_add_vertex(Vector3(-10, 0.005, float(step)))
		grid_mesh.surface_add_vertex(Vector3(10, 0.005, float(step)))
	grid_mesh.surface_end()
	grid.mesh = grid_mesh
	var grid_material := StandardMaterial3D.new()
	grid_material.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	grid_material.albedo_color = Color("#8294A8")
	grid.material_override = grid_material
	editor_viewport.add_child(grid)
	var sun := DirectionalLight3D.new()
	sun.rotation_degrees = Vector3(-48, -32, 0)
	sun.light_energy = 1.2
	editor_viewport.add_child(sun)
	editor_camera_pivot = Node3D.new()
	editor_viewport.add_child(editor_camera_pivot)
	editor_camera = Camera3D.new()
	editor_camera.position = Vector3(0, 2.8, 6.2)
	editor_camera.fov = 55.0
	editor_camera_pivot.add_child(editor_camera)
	editor_camera.look_at(Vector3.ZERO, Vector3.UP)
	editor_camera.current = true


func _editor_load_project() -> void:
	var data_path := active_project_path.path_join("scenes/q_scene.json")
	if not FileAccess.file_exists(data_path):
		_editor_reset_scene()
		return
	var file := FileAccess.open(data_path, FileAccess.READ)
	if file == null:
		_editor_reset_scene()
		return
	var parsed: Variant = JSON.parse_string(file.get_as_text())
	file.close()
	if not parsed is Dictionary:
		_editor_reset_scene()
		return
	var entries: Variant = parsed.get("objects", [])
	if not entries is Array:
		_editor_reset_scene()
		return
	editor_objects.clear()
	editor_cube_count = 0
	for entry in entries:
		if not entry is Dictionary:
			continue
		_editor_add_primitive(str(entry.get("primitive", "cube")))
		var object: Node3D = editor_objects.back()
		object.name = str(entry.get("name", object.name))
		object.position = _json_to_vector3(entry.get("position", [0.0, 0.5, 0.0]), Vector3(0, 0.5, 0))
		object.rotation_degrees = _json_to_vector3(entry.get("rotation", [0.0, 0.0, 0.0]), Vector3.ZERO)
		object.scale = _json_to_vector3(entry.get("scale", [1.0, 1.0, 1.0]), Vector3.ONE)
	if editor_objects.is_empty():
		selected_object = null
		editor_selection_label.text = _tr("Selected: none")
		_editor_update_slider()
	else:
		_editor_select_object(editor_objects[0])
	status_label.text = _tr("Opened project: ") + active_project_name


func _json_to_vector3(value: Variant, fallback: Vector3) -> Vector3:
	if value is Array and value.size() >= 3:
		return Vector3(float(value[0]), float(value[1]), float(value[2]))
	return fallback


func _editor_save_project() -> void:
	if active_project_path.is_empty():
		status_label.text = _tr("Create or open a project before saving.")
		return
	var objects: Array[Dictionary] = []
	for object in editor_objects:
		if not is_instance_valid(object):
			continue
		objects.append({
			"name": object.name,
			"primitive": str(object.get_meta("q_primitive", "cube")),
			"position": [object.position.x, object.position.y, object.position.z],
			"rotation": [object.rotation_degrees.x, object.rotation_degrees.y, object.rotation_degrees.z],
			"scale": [object.scale.x, object.scale.y, object.scale.z]
		})
	var scenes_dir := active_project_path.path_join("scenes")
	if DirAccess.make_dir_recursive_absolute(ProjectSettings.globalize_path(scenes_dir)) != OK:
		status_label.text = _tr("Could not prepare the scenes folder.")
		return
	var file := FileAccess.open(scenes_dir.path_join("q_scene.json"), FileAccess.WRITE)
	if file == null:
		status_label.text = _tr("Could not save the scene.")
		return
	file.store_string(JSON.stringify({"version": 1, "objects": objects}, "\t") + "\n")
	file.close()
	if not _editor_write_runtime_scene(objects):
		status_label.text = _tr("Scene data saved, but the Godot runtime scene could not be written.")
		return
	status_label.text = _tr("Saved: ") + active_project_name


func _editor_write_runtime_scene(objects: Array[Dictionary]) -> bool:
	var scene_text := "[gd_scene load_steps=4 format=3]\n\n"
	scene_text += "[sub_resource type=\"BoxMesh\" id=\"BoxMesh_Q\"]\n\n"
	scene_text += "[sub_resource type=\"SphereMesh\" id=\"SphereMesh_Q\"]\n\n"
	scene_text += "[sub_resource type=\"CylinderMesh\" id=\"CylinderMesh_Q\"]\n\n"
	scene_text += "[node name=\"Main\" type=\"Node3D\"]\n\n"
	scene_text += "[node name=\"DirectionalLight3D\" type=\"DirectionalLight3D\" parent=\".\"]\nrotation_degrees = Vector3(-48, -32, 0)\nlight_energy = 1.2\n\n"
	scene_text += "[node name=\"Camera3D\" type=\"Camera3D\" parent=\".\"]\nposition = Vector3(0, 2.8, 6.2)\nrotation_degrees = Vector3(-24, 0, 0)\ncurrent = true\n\n"
	for entry in objects:
		var node_name := str(entry.get("name", "Cube")).replace(" ", "_").replace("/", "_").replace("\\", "_").replace("\"", "")
		var primitive := str(entry.get("primitive", "cube"))
		var mesh_id := "BoxMesh_Q"
		if primitive == "sphere":
			mesh_id = "SphereMesh_Q"
		elif primitive == "cylinder":
			mesh_id = "CylinderMesh_Q"
		var position := _json_to_vector3(entry.get("position", [0.0, 0.5, 0.0]), Vector3(0, 0.5, 0))
		var rotation := _json_to_vector3(entry.get("rotation", [0.0, 0.0, 0.0]), Vector3.ZERO)
		var scale_value := _json_to_vector3(entry.get("scale", [1.0, 1.0, 1.0]), Vector3.ONE)
		scene_text += "[node name=\"%s\" type=\"MeshInstance3D\" parent=\".\"]\nmesh = SubResource(\"%s\")\nposition = Vector3(%s, %s, %s)\nrotation_degrees = Vector3(%s, %s, %s)\nscale = Vector3(%s, %s, %s)\n\n" % [
			node_name, mesh_id,
			str(position.x), str(position.y), str(position.z),
			str(rotation.x), str(rotation.y), str(rotation.z),
			str(scale_value.x), str(scale_value.y), str(scale_value.z)
		]
	var scene_path := active_project_path.path_join("scenes/main.tscn")
	var scene_file := FileAccess.open(scene_path, FileAccess.WRITE)
	if scene_file == null:
		return false
	scene_file.store_string(scene_text)
	scene_file.close()
	return true

func _make_editor_spacer() -> Control:
	var spacer := Control.new()
	spacer.custom_minimum_size.y = 4
	return spacer


func _add_editor_button(parent: BoxContainer, caption: String, action: Callable) -> void:
	var button := Button.new()
	button.text = _tr(caption)
	button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	button.custom_minimum_size = Vector2(0, 50)
	button.add_theme_font_size_override("font_size", 16)
	var normal := StyleBoxFlat.new()
	normal.bg_color = PANEL_ALT
	normal.set_corner_radius_all(10)
	normal.content_margin_left = 10
	normal.content_margin_right = 10
	normal.content_margin_top = 8
	normal.content_margin_bottom = 8
	button.add_theme_stylebox_override("normal", normal)
	var hover := normal.duplicate() as StyleBoxFlat
	hover.bg_color = Color("#29405B")
	button.add_theme_stylebox_override("hover", hover)
	var pressed := normal.duplicate() as StyleBoxFlat
	pressed.bg_color = Color("#315B69")
	button.add_theme_stylebox_override("pressed", pressed)
	button.add_theme_color_override("font_color", TEXT)
	button.pressed.connect(action)
	parent.add_child(button)


func _editor_add_cube() -> void:
	_editor_add_primitive("cube")


func _editor_add_sphere() -> void:
	_editor_add_primitive("sphere")


func _editor_add_cylinder() -> void:
	_editor_add_primitive("cylinder")


func _editor_add_primitive(kind: String) -> void:
	if editor_scene_root == null:
		return
	editor_cube_count += 1
	var object := Node3D.new()
	object.name = kind.capitalize() + str(editor_cube_count)
	object.position = Vector3(float((editor_cube_count - 1) % 3) - 1, 0.5, float((editor_cube_count - 1) / 3) * -1.5)
	var body := StaticBody3D.new()
	body.name = "Body"
	var collision := CollisionShape3D.new()
	var mesh_instance := MeshInstance3D.new()
	mesh_instance.name = "MeshInstance3D"
	match kind:
		"sphere":
			collision.shape = SphereShape3D.new()
			mesh_instance.mesh = SphereMesh.new()
		"cylinder":
			collision.shape = CylinderShape3D.new()
			mesh_instance.mesh = CylinderMesh.new()
		_:
			collision.shape = BoxShape3D.new()
			mesh_instance.mesh = BoxMesh.new()
	var material := StandardMaterial3D.new()
	var palette := [Color("#4D8DCE"), Color("#D18B4B"), Color("#8C78D8"), Color("#55B99A")]
	var base_color: Color = palette[(editor_cube_count - 1) % palette.size()]
	material.albedo_color = base_color
	mesh_instance.material_override = material
	body.add_child(collision)
	body.add_child(mesh_instance)
	object.add_child(body)
	editor_scene_root.add_child(object)
	object.set_meta("base_color", base_color)
	object.set_meta("q_primitive", kind)
	editor_objects.append(object)
	_editor_select_object(object)
	_editor_refresh_hierarchy()

func _editor_select_object(object: Node3D) -> void:
	if selected_object != null and is_instance_valid(selected_object):
		var previous_mesh := selected_object.get_node_or_null("Body/MeshInstance3D") as MeshInstance3D
		if previous_mesh != null:
			var previous_material := previous_mesh.material_override as StandardMaterial3D
			if previous_material != null:
				previous_material.albedo_color = selected_object.get_meta("base_color", Color.WHITE)
	selected_object = object
	var selected_mesh := selected_object.get_node_or_null("Body/MeshInstance3D") as MeshInstance3D
	if selected_mesh != null:
		var selected_material := selected_mesh.material_override as StandardMaterial3D
		if selected_material != null:
			selected_material.albedo_color = ACCENT
	editor_selection_label.text = _tr("Selected: ") + selected_object.name
	_editor_update_slider()
	_editor_update_properties()
	_editor_refresh_hierarchy()


func _editor_select_at(screen_position: Vector2) -> void:
	if editor_camera == null or editor_viewport == null:
		return
	var ray_origin := editor_camera.project_ray_origin(screen_position)
	var ray_end := ray_origin + editor_camera.project_ray_normal(screen_position) * 100.0
	var query := PhysicsRayQueryParameters3D.create(ray_origin, ray_end)
	var hit := editor_viewport.world_3d.direct_space_state.intersect_ray(query)
	if hit.is_empty():
		return
	var collider := hit.get("collider") as Node3D
	if collider != null and collider.get_parent() is Node3D:
		_editor_select_object(collider.get_parent() as Node3D)


func _on_editor_viewport_input(event: InputEvent) -> void:
	if event is InputEventScreenTouch:
		if event.pressed:
			active_touches[event.index] = event.position
			if active_touches.size() == 1:
				touch_start = event.position
		elif event.position.distance_to(touch_start) < 12.0 and active_touches.size() <= 1:
			pending_pick_position = event.position
			pending_pick = true
		active_touches.erase(event.index)
	elif event is InputEventScreenDrag:
		active_touches[event.index] = event.position
		if active_touches.size() >= 2:
			_editor_pan(event.relative)
		else:
			_editor_orbit(event.relative)
	elif event is InputEventMagnifyGesture:
		editor_camera.position.z = clampf(editor_camera.position.z / event.factor, 3.0, 18.0)
	elif event is InputEventMouseButton:
		if event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
			pending_pick_position = event.position
			pending_pick = true
		elif event.pressed and event.button_index == MOUSE_BUTTON_WHEEL_UP:
			editor_camera.position.z = maxf(3.0, editor_camera.position.z - 0.6)
		elif event.pressed and event.button_index == MOUSE_BUTTON_WHEEL_DOWN:
			editor_camera.position.z = minf(18.0, editor_camera.position.z + 0.6)
	elif event is InputEventMouseMotion and Input.is_mouse_button_pressed(MOUSE_BUTTON_RIGHT):
		_editor_orbit(event.relative)


func _editor_orbit(delta: Vector2) -> void:
	if editor_camera_pivot == null:
		return
	editor_camera_pivot.rotation.y -= delta.x * 0.008
	editor_camera_pivot.rotation.x = clampf(editor_camera_pivot.rotation.x - delta.y * 0.008, -1.0, 1.0)




func _editor_pan(delta: Vector2) -> void:
	if editor_camera == null or editor_camera_pivot == null:
		return
	var camera_right := editor_camera.global_transform.basis.x
	var camera_up := editor_camera.global_transform.basis.y
	var pan_scale := editor_camera.position.length() * 0.0015
	editor_camera_pivot.position += (-camera_right * delta.x + camera_up * delta.y) * pan_scale


func _editor_set_mode(mode: String) -> void:
	editor_transform_mode = mode
	match mode:
		"move":
			editor_slider.min_value = -5
			editor_slider.max_value = 5
			editor_slider.step = 0.1
		"rotate":
			editor_slider.min_value = -180
			editor_slider.max_value = 180
			editor_slider.step = 1
		"scale":
			editor_slider.min_value = 0.1
			editor_slider.max_value = 3
			editor_slider.step = 0.05
	_editor_update_slider()


func _editor_set_axis(axis: int) -> void:
	editor_axis = clampi(axis, 0, 2)
	_editor_update_slider()


func _editor_update_slider() -> void:
	if editor_slider == null:
		return
	if selected_object == null or not is_instance_valid(selected_object):
		editor_slider.value = 0 if editor_transform_mode != "scale" else 1
		return
	var vector: Vector3
	match editor_transform_mode:
		"move":
			vector = selected_object.position
		"rotate":
			vector = selected_object.rotation_degrees
		"scale":
			vector = selected_object.scale
	editor_slider.value = vector[editor_axis]


func _editor_apply_transform(value: float) -> void:
	if selected_object == null or not is_instance_valid(selected_object):
		return
	var vector: Vector3
	match editor_transform_mode:
		"move":
			vector = selected_object.position
		"rotate":
			vector = selected_object.rotation_degrees
		"scale":
			vector = selected_object.scale
	vector[editor_axis] = value
	match editor_transform_mode:
		"move":
			selected_object.position = vector
		"rotate":
			selected_object.rotation_degrees = vector
		"scale":
			selected_object.scale = vector


func _editor_delete_selected() -> void:
	if selected_object == null or not is_instance_valid(selected_object):
		return
	selected_object.queue_free()
	editor_objects.erase(selected_object)
	selected_object = null
	editor_selection_label.text = _tr("Selected: none")
	_editor_update_slider()
	_editor_update_properties()
	_editor_refresh_hierarchy()


func _editor_reset_scene() -> void:
	if editor_scene_root == null:
		return
	for object in editor_objects:
		if is_instance_valid(object):
			object.queue_free()
	editor_objects.clear()
	editor_cube_count = 0
	selected_object = null
	editor_object_types.clear()
	_editor_add_cube()
	_editor_refresh_hierarchy()


func _create_demo_project(template: String = "3d", refresh_ui: bool = true) -> void:
	var root_path := "user://NEXUSProjects"
	var template_name := "2D" if template == "2d" else "3D"
	var project_name := "First" + template_name + "Project"
	var project_path := root_path.path_join(project_name)
	var suffix := 2
	while DirAccess.dir_exists_absolute(ProjectSettings.globalize_path(project_path)):
		project_name = "First" + template_name + "Project-" + str(suffix)
		project_path = root_path.path_join(project_name)
		suffix += 1

	last_created_project_path = project_path
	var absolute_path := ProjectSettings.globalize_path(project_path)
	var scenes_path := absolute_path.path_join("scenes")
	if DirAccess.make_dir_recursive_absolute(scenes_path) != OK:
		status_label.text = _tr("Could not create the project folder. Check device storage permissions.")
		return

	var project_file := FileAccess.open(absolute_path.path_join("project.godot"), FileAccess.WRITE)
	if project_file == null:
		status_label.text = _tr("Could not write project.godot.")
		return
	project_file.store_string('; Q starter project\nconfig_version=5\n\n[application]\nconfig/name="' + project_name + '"\nrun/main_scene="res://scenes/main.tscn"\n\n[rendering]\nrenderer/rendering_method="gl_compatibility"\nrenderer/rendering_method.mobile="gl_compatibility"\n')
	project_file.close()

	var scene_file := FileAccess.open(scenes_path.path_join("main.tscn"), FileAccess.WRITE)
	if scene_file == null:
		status_label.text = _tr("Project created, but the main scene could not be written.")
		return
	var scene_text: String
	if template == "2d":
		scene_text = '[gd_scene format=3]\n\n[node name="Main" type="Node2D"]\n\n[node name="DemoShape" type="Polygon2D" parent="."]\nposition = Vector2(576, 324)\ncolor = Color(0.18, 0.55, 0.92, 1)\npolygon = PackedVector2Array(-120, -80, 120, -80, 120, 80, -120, 80)\n'
	else:
		scene_text = '[gd_scene load_steps=2 format=3]\n\n[sub_resource type="BoxMesh" id="BoxMesh_main"]\n\n[node name="Main" type="Node3D"]\n\n[node name="DemoCube" type="MeshInstance3D" parent="."]\nmesh = SubResource("BoxMesh_main")\n'
	scene_file.store_string(scene_text)
	scene_file.close()

	var metadata_dir := absolute_path.path_join(".nexus")
	if DirAccess.make_dir_recursive_absolute(metadata_dir) != OK:
		status_label.text = _tr("Project created, but Q metadata folder could not be created.")
		return
	var metadata := {
		"schema_version": 1,
		"project_id": "nexus-" + str(Time.get_unix_time_from_system()) + "-" + str(randi()),
		"name": project_name,
		"engine": "godot",
		"template": template,
		"created_utc": Time.get_datetime_string_from_system(true),
		"minimum_nexus_version": "0.1.0"
	}
	var metadata_file := FileAccess.open(metadata_dir.path_join("project.json"), FileAccess.WRITE)
	if metadata_file == null:
		status_label.text = _tr("Project created, but Q metadata could not be written.")
		return
	metadata_file.store_string(JSON.stringify(metadata, "\t") + "\n")
	metadata_file.close()

	if status_label != null:
		status_label.text = _tr("Created locally: ") + project_name
	print("NEXUS_PROJECT_CREATED=", project_name)
	if refresh_ui:
		_show_page("projects")



func _smoke_project_editor_persistence() -> void:
	_create_demo_project("3d", false)
	if last_created_project_path.is_empty():
		push_error("Q_PROJECT_EDITOR_SMOKE_FAILED: project creation failed")
		get_tree().quit(1)
		return
	active_project_path = last_created_project_path
	active_project_name = active_project_path.get_file()
	_show_page("editor")
	_editor_save_project()
	var saved_path := active_project_path.path_join("scenes/q_scene.json")
	if not FileAccess.file_exists(saved_path):
		push_error("Q_PROJECT_EDITOR_SMOKE_FAILED: scene file missing after save")
		get_tree().quit(1)
		return
	var runtime_scene_path := active_project_path.path_join("scenes/main.tscn")
	if not FileAccess.file_exists(runtime_scene_path):
		push_error("Q_PROJECT_EDITOR_SMOKE_FAILED: runnable Godot main scene missing")
		get_tree().quit(1)
		return
	var runtime_scene := FileAccess.get_file_as_string(runtime_scene_path)
	if not runtime_scene.contains("MeshInstance3D") or not runtime_scene.contains("Camera3D"):
		push_error("Q_PROJECT_EDITOR_SMOKE_FAILED: runtime scene is incomplete")
		get_tree().quit(1)
		return
	var saved_file := FileAccess.open(saved_path, FileAccess.READ)
	if saved_file == null:
		push_error("Q_PROJECT_EDITOR_SMOKE_FAILED: could not read saved scene")
		get_tree().quit(1)
		return
	var saved_data: Variant = JSON.parse_string(saved_file.get_as_text())
	saved_file.close()
	if not saved_data is Dictionary or not saved_data.get("objects", []) is Array or saved_data.get("objects", []).is_empty():
		push_error("Q_PROJECT_EDITOR_SMOKE_FAILED: saved scene has no objects")
		get_tree().quit(1)
		return
	_show_page("editor")
	if editor_objects.size() != saved_data.get("objects", []).size():
		push_error("Q_PROJECT_EDITOR_SMOKE_FAILED: reopened scene object count mismatch")
		get_tree().quit(1)
		return
	print("Q_PROJECT_EDITOR_PERSISTENCE_OK=", active_project_path)
	get_tree().quit()
