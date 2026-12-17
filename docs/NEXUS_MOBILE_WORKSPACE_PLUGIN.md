# NEXUS Mobile Workspace Editor Plugin

This addon is an early editor-side integration experiment for Godot 4.8. Its labels and dock direction follow the device/editor locale for Arabic RTL or English.

## What it does

When the project is opened in the Godot editor, the **NEXUS Mobile Workspace** dock appears with large controls to:

- Create and save a starter 2D scene with a sample polygon shape.
- Create and save a starter 3D scene with a camera, directional light, and cube.
- Add a 2D polygon shape to the active 2D scene.
- Add more 3D cubes to the active scene.
- Add a camera.
- Add a directional light.
- Move selected 3D nodes along the X axis.
- Undo and redo NEXUS scene actions through Godot's editor undo history.
- Inspect the selected node.
- Save the active scene.
- Run the main scene.

Changes are made through Godot's editor APIs and mark the scene as modified.

## What it does not do

- It does not replace the Godot editor UI.
- It does not provide a complete scene tree, transform gizmo, asset browser, or timeline.
- It does not run as an editor inside the exported NEXUS Android preview APK.
- Undo/redo is wired for NEXUS add-node and move actions in 2D and 3D; more complex operations still need coverage.
- It has not yet been manually validated on a physical Android device.

## Use

Open `examples/mobile_shell_prototype` in Godot 4.8. The addon is enabled in that prototype project's `project.godot`. Open a 2D or 3D scene; the NEXUS dock will appear in the editor.

The dock is a compatibility experiment. Its placement and usability on Android must be checked on a real device before it is treated as the final mobile workspace.
