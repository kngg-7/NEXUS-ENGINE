# NEXUS Mobile Shell Prototype

This is an early, runnable UI shell experiment for the Android-first NEXUS editor direction.

## Included now

- Dark, responsive Control-based interface.
- Bottom navigation for Home, Projects, Assets, and Settings.
- Local project creation under Godot's `user://NEXUSProjects` directory.
- Creates a minimal Godot project and a starter 3D scene without network access.

## Not included yet

- Opening/importing existing projects from arbitrary Android folders.
- Embedding the Godot editor or viewport.
- Scene tree, inspector, touch transform gizmos, asset importer, or export UI.
- Android APK export/signing integration.

This prototype is deliberately honest about its scope. It validates the first shell/navigation and local project-generation step only.

## Run

Open this folder with Godot 4.8-stable and run the project. Use the Compatibility renderer for the initial mobile baseline.
