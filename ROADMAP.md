# NEXUS ENGINE Roadmap

This roadmap is staged to reduce risk. A milestone is complete only when its acceptance checks pass on real target devices.

## Phase 0 — Foundation and feasibility (current)

- [x] Create the project repository.
- [x] Record product requirements and non-goals.
- [x] Audit Godot 4.8 Android editor capabilities and license obligations (see `docs/GODOT_ANDROID_FEASIBILITY.md`).
- [x] Pin Godot 4.8-stable prototype baseline to `6b1d9928daae3867beddb1110a99468b4b09cf34`.
- [x] Build the pinned Godot 4.8 Android editor source and package a verified debug APK in GitHub Actions (run #50038106100).
- [ ] Validate the NEXUS-branded Android editor and stock export workflow on a real device.
- [ ] Record the reproducible toolchain and license/dependency inventory.
- [x] Establish CI checks for Python syntax, validator unit tests, Godot imports, runtime smoke tests, generated 2D/3D project validation, and editor-plugin smoke tests.
- [ ] Establish reproducible Godot source-build instructions and CI checks.
- [ ] Define a small Android device test matrix.

**Exit criteria:** a reproducible upstream baseline build and a documented fork strategy.

## Phase 1 — Android editor proof of concept

- [x] Create an initial mobile navigation shell prototype.
- [x] Generate local 2D and 3D starter projects with versioned NEXUS metadata; validate both generated projects with Godot in CI.
- [x] Define and validate the versioned NEXUS project metadata format.
- [x] Add a 3D sandbox viewport with object creation, selection, orbit, two-finger pan, pinch zoom, and axis-based transforms.
- [x] Add Arabic/English shell localization with RTL layout and locale-aware editor addon labels.
- [x] Add a Godot editor plugin with 2D/3D scene creation, 2D shapes, 3D objects/lights/cameras, inspect, save, run, and undo/redo actions.
- [x] Add a NEXUS 3D starter template with the addon enabled and validate import/run in CI.
- [x] Package the starter template and addon as separate downloadable workflow artifacts.
- [x] Build and upload a signed debug APK for the standalone shell prototype through GitHub Actions.
- [x] Build and upload the NEXUS-branded Godot Android Editor APK from pinned source (debug artifact; physical-device validation pending).
- [ ] Install the APK and validate the shell on a physical Android phone.
- [x] Integrate the NEXUS Mobile Workspace addon into the 3D starter project template.
- [ ] Test the addon inside the branded Android editor on a physical device.
- [ ] Verify project open/save, GLB import, run, and export on a physical Android phone.

- [ ] Launch a NEXUS project browser on Android.
- [ ] Open and save a small 3D sample project.
- [ ] Touch navigation: orbit, pan, zoom, select, transform.
- [ ] Responsive portrait and landscape layouts.
- [ ] Import a GLB asset and preserve its metadata.
- [ ] Run a minimal project on-device.

**Exit criteria:** create/open/edit/save/run a small project on a real Android phone without a desktop.

## Phase 2 — Mobile-first editor experience

- [ ] Scene tree, inspector, asset browser, and compact bottom navigation.
- [ ] Contextual tools and configurable workspaces.
- [ ] Undo/redo and recoverable autosave.
- [ ] Keyboard, mouse, stylus, and touch support.
- [ ] Accessibility, localization, and Arabic right-to-left layout testing.

## Phase 3 — Asset and Blender pipeline

- [x] Define asset provenance and redistribution policy.
- [x] Add manifest validator for HTTPS source/license links, attribution, redistribution permission, SHA-256, safe paths, and GLB headers.
- [ ] GLB/glTF import and export validation.
- [x] Author a Blender background GLB export helper that writes provenance and SHA-256 metadata (syntax checked; real Blender execution still pending).
- [ ] Validate GLB export in a real Blender installation.
- [ ] Texture/material conversion and compression presets.
- [ ] Skeleton and animation import validation.
- [ ] Asset provenance and license metadata.
- [ ] Clear errors for unsupported or oversized assets.

## Phase 4 — AI-assisted authoring (optional, not required for the core editor)

- [ ] Prompt-to-project specification.
- [ ] Convert specification into a reviewable task plan.
- [ ] AI actions use validated editor APIs; never arbitrary destructive edits by default.
- [ ] Preview changes, approve, undo, and restore checkpoints.
- [ ] AI-assisted scene layout and script drafting.
- [ ] Automated error explanation and suggested fixes.
- [ ] Local and hosted model adapters; no mandatory paid provider.

**Exit criteria:** AI can make a small, reversible, testable change to a sample project without corrupting it.

## Phase 5 — Performance and device compatibility

- [x] Add a repeatable 3D benchmark harness that records FPS, frame-time percentiles, memory, and render counters (real-device measurements pending).
- [ ] Profile CPU, GPU, memory, storage, and thermal behavior on physical devices.
- [ ] Scalable renderer and quality presets.
- [ ] Texture/audio import budgets.
- [ ] LOD, occlusion, instancing, and resource streaming guidance/tools.
- [ ] Low-memory recovery and crash diagnostics.
- [ ] Test on low-, mid-, and high-tier Android devices.

## Phase 6 — Build, export, and desktop companion

- [x] Android debug export-template and standalone shell APK build pipeline.
- [ ] NEXUS-branded Android editor source build and packaging.
- [ ] Production release signing and AAB pipeline.
- [ ] Windows and Linux companion workflow.
- [ ] Project format compatibility and migration checks.
- [ ] Optional sync with conflict detection; local projects remain usable offline.

## Phase 7 — Beta readiness

- [ ] Security and dependency audit.
- [ ] License notices and third-party attribution.
- [ ] Performance regression suite.
- [ ] Sample projects and documentation.
- [ ] Backup, recovery, and upgrade tests.

## Non-goals for the first prototype

- Reimplementing a complete rendering engine from scratch.
- Running large AI models continuously inside shipped games.
- Promising that every 3D game will run smoothly on every phone.
- One-prompt generation of a finished, production-ready game without iteration.
- Bundling proprietary tools or assets without redistribution rights.
