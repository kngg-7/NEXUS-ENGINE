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
    print("Applied NEXUS Android editor package name and app label.")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
