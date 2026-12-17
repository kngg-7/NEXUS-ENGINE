# Installing the NEXUS Android Preview

## Download

Open the latest successful **Build NEXUS Android preview** run in the repository's Actions tab. Download the `NEXUS-Mobile-Shell-debug` artifact and extract the APK.

## Install

1. Copy `NEXUS-Mobile-Shell-debug.apk` to the Android phone.
2. Open the APK using the file manager.
3. If Android asks, allow installation from that file manager.
4. Install and launch **NEXUS ENGINE Preview**.

The application ID is `com.nexus.engine.preview`.

## Important preview limitations

- This is a debug build, not a Play Store release.
- CI generates a temporary debug signing key for each build. To install a newer preview over an older one, uninstall the old preview first; otherwise Android may reject the update because the signing keys differ.
- The project browser and project creation currently operate inside the app's private storage.
- The 3D sandbox is an in-memory interaction demo. It does not yet save the edited sandbox scene into a project.
- The app does not yet embed the Godot editor. The separate NEXUS editor plugin works when the prototype project is opened in Godot 4.8.
- No release keystore, AAB, cloud sync, or production store listing is included.

## What to test on a real phone

- Launch, rotate the device, and navigate between Home, Editor, Projects, Assets, and Settings.
- Switch the interface between Arabic RTL and English.
- Create one 2D project and one 3D project.
- Open the Editor sandbox, add multiple cubes, tap to select, one-finger drag to orbit, two-finger drag to pan, pinch to zoom, and test Move/Rotate/Scale on X/Y/Z.
- Check memory use, responsiveness, crashes, and thermal behavior after several minutes.

Record the exact device model and Android version, and report any crash or control that does not respond.
