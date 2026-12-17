# Installing the NEXUS Mobile Workspace addon

The addon is a Godot editor plugin. It runs inside the Godot editor, not inside an exported game.

## Install

**Simplest path:** download the `NEXUS-3D-Starter-Template` artifact from a successful Android preview workflow run, extract it, and open the extracted folder in Godot 4.8. The addon is already included and enabled.

**For an existing project:**
1. Download the artifact named `NEXUS-Mobile-Workspace-addon` from a successful Android preview workflow run.
2. Extract the ZIP into your Godot project root. It contains `addons/nexus_mobile_workspace/`.
3. Open **Project > Project Settings > Plugins**.
4. Enable **NEXUS Mobile Workspace**.
5. Open a 3D scene. The NEXUS dock appears in the editor.

## Available actions

- Create a new starter 3D scene.
- Add a cube, camera, or directional light.
- Move selected 3D nodes along X.
- Inspect selected nodes.
- Save the scene and run the main scene.
- Undo and redo supported add/move actions through Godot's editor history.

## Compatibility note

This addon currently targets Godot 4.8 and has been loaded in headless CI. Its dock layout and touch usability still need physical Android validation. Keep a backup before testing editor plugins on important projects.
