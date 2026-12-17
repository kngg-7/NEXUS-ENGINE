import subprocess
import sys
import tempfile
import unittest
import xml.etree.ElementTree as ET
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
SCRIPT = ROOT / "tools" / "brand_godot_android_editor.py"


class GodotAndroidBrandingTests(unittest.TestCase):
    def test_branding_patch_updates_package_label_and_adaptive_icons(self):
        with tempfile.TemporaryDirectory() as temp:
            source = Path(temp)
            gradle = source / "platform/android/java/editor/build.gradle"
            colors = source / "platform/android/java/editor/src/main/res/values/colors.xml"
            gradle.parent.mkdir(parents=True)
            colors.parent.mkdir(parents=True)
            gradle.write_text(
                'applicationId "org.godotengine.editor.v4"\n'
                'editorAppName: "Godot Engine 4"\n',
                encoding="utf-8",
            )
            colors.write_text("<resources>\n</resources>\n", encoding="utf-8")

            result = subprocess.run(
                [sys.executable, str(SCRIPT), str(source)],
                check=False,
                capture_output=True,
                text=True,
            )
            self.assertEqual(result.returncode, 0, result.stdout + result.stderr)

            updated_gradle = gradle.read_text(encoding="utf-8")
            self.assertIn('applicationId "com.nexus.engine.editor"', updated_gradle)
            self.assertIn('editorAppName: "NEXUS ENGINE"', updated_gradle)

            res = source / "platform/android/java/editor/src/main/res"
            expected = [
                res / "drawable/nexus_icon_foreground.xml",
                res / "drawable/nexus_icon_monochrome.xml",
                res / "mipmap-anydpi-v26/icon.xml",
                res / "mipmap-anydpi-v26/themed_icon.xml",
                colors,
            ]
            for path in expected:
                self.assertTrue(path.is_file(), str(path))
                ET.parse(path)

            self.assertIn('name="nexus_icon_background"', colors.read_text(encoding="utf-8"))


if __name__ == "__main__":
    unittest.main()
