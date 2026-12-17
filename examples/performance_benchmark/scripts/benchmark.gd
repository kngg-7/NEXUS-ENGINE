extends Node3D

@export_range(50, 2000, 50) var object_count := 300
@export_range(5.0, 60.0, 1.0) var duration_seconds := 15.0

var elapsed := 0.0
var frame_times_ms: Array[float] = []
var benchmark_group: Node3D
var status_label: Label
var finished := false


func _ready() -> void:
	_build_scene()
	_build_overlay()
	_spawn_objects()
	print("NEXUS_BENCHMARK_START count=", object_count, " duration=", duration_seconds)


func _process(delta: float) -> void:
	if finished:
		return
	elapsed += delta
	frame_times_ms.append(delta * 1000.0)
	if benchmark_group != null:
		benchmark_group.rotation.y += delta * 0.12
	if status_label != null:
		status_label.text = "NEXUS benchmark running\nObjects: %d\nElapsed: %.1f / %.1f s" % [object_count, elapsed, duration_seconds]
	if elapsed >= duration_seconds:
		_finish_benchmark()


func _build_scene() -> void:
	var environment_node := WorldEnvironment.new()
	var environment := Environment.new()
	environment.background_mode = Environment.BG_COLOR
	environment.background_color = Color("#101B2B")
	environment_node.environment = environment
	add_child(environment_node)

	var camera := Camera3D.new()
	camera.position = Vector3(0, 13, 24)
	add_child(camera)
	camera.look_at(Vector3.ZERO, Vector3.UP)
	camera.current = true

	var light := DirectionalLight3D.new()
	light.rotation_degrees = Vector3(-55, -30, 0)
	add_child(light)

	var floor := MeshInstance3D.new()
	var floor_mesh := PlaneMesh.new()
	floor_mesh.size = Vector2(42, 42)
	floor.mesh = floor_mesh
	floor.position.y = -0.6
	var floor_material := StandardMaterial3D.new()
	floor_material.albedo_color = Color("#26384D")
	floor.material_override = floor_material
	add_child(floor)

	benchmark_group = Node3D.new()
	benchmark_group.name = "BenchmarkObjects"
	add_child(benchmark_group)


func _build_overlay() -> void:
	var canvas := CanvasLayer.new()
	add_child(canvas)
	var panel := PanelContainer.new()
	panel.position = Vector2(16, 16)
	panel.custom_minimum_size = Vector2(300, 110)
	canvas.add_child(panel)
	status_label = Label.new()
	status_label.text = "Preparing benchmark..."
	status_label.add_theme_font_size_override("font_size", 18)
	panel.add_child(status_label)


func _spawn_objects() -> void:
	var mesh := BoxMesh.new()
	mesh.size = Vector3(0.65, 0.65, 0.65)
	var material := StandardMaterial3D.new()
	material.albedo_color = Color("#72B7E8")
	var rng := RandomNumberGenerator.new()
	rng.seed = 481516

	var side := int(ceil(sqrt(float(object_count))))
	for index in range(object_count):
		var instance := MeshInstance3D.new()
		instance.mesh = mesh
		instance.material_override = material
		var x := float(index % side) - float(side) / 2.0
		var z := float(index / side) - float(side) / 2.0
		instance.position = Vector3(x * 1.2, rng.randf_range(0.0, 1.2), z * 1.2)
		benchmark_group.add_child(instance)


func _finish_benchmark() -> void:
	finished = true
	if frame_times_ms.is_empty():
		return

	var sorted := frame_times_ms.duplicate()
	sorted.sort()
	var total := 0.0
	for sample in frame_times_ms:
		total += sample
	var average_ms := total / float(frame_times_ms.size())
	var p95_index := clampi(int(ceil(float(sorted.size()) * 0.95)) - 1, 0, sorted.size() - 1)
	var p99_index := clampi(int(ceil(float(sorted.size()) * 0.99)) - 1, 0, sorted.size() - 1)
	var report := {
		"project": "NEXUS Device Benchmark",
		"godot_version": Engine.get_version_info().get("string", "unknown"),
		"renderer": "gl_compatibility",
		"object_count": object_count,
		"duration_seconds": elapsed,
		"sample_count": frame_times_ms.size(),
		"average_frame_ms": average_ms,
		"average_fps": 1000.0 / maxf(average_ms, 0.001),
		"p95_frame_ms": sorted[p95_index],
		"p99_frame_ms": sorted[p99_index],
		"static_memory_bytes": int(Performance.get_monitor(Performance.MEMORY_STATIC)),
		"render_objects_last_frame": int(Performance.get_monitor(Performance.RENDER_TOTAL_OBJECTS_IN_FRAME)),
		"render_primitives_last_frame": int(Performance.get_monitor(Performance.RENDER_TOTAL_PRIMITIVES_IN_FRAME)),
		"timestamp_unix": int(Time.get_unix_time_from_system())
	}
	var output := FileAccess.open("user://nexus_benchmark.json", FileAccess.WRITE)
	if output != null:
		output.store_string(JSON.stringify(report, "\t"))
		output.close()
	status_label.text = "Benchmark complete\nAverage: %.1f FPS\nP95 frame: %.2f ms\nSaved: user://nexus_benchmark.json" % [report["average_fps"], report["p95_frame_ms"]]
	print("NEXUS_BENCHMARK_RESULT=", JSON.stringify(report))
