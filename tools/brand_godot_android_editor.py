#!/usr/bin/env python3
"""Apply NEXUS Android package, editor UI, logo, and splash branding to Godot source."""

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


def nexus_logo_svg(width: int = 100, height: int = 24) -> str:
    return f'''<svg xmlns="http://www.w3.org/2000/svg" width="{width}" height="{height}" viewBox="0 0 100 24">
  <g fill="none" stroke="#72E0B2" stroke-width="1.8" stroke-linejoin="round">
    <path d="M12 2.5 21 7.7v8.6L12 21.5 3 16.3V7.7Z"/>
    <path d="m3.5 7.9 8.5 5 8.5-5M12 13v8"/>
    <path d="m7.2 5 9.6 5.6"/>
  </g>
  <path fill="#EAF2F7" d="M29 6h2.8l7.1 9.3V6h2.7v13h-2.7l-7.2-9.3V19H29Zm15.4 0h10v2.4h-7.2v2.9h6.7v2.4h-6.7v2.9h7.3V19H44.4Zm12.2 0h3.2l3.2 4.7L66.2 6h3.1l-4.7 6.4 4.9 6.6h-3.3l-3.2-4.8-3.3 4.8h-3.2l4.9-6.6Zm14.4 0h10v2.4h-7.2v2.9h6.7v2.4h-6.7v2.9h7.3V19H71Zm12.1 9.1h2.8c.1 1.2 1 1.9 2.7 1.9 1.5 0 2.3-.5 2.3-1.4 0-.8-.6-1.1-2.8-1.6-3.2-.7-4.6-1.8-4.6-4 0-2.6 2-4.2 5.1-4.2 3.2 0 5.1 1.7 5.2 4.3H91c-.1-1.2-.9-1.9-2.4-1.9-1.4 0-2.2.5-2.2 1.4 0 .8.6 1.1 2.8 1.6 3.3.7 4.6 1.8 4.6 4 0 2.7-2 4.2-5.3 4.2-3.4 0-5.3-1.6-5.4-4.3Z"/>
</svg>
'''


FONT = {
    "N": ("10001", "11001", "10101", "10101", "10011", "10011", "10001"),
    "E": ("11111", "10000", "10000", "11110", "10000", "10000", "11111"),
    "X": ("10001", "10001", "01010", "00100", "01010", "10001", "10001"),
    "U": ("10001", "10001", "10001", "10001", "10001", "10001", "01110"),
    "S": ("01111", "10000", "10000", "01110", "00001", "00001", "11110"),
    "G": ("01110", "10001", "10000", "10111", "10001", "10001", "01110"),
    "I": ("11111", "00100", "00100", "00100", "00100", "00100", "11111"),
    "N": ("10001", "11001", "10101", "10101", "10011", "10011", "10001"),
}


def make_splash(path: Path) -> None:
    width, height = 960, 540
    pixels = bytearray(width * height * 3)
    for y in range(height):
        for x in range(width):
            i = (y * width + x) * 3
            pixels[i:i + 3] = bytes((13, 20, 34))

    def rect(x0: int, y0: int, w: int, h: int, color: tuple[int, int, int]) -> None:
        for y in range(max(0, y0), min(height, y0 + h)):
            for x in range(max(0, x0), min(width, x0 + w)):
                i = (y * width + x) * 3
                pixels[i:i + 3] = bytes(color)

    def line(x0: int, y0: int, x1: int, y1: int, color: tuple[int, int, int], thickness: int = 5) -> None:
        steps = max(abs(x1 - x0), abs(y1 - y0), 1)
        for step in range(steps + 1):
            x = round(x0 + (x1 - x0) * step / steps)
            y = round(y0 + (y1 - y0) * step / steps)
            rect(x - thickness // 2, y - thickness // 2, thickness, thickness, color)

    mint = (114, 224, 178)
    white = (239, 245, 250)
    # Original NEXUS connected-cube mark.
    points = [(480, 76), (552, 117), (552, 199), (480, 240), (408, 199), (408, 117)]
    for a, b in zip(points, points[1:] + points[:1]):
        line(a[0], a[1], b[0], b[1], mint, 8)
    line(408, 117, 480, 158, mint, 7)
    line(552, 117, 480, 158, mint, 7)
    line(480, 158, 480, 240, mint, 7)
    line(444, 96, 516, 138, mint, 5)

    def word(text: str, y: int, scale: int, color: tuple[int, int, int], spacing: int = 3) -> None:
        glyphs = [FONT[c] for c in text if c in FONT]
        total = len(glyphs) * 5 * scale + max(0, len(glyphs) - 1) * spacing * scale
        x0 = (width - total) // 2
        for glyph in glyphs:
            for gy, row in enumerate(glyph):
                for gx, bit in enumerate(row):
                    if bit == "1":
                        rect(x0 + gx * scale, y + gy * scale, scale, scale, color)
            x0 += (5 + spacing) * scale

    word("NEXUS", 302, 12, white, 2)
    word("ENGINE", 414, 5, mint, 3)

    raw = b"".join(b"\x00" + bytes(pixels[y * width * 3:(y + 1) * width * 3]) for y in range(height))

    def chunk(kind: bytes, data: bytes) -> bytes:
        body = kind + data
        return struct.pack(">I", len(data)) + body + struct.pack(">I", zlib.crc32(body) & 0xffffffff)

    png = (b"\x89PNG\r\n\x1a\n"
           + chunk(b"IHDR", struct.pack(">IIBBBBB", width, height, 8, 2, 0, 0, 0))
           + chunk(b"IDAT", zlib.compress(raw, 9))
           + chunk(b"IEND", b""))
    path.write_bytes(png)


def main() -> int:
    if len(sys.argv) != 2:
        print("Usage: brand_godot_android_editor.py <godot-source-root>")
        return 2

    root = Path(sys.argv[1]).resolve()
    try:
        gradle_file = root / "platform/android/java/editor/build.gradle"
        replace_once(gradle_file, 'applicationId "org.godotengine.editor.v4"', 'applicationId "com.nexus.engine.editor"')
        replace_once(gradle_file, 'editorAppName: "Godot Engine 4"', 'editorAppName: "NEXUS ENGINE"')

        # Remove Godot identity from the visible Project Manager and editor window titles.
        replace_once(root / "editor/project_manager/project_manager.cpp",
                     'GODOT_VERSION_NAME + String(" - ") + TTR("Project Manager", "Application")',
                     'String("NEXUS ENGINE - ") + TTR("Project Manager", "Application")')
        replace_once(root / "editor/project_manager/project_manager.cpp",
                     'TTR("About Godot")', 'TTR("About NEXUS ENGINE")')
        replace_once(root / "editor/editor_node.cpp",
                     'title + String(" - ") + GODOT_VERSION_NAME',
                     'title + String(" - NEXUS ENGINE")')

        icons = root / "editor/icons"
        brand_svg = nexus_logo_svg()
        (icons / "TitleBarLogo.svg").write_text(brand_svg, encoding="utf-8")
        (icons / "Logo.svg").write_text(brand_svg, encoding="utf-8")
        (icons / "Godot.svg").write_text(
            '<svg xmlns="http://www.w3.org/2000/svg" width="16" height="16" viewBox="0 0 24 24">'
            '<path fill="#72E0B2" d="M12 1 22 7v10l-10 6L2 17V7Zm0 3.1L5 8.2v7.6l7 4.1 7-4.1V8.2Z"/>'
            '<path fill="#EAF2F7" d="m7 9 5 3 5-3v2.5l-5 3-5-3Z"/></svg>',
            encoding="utf-8",
        )

        # The editor boot splash is compiled into the native editor binary by SCons.
        make_splash(root / "main/splash.png")
        make_splash(root / "main/splash_editor.png")

        # Ensure the editor's source-generated branding targets remain present.
        required = [
            root / "editor/icons/TitleBarLogo.svg",
            root / "editor/icons/Logo.svg",
            root / "editor/icons/Godot.svg",
            root / "main/splash.png",
            root / "main/splash_editor.png",
        ]
        if not all(p.is_file() and p.stat().st_size > 100 for p in required):
            raise RuntimeError("One or more NEXUS branding assets were not generated correctly.")
    except Exception as exc:
        print(f"ERROR: NEXUS branding failed: {exc}")
        return 1

    print("Applied NEXUS package, app label, Project Manager/editor titles, logos, and editor boot splash.")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
