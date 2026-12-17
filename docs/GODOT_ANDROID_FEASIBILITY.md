# Godot Android Feasibility Audit

**Audit date:** 2026-12-17  
**Candidate upstream:** Godot 4.8-stable  
**Release commit shown by upstream GitHub release:** `6b1d9928daae3867beddb1110a99468b4b09cf34` (verified full 40-character SHA).  
**Status:** Documentation audit complete. A reproducible source build has NOT yet been performed.

## Executive decision

Proceed with Godot 4.8-stable as the engine foundation for the NEXUS prototype. Do not ship the stock Android editor as the NEXUS product and do not begin invasive engine-core changes yet.

Godot 4.8 improves the Android development experience materially, but the official Android editor documentation still describes it as early access and lists important limitations. NEXUS should build its own mobile-first workflow and reuse the upstream editor/runtime capabilities where appropriate.

## Verified upstream facts

- Godot 4.8-stable was released on 10 December 2026.
- Godot provides an Android editor capable of creating, developing, and exporting 2D and 3D projects.
- The 4.8 release adds an Android SDK Manager, automatic Gradle build-folder management, Android AAR export, improved touch support in several editor controls, and better portrait/screen-size behavior in parts of the editor.
- The official Android editor documentation still lists no C#/Mono support, no external script editor support, poor Forward+ performance on Android, and remaining phone UX limitations.
- Godot's Android Build Environment (GABE) was announced stable in June 2026 to provide full Gradle support alongside the Android editor. Its availability and integration must be checked in the target build workflow rather than assumed.
- Godot is MIT-licensed. Modified redistribution requires preserving the required copyright and license notices. Third-party components have separate obligations.

Official references:
- https://godotengine.org/download/archive/ (4.8-stable release date)
- https://github.com/godotengine/godot/releases/tag/4.8-stable (release commit and source archive)
- https://godotengine.org/releases/4.8/ (4.8 feature details)
- https://docs.godotengine.org/en/4.8/tutorials/editor/using_the_android_editor.html
- https://godotengine.org/download/android/
- https://godotengine.org/article/gabe-stable-release/
- https://godotengine.org/license/
- https://docs.godotengine.org/en/stable/about/complying_with_licenses.html

## Candidate version and pinning policy

Use the immutable upstream tag `4.8-stable` as the prototype target. The release page displays short commit `6b1d992`; resolve and record its full 40-character SHA and source archive checksum before vendoring or modifying source.

Never build production artifacts from a moving branch such as `master`.

## Product implications

### NEXUS-owned work

1. Phone-first navigation, responsive portrait/landscape layouts, and large touch targets.
2. Touch-first viewport gestures and contextual scene/object tools.
3. Simplified inspector, asset browser, scene tree, and timeline workflows.
4. Arabic RTL layout and localization.
5. Guided project creation and beginner-friendly errors.
6. Device capability detection and quality presets.

### Reuse before rewriting

- Godot's scene system, rendering, physics, audio, input, scripting, import pipeline, and platform exporters.
- Existing Android editor/build support where it meets NEXUS acceptance criteria.
- GABE for Gradle-based Android export workflows if its device and integration requirements fit the prototype.
- glTF 2.0 / GLB for Blender interchange.

### Must be tested before promising

1. Whether the editor can reliably create, open, save, and run projects on target devices.
2. Whether the NEXUS UI can embed or coordinate with the Godot editor/runtime without fragile core patches.
3. Android export/signing on-device, including GABE/Gradle requirements.
4. Memory, thermal behavior, import times, and viewport frame times on low-, mid-, and high-tier devices.
5. GLB materials, textures, skeletons, and animations across representative Blender exports.
6. Project portability between Android, Windows, and Linux.

### Explicit constraints

- Do not promise every game will run on every phone.
- Do not force Vulkan-only rendering; validate a compatibility path and select renderers based on device capabilities.
- Do not require Blender on Android; use GLB/glTF as interchange and automate Blender on desktop/build machines.
- AI authoring remains optional and editor-side. Exported games must not include AI runtime dependencies unless the creator explicitly adds them.
- Do not bundle assets or dependencies without recording their licenses and attribution requirements.

## Proof-of-concept acceptance checklist

The first working prototype is accepted only when all of these pass on a real Android device:

- [ ] NEXUS app launches and shows a project browser.
- [ ] Create a blank 3D project.
- [ ] Open and save the project after force-closing and relaunching.
- [ ] Import a known-good GLB sample and preserve its textures/materials.
- [ ] Select, move, rotate, and scale an object using touch.
- [ ] Orbit, pan, and zoom the 3D viewport using touch.
- [ ] Run the sample project on the same device.
- [ ] Export/package a test Android build through a documented supported path.
- [ ] Capture memory, load-time, frame-time, and thermal observations.
- [ ] Repeat the workflow in portrait and landscape where applicable.

## Next engineering step

Build the unmodified Godot 4.8-stable Android editor from source in a reproducible environment. Record the full commit SHA, source checksum, host OS, JDK, Android SDK/NDK, SCons/Python versions, build commands, output size, and failures. In parallel, validate the stock Android editor plus GABE workflow on a real device. Only then decide whether NEXUS needs a native Kotlin shell, a Godot editor fork, or a hybrid.
