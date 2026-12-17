# NEXUS Device Performance Benchmark

A small Godot 4.8 project for measuring a repeatable 3D workload on real Android devices.

## Run

1. Open this project in Godot 4.8.
2. Run the main scene on the target Android device.
3. Let the test finish; it runs for 15 seconds by default.
4. Find `nexus_benchmark.json` in the app's Godot user-data directory.

Change `object_count` and `duration_seconds` on the root benchmark node to test different loads. Suggested counts: 150 (low), 300 (medium), 700 (high), and 1200 (stress).

## Metrics

The report records average FPS, average frame time, P95/P99 frame time, static memory, and render object/primitive counts.

Run each profile at least three times after the device has cooled down. Record the phone model, Android version, renderer, battery state, and ambient/thermal conditions. Do not compare runs taken under different thermal states.

This is an early benchmark harness, not a universal performance guarantee. Results must be gathered on physical devices.
