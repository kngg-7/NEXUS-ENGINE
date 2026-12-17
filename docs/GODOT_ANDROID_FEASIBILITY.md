# Godot Android Feasibility Audit

**Audit date:** 2026-12-17  
**Status:** Initial documentation audit complete; source-build validation still required.  
**Candidate upstream:** Godot 4.8 stable. This is a candidate baseline, not yet a pinned dependency.

## Executive decision

Proceed with Godot as the engine foundation for the NEXUS prototype. Do not ship the stock Android editor as the NEXUS product and do not begin invasive engine-core changes yet.

Build a thin NEXUS Android editor shell and prove the critical workflow first: create/open a project, edit a small scene with touch, import a GLB, save, run on-device, and export a test Android build. Keep upstream engine changes isolated until a concrete blocker proves a core modification is necessary.

## Evidence from official Godot sources

- Godot provides an Android editor capable of creating, developing, and exporting 2D and 3D projects.
- The official Android editor documentation still describes the editor as early access / experimental.
- The official documentation lists important limitations: no C#/Mono support, no external script editor support, poor Forward+ performance on Android, and a UX that is not optimized for phone form factors.
- The official Android download page recommends a hardware keyboard and mouse because touch adaptation is incomplete.
- Godot is MIT-licensed. Redistribution of modified versions is allowed, provided the required copyright and license notices are preserved. Third-party components have separate notices and license obligations.

Official references:
- https://docs.godotengine.org/en/stable/tutorials/editor/using_the_android_editor.html
- https://godotengine.org/download/android/
- https://godotengine.org/license/
- https://docs.godotengine.org/en/stable/about/complying_with_licenses.html
- https://github.com/godotengine/godot-builds/releases

## Candidate version

Godot 4.8 stable is the current stable candidate identified during this audit. Before pinning it, the engineering baseline must record:
- Exact upstream tag and commit SHA.
- Source archive checksum.
- Android build host OS and exact toolchain versions.
- Enabled/disabled modules and renderer configuration.
- License and third-party notice snapshot.

Do not use a moving branch such as `master` as the production base.

## Product implications

### Must be NEXUS-owned work

1. Phone-first navigation, responsive portrait/landscape layouts, and large touch targets.
2. Touch-first viewport gestures and contextual scene/object tools.
3. Simplified inspector, asset browser, scene tree, and timeline workflows.
4. Arabic RTL layout and localization.
5. A guided project creation flow and beginner-friendly error messages.
6. Device capability detection and quality presets.

### Must be tested before promising

1. Whether the Android editor shell can reliably create, open, save, and run projects on target devices.
2. Android export/signing workflow and whether it can run fully on-device or requires a desktop/build service.
3. Memory, thermal behavior, import times, and viewport frame times on low-, mid-, and high-tier devices.
4. GLB materials, textures, skeletons, and animations across representative Blender exports.
5. Project portability between Android, Windows, and Linux.

### Explicit constraints

- Do not promise every game will run on every phone.
- Do not force Vulkan-only rendering; validate a compatibility path and select renderers based on device capabilities.
- Do not require Blender on Android; use GLB/glTF as the interchange format and automate Blender on desktop/build machines.
- AI authoring remains optional and editor-side. Exported games must not include AI runtime dependencies unless the game creator explicitly adds them.
- Do not bundle assets or dependencies without recording their licenses and attribution requirements.

## Proof-of-concept acceptance checklist

The first working prototype is accepted only when all of these pass on a real Android device:

- [ ] NEXUS app launches and shows a project browser.
- [ ] Create a blank 3D project.
- [ ] Open and save the project after force-closing and relaunching the app.
- [ ] Import a known-good GLB sample and preserve its textures/materials.
- [ ] Select, move, rotate, and scale an object using touch.
- [ ] Orbit, pan, and zoom the 3D viewport using touch.
- [ ] Run the sample project on the same device.
- [ ] Export or package a test Android build through a documented supported path.
- [ ] Capture memory, load-time, frame-time, and thermal observations.
- [ ] Repeat the workflow in portrait and landscape where applicable.

## Next engineering step

Create a reproducible build environment and build the unmodified Godot 4.8 Android editor from source. Record the exact commit, toolchain, build commands, output size, and failures. Only after that baseline succeeds should NEXUS fork-specific code begin.
