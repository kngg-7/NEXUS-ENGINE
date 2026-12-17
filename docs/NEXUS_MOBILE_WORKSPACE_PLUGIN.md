# Q Mobile Workspace and Optional AI Assistant

This Godot 4.8 editor addon provides large controls for common scene tasks. It is an editor dock, not a replacement for the complete Godot editor interface.

## Scene tools
- Create and save starter 2D and 3D scenes.
- Add 2D polygon shapes, 3D cubes, cameras and directional lights.
- Move selected 3D nodes.
- Undo and redo Q scene actions.
- Inspect selections, save scenes and run the main scene.

## Optional AI assistant
The dock includes an optional OpenAI-compatible chat endpoint. Configure the endpoint and model, then provide the API key through the process environment variable \`Q_AI_API_KEY\`.

The key entered in the dock is kept in memory only and cleared when Q closes; it is not written to project files or editor settings. The field is password-masked. Requests include only the prompt and basic active-scene metadata (scene path, root name and type), not project files or source code. Responses appear in a review-only text area. Q does not execute generated code or modify scenes automatically. The user must review and apply suggestions.

Without an API key, the assistant remains inactive and all other Q tools work. Providers must expose the OpenAI-compatible \`/chat/completions\` API.

## Limits
- This addon does not replace the engine's scene tree, inspector, asset browser, animation timeline or 3D gizmos.
- It does not provide a complete custom mobile editor UI; the Godot editor remains the underlying editor.
- The Android preview shell is a separate prototype, not the integrated editor.
- Physical-device layout, network permissions, provider compatibility and performance require device testing.

## Enable
Open \`examples/mobile_shell_prototype\` in Godot 4.8. The addon is enabled in the prototype project. Open a scene and use the Q Workspace dock.
