#!/usr/bin/env python3
"""Apply minimal NEXUS branding to a checked-out Godot Android editor source tree."""

from pathlib import Path
import sys

def main() -> int:
    if len(sys.argv) != 2:
        print("Usage: brand_godot_android_editor.py <godot-source-root>")
        return 2

    root = Path(sys.argv[1]).resolve()
    gradle_file = root / "platform/android/java/editor/build.gradle"
    if not gradle_file.is_file():
        print(f"ERROR: Android editor Gradle file not found: {gradle_file}")
        return 1

    content = gradle_file.read_text(encoding="utf-8")
    replacements = {
        'applicationId "org.godotengine.editor.v4"': 'applicationId "com.nexus.engine.editor"',
        'editorAppName: "Godot Engine 4"': 'editorAppName: "NEXUS ENGINE"',
    }

    for old, new in replacements.items():
        count = content.count(old)
        if count != 1:
            print(f"ERROR: Expected exactly one occurrence of {old!r}, found {count}.")
            return 1
        content = content.replace(old, new, 1)

    gradle_file.write_text(content, encoding="utf-8")
    editor_res = root / "platform/android/java/editor/src/main/res"
    (editor_res / "drawable").mkdir(parents=True, exist_ok=True)
    (editor_res / "mipmap-anydpi-v26").mkdir(parents=True, exist_ok=True)

    vector_foreground = """<?xml version="1.0" encoding="utf-8"?>
<vector xmlns:android="http://schemas.android.com/apk/res/android"
    android:width="108dp" android:height="108dp"
    android:viewportWidth="108" android:viewportHeight="108">
    <path android:fillColor="#00000000" android:strokeColor="#72E0B2"
        android:strokeWidth="5" android:strokeLineCap="round" android:strokeLineJoin="round"
        android:pathData="M54,14 L88,34 L88,74 L54,94 L20,74 L20,34 Z" />
    <path android:fillColor="#00000000" android:strokeColor="#F4F7FB"
        android:strokeWidth="8" android:strokeLineCap="round"
        android:pathData="M38,37 L70,71 M70,37 L38,71" />
</vector>
"""
    vector_monochrome = """<?xml version="1.0" encoding="utf-8"?>
<vector xmlns:android="http://schemas.android.com/apk/res/android"
    android:width="108dp" android:height="108dp"
    android:viewportWidth="108" android:viewportHeight="108">
    <path android:fillColor="#FFFFFFFF" android:pathData="M54,14 L88,34 L88,74 L54,94 L20,74 L20,34 Z" />
    <path android:fillColor="#00000000" android:strokeColor="#000000"
        android:strokeWidth="8" android:strokeLineCap="round"
        android:pathData="M38,37 L70,71 M70,37 L38,71" />
</vector>
"""
    adaptive_icon = """<?xml version="1.0" encoding="utf-8"?>
<adaptive-icon xmlns:android="http://schemas.android.com/apk/res/android">
    <background android:drawable="@color/nexus_icon_background" />
    <foreground android:drawable="@drawable/nexus_icon_foreground" />
</adaptive-icon>
"""
    themed_icon = """<?xml version="1.0" encoding="utf-8"?>
<adaptive-icon xmlns:android="http://schemas.android.com/apk/res/android">
    <background android:drawable="@color/nexus_icon_background" />
    <foreground android:drawable="@drawable/nexus_icon_foreground" />
    <monochrome android:drawable="@drawable/nexus_icon_monochrome" />
</adaptive-icon>
"""
    (editor_res / "drawable/nexus_icon_foreground.xml").write_text(vector_foreground, encoding="utf-8")
    (editor_res / "drawable/nexus_icon_monochrome.xml").write_text(vector_monochrome, encoding="utf-8")
    (editor_res / "mipmap-anydpi-v26/icon.xml").write_text(adaptive_icon, encoding="utf-8")
    (editor_res / "mipmap-anydpi-v26/themed_icon.xml").write_text(themed_icon, encoding="utf-8")

    colors_file = editor_res / "values/colors.xml"
    colors = colors_file.read_text(encoding="utf-8")
    if 'name="nexus_icon_background"' not in colors:
        colors = colors.replace("</resources>", '    <color name="nexus_icon_background">#0B1220</color>\\n</resources>')
        colors_file.write_text(colors, encoding="utf-8")

    print("Applied NEXUS Android editor package name, app label, and adaptive icon.")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
