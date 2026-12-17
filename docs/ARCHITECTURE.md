# NEXUS ENGINE — Initial Architecture

**Status:** initial architecture baseline. Godot 4.8-stable is pinned and a NEXUS-branded Android Editor debug APK has built successfully; physical-device validation remains pending.

## 1. High-level structure

NEXUS is planned as a set of layers around a proven engine core:

1. **Engine core** — scene graph, rendering, physics, audio, input, resources, scripting, platform export.
2. **Mobile editor shell** — Android-first navigation, touch interaction, contextual panels, project browser, and editor workspace.
3. **Asset pipeline** — GLB/glTF import, texture/audio processing, Blender automation, asset metadata.
4. **Authoring services** — templates, project planning, visual workflows, and optional AI adapters.
5. **Build and validation** — project checks, device profiling, export, signing, and regression tests.
6. **Desktop companion** — larger-screen editing, shared project format, and optional synchronization.

## 2. Engine strategy

Use Godot 4.8-stable as the prototype candidate rather than writing a renderer, physics engine, scene system, and scripting runtime from zero. Resolve its full commit SHA before vendoring source. Evaluate the stock Android editor and the stable Godot Android Build Environment (GABE) before deciding how much custom Android integration is needed. Pin and record the exact upstream commit only after checking:

- Android editor support and limitations, including 4.8 touch/orientation improvements.
- Android export and template build requirements, including GABE/Gradle workflows.
- Build toolchain and supported host operating systems.
- Third-party dependency licenses.
- What can be reused unchanged and what needs a separate mobile UI layer.

Keep upstream changes isolated and documented. Prefer plugins, modules, and thin integration layers over invasive core modifications. Maintain a clear upstream merge strategy.

## 3. Mobile-first interaction

The NEXUS Android experience must be designed around touch. Godot 4.8 improves touch handling and portrait support, but the upstream Android editor still has documented limitations; NEXUS must validate the actual workflow rather than assume those improvements are sufficient:

- Bottom-level navigation for primary workspaces.
- A central viewport with touch orbit, pan, zoom, selection, and transform gestures.
- Collapsible scene hierarchy and inspector.
- Context-sensitive actions rather than permanent dense toolbars.
- Portrait mode for project management and AI planning.
- Landscape mode for scene editing and timelines.
- External keyboard/mouse support without requiring them.
- Right-to-left layout support for Arabic.

The desktop companion may expose denser panels, but must use the same project data and action model.

### Android editor host strategy

The standalone shell APK is a UX experiment, not the final editor host. The first real NEXUS Android editor will be built from the pinned Godot Android Editor source. This reuses upstream project management, Android filesystem access, scene editing, import, and export instead of reimplementing them in a runtime app.

NEXUS-specific behavior will initially be delivered through project templates and an editor addon. Keep Android app branding changes isolated to the Gradle editor module. Avoid invasive engine-core patches until a measured requirement cannot be met through editor APIs or plugins.

## 4. AI authoring architecture

AI is an optional authoring client, not part of the game's runtime.

Proposed flow:

1. User describes a goal.
2. Planner produces a structured project change proposal.
3. Validator checks paths, node types, resource references, and allowed operations.
4. Editor previews the changes.
5. User approves or rejects.
6. Changes are applied through documented editor APIs and recorded in undo/version history.
7. Project validation and relevant tests run.

Never give a model unrestricted access to execute arbitrary shell commands or overwrite project files silently. Require confirmation for destructive operations. Store provider credentials securely and never commit them.

AI adapters should be replaceable. The editor must remain functional with all AI features disabled.

## 5. Blender and asset interchange

- Prefer glTF 2.0 / GLB for interchange.
- Blender automation may use Python scripts executed by Blender in a desktop or remote build environment.
- Android should be able to import/export supported assets without requiring Blender to be installed on the phone.
- Keep source files where available and retain import settings.
- Record asset origin, author, license, and attribution requirements.
- Do not assume an asset is free merely because it can be downloaded.

## 6. Performance policy

Separate editor overhead from exported-game runtime overhead.

- No AI service or model is required in an exported game unless the game developer explicitly adds one.
- Profile representative projects on real devices.
- Provide quality tiers and renderer capability checks.
- Use texture/audio compression appropriate to target hardware.
- Support LOD, instancing, occlusion, resource streaming, and baked lighting where appropriate.
- Track memory peaks, frame-time percentiles, thermal throttling, and load times.
- Do not claim broad device compatibility until tested.

## 7. Project portability and sync

- Use a versioned project format.
- Keep source assets and project configuration portable.
- Treat synchronization as optional.
- Detect concurrent edits and present conflicts; do not silently overwrite.
- Support local backup and restore independent of cloud services.

## 8. Quality gates

A feature is not complete until it has:
- Build or import validation.
- Unit/integration tests where applicable.
- A documented manual test on target Android hardware.
- Memory and performance measurements when relevant.
- Failure and recovery behavior.
- License and security review when dependencies or assets are added.
