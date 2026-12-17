#!/usr/bin/env python3
"""Apply Q branding to the Android Godot editor build while retaining required license notices."""
from pathlib import Path
import struct
import sys
import zlib


def replace_once(path: Path, old: str, new: str) -> None:
    if not path.is_file():
        raise RuntimeError(f"Required branding target is missing: {path}")
    content = path.read_text(encoding="utf-8")
    count = content.count(old)
    if count != 1:
        raise RuntimeError(f"Expected one occurrence of {old!r} in {path}, found {count}.")
    path.write_text(content.replace(old, new, 1), encoding="utf-8")


def q_logo_svg() -> str:
    return """<svg xmlns="http://www.w3.org/2000/svg" width="96" height="96" viewBox="0 0 96 96">
  <path d="M48 9a34 34 0 1 0 0 68 34 34 0 0 0 0-68Z" fill="none" stroke="#72E0B2" stroke-width="9"/>
  <path d="m61 61 22 22" fill="none" stroke="#72E0B2" stroke-width="10" stroke-linecap="round"/>
  <path d="M48 26a17 17 0 1 0 0 34 17 17 0 0 0 0-34Z" fill="none" stroke="#EAF2F7" stroke-width="5"/>
</svg>
"""


def make_splash(path: Path) -> None:
    width, height = 960, 540
    pixels = bytearray(width * height * 3)
    for y in range(height):
        for x in range(width):
            i = (y * width + x) * 3
            pixels[i:i + 3] = bytes((13, 20, 34))

    def put(x: int, y: int, color: tuple[int, int, int], thickness: int = 7) -> None:
        radius = thickness // 2
        for py in range(max(0, y-radius), min(height, y+radius+1)):
            for px in range(max(0, x-radius), min(width, x+radius+1)):
                i = (py * width + px) * 3
                pixels[i:i+3] = bytes(color)

    mint = (114, 224, 178)
    white = (239, 245, 250)
    # A clean Q glyph: outlined ring with a short diagonal tail.
    for angle in range(3600):
        import math
        a = angle * math.pi / 1800
        put(round(480 + 100 * math.cos(a)), round(225 + 100 * math.sin(a)), mint, 9)
    steps = 100
    for step in range(steps + 1):
        t = step / steps
        put(round(535 + 90*t), round(280 + 90*t), white, 10)
    raw = b"".join(b"\x00" + bytes(pixels[y * width * 3:(y + 1) * width * 3]) for y in range(height))

    def chunk(kind: bytes, data: bytes) -> bytes:
        body = kind + data
        return struct.pack(">I", len(data)) + body + struct.pack(">I", zlib.crc32(body) & 0xffffffff)

    png = (b"\x89PNG\r\n\x1a\n"
           + chunk(b"IHDR", struct.pack(">IIBBBBB", width, height, 8, 2, 0, 0, 0))
           + chunk(b"IDAT", zlib.compress(raw, 9))
           + chunk(b"IEND", b""))
    path.write_bytes(png)


def write_android_icons(root: Path) -> None:
    res = root / "platform/android/java/editor/src/main/res"
    drawable = res / "drawable"
    adaptive = res / "mipmap-anydpi-v26"
    values = res / "values"
    for directory in (drawable, adaptive, values):
        directory.mkdir(parents=True, exist_ok=True)

    # Foreground is vector-only with no painted backdrop: transparent outside the Q mark.
    foreground = """<vector xmlns:android="http://schemas.android.com/apk/res/android"
    android:width="108dp" android:height="108dp" android:viewportWidth="108" android:viewportHeight="108">
    <path android:fillColor="#00000000" android:pathData="M0,0h108v108h-108z"/>
    <path android:fillColor="#00000000" android:strokeColor="#72E0B2" android:strokeWidth="8"
        android:pathData="M54,14a32,32 0,1 0,0 64a32,32 0,0 0,0 -64"/>
    <path android:strokeColor="#72E0B2" android:strokeWidth="9" android:strokeLineCap="round"
        android:pathData="M66,66L91,91"/>
    </vector>
"""
    monochrome = """<vector xmlns:android="http://schemas.android.com/apk/res/android"
    android:width="108dp" android:height="108dp" android:viewportWidth="108" android:viewportHeight="108">
    <path android:fillColor="#00000000" android:strokeColor="#FFFFFFFF" android:strokeWidth="8"
        android:pathData="M54,14a32,32 0,1 0,0 64a32,32 0,0 0,0 -64"/>
    <path android:strokeColor="#FFFFFFFF" android:strokeWidth="9" android:strokeLineCap="round"
        android:pathData="M66,66L91,91"/>
    </vector>
"""
    adaptive_xml = """<adaptive-icon xmlns:android="http://schemas.android.com/apk/res/android">
    <background android:drawable="@color/q_icon_background"/>
    <foreground android:drawable="@drawable/q_icon_foreground"/>
    </adaptive-icon>
"""
    (drawable / "q_icon_foreground.xml").write_text(foreground, encoding="utf-8")
    (drawable / "q_icon_monochrome.xml").write_text(monochrome, encoding="utf-8")
    (adaptive / "themed_icon.xml").write_text(adaptive_xml, encoding="utf-8")
    (adaptive / "icon.xml").write_text(adaptive_xml, encoding="utf-8")
    colors = values / "colors.xml"
    if colors.exists():
        content = colors.read_text(encoding="utf-8")
        if 'name="q_icon_background"' in content:
            import re
            content = re.sub(r'<color name="q_icon_background">.*?</color>', '<color name="q_icon_background">#00000000</color>', content, flags=re.S)
        else:
            content = content.replace("</resources>", '    <color name="q_icon_background">#00000000</color>\n</resources>')
        colors.write_text(content, encoding="utf-8")
    else:
        colors.write_text('<resources>\n    <color name="q_icon_background">#00000000</color>\n</resources>\n', encoding="utf-8")


def main() -> int:
    if len(sys.argv) != 2:
        print("Usage: brand_godot_android_editor.py <godot-source-root>")
        return 2
    root = Path(sys.argv[1]).resolve()
    try:
        gradle = root / "platform/android/java/editor/build.gradle"
        replace_once(gradle, 'applicationId "org.godotengine.editor.v4"', 'applicationId "com.q.engine.editor"')
        replace_once(gradle, 'editorAppName: "Godot Engine 4"', 'editorAppName: "Q"')
        replace_once(root / "editor/project_manager/project_manager.cpp",
            'GODOT_VERSION_NAME + String(" - ") + TTR("Project Manager", "Application")',
            'String("Q - ") + TTR("Project Manager", "Application")')
        replace_once(root / "editor/project_manager/project_manager.cpp", 'TTR("About Godot")', 'TTR("About Q")')
        replace_once(root / "editor/editor_node.cpp", 'title + String(" - ") + GODOT_VERSION_NAME', 'title + String(" - Q")')

        icons = root / "editor/icons"
        logo = q_logo_svg()
        (icons / "TitleBarLogo.svg").write_text(logo, encoding="utf-8")
        (icons / "Logo.svg").write_text(logo, encoding="utf-8")
        (icons / "Godot.svg").write_text(logo, encoding="utf-8")
        make_splash(root / "main/splash.png")
        make_splash(root / "main/splash_editor.png")
        write_android_icons(root)

        required = [
            icons / "TitleBarLogo.svg", icons / "Logo.svg", icons / "Godot.svg",
            root / "main/splash.png", root / "main/splash_editor.png",
            root / "platform/android/java/editor/src/main/res/drawable/q_icon_foreground.xml",
            root / "platform/android/java/editor/src/main/res/drawable/q_icon_monochrome.xml",
            root / "platform/android/java/editor/src/main/res/mipmap-anydpi-v26/themed_icon.xml",
            root / "platform/android/java/editor/src/main/res/values/colors.xml",
        ]
        if not all(p.is_file() and p.stat().st_size > 50 for p in required):
            raise RuntimeError("One or more Q branding assets were not generated correctly.")
    except Exception as exc:
        print(f"ERROR: Q branding failed: {exc}")
        return 1
    print("Applied Q package, app label, editor titles, transparent Q icon assets, and splash.")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
