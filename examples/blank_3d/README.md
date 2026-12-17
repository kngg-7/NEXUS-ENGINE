# NEXUS Blank 3D Starter

A tiny Godot 4.8-compatible 3D project used to verify project structure and the NEXUS validation workflow.

## Open

Open this folder in Godot 4.8-stable. The main scene contains a camera, directional light, and a single colored cube.

## Renderer

The project starts with the Compatibility renderer to provide a conservative baseline for mobile hardware. This is not a promise that every device or game will run smoothly; profile target devices and change renderer only after capability checks.

## Validation

From the repository root:

```bash
python tools/validate_project.py examples/blank_3d
```

The structural validator checks the main-scene path and local scene resource references. It is not a replacement for opening/importing/running the project in the Godot editor.
