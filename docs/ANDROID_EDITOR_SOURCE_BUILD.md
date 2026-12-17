# Building the NEXUS Android Editor from Godot source

The shell APK is only a UI prototype. The real mobile editor direction is a branded Godot Android Editor build, because that app already owns project management, filesystem access, scene editing, import, and export workflows.

## Pinned source

- Godot 4.8-stable
- Commit: `6b1d9928daae3867beddb1110a99468b4b09cf34`
- License: MIT, with upstream and third-party notices preserved.

## Workflow

Run **Build NEXUS Android Editor from Godot source** from GitHub Actions.

The workflow:
1. Checks out the pinned Godot source and recursive submodules.
2. Installs JDK 17, Android SDK 36, NDK 29.0.14206865, CMake, Python, and SCons.
3. Changes the Android editor application ID to `com.nexus.engine.editor`, app label to `NEXUS ENGINE`, and adaptive launcher icon.
4. Installs the required Swappy frame-pacing dependency and optional AccessKit/Perfetto dependencies.
5. Builds the ARM64 Android editor native binaries with SCons.
6. Packages the Android editor using Godot's Gradle task.
7. Verifies the resulting APK package ID and signature.
8. Uploads a debug APK artifact.

## Scope and limitations

- This is a branded Godot Android editor build, not a new engine written from scratch.
- The NEXUS mobile workspace addon remains a project plugin and is not yet injected into every new project automatically.
- The first source build uses ARM64 only; support for ARM32/x86 can be added after the initial build is proven.
- It remains a debug build. Production signing, Play Store compliance, and device validation are separate gates.
- The upstream editor still has documented phone UX limitations. The NEXUS plugin and later editor UI changes must address them incrementally.
