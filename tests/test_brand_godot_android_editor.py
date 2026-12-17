import subprocess
import sys
import tempfile
import unittest
import xml.etree.ElementTree as ET
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
SCRIPT = ROOT / "tools" / "brand_godot_android_editor.py"


class GodotAndroidBrandingTests(unittest.TestCase):
    def test_branding_patch_updates_package_label_and_transparent_adaptive_icons(self):
        with tempfile.TemporaryDirectory() as temp:
            source = Path(temp)
            gradle = source / "platform/android/java/editor/build.gradle"
            colors = source / "platform/android/java/editor/src/main/res/values/colors.xml"
            gradle.parent.mkdir(parents=True)
            colors.parent.mkdir(parents=True)
            gradle.write_text(
                'applicationId "org.godotengine.editor.v4"\n'
                'editorAppName: "Godot Engine 4"\n', encoding="utf-8")
            colors.write_text("<resources>\n</resources>\n", encoding="utf-8")
            (source / "editor/project_manager").mkdir(parents=True)
            (source / "editor").mkdir(exist_ok=True)
            (source / "editor/project_manager/project_manager.cpp").write_text(
                'GODOT_VERSION_NAME + String(" - ") + TTR("Project Manager", "Application")\n'
                'TTR("About Godot")\n', encoding="utf-8")
            (source / "editor/editor_node.cpp").write_text(
                'title + String(" - ") + GODOT_VERSION_NAME\n', encoding="utf-8")
            (source / "editor/icons").mkdir(parents=True)
            (source / "main").mkdir()
            result = subprocess.run([sys.executable, str(SCRIPT), str(source)],
                check=False, capture_output=True, text=True)
            self.assertEqual(result.returncode, 0, result.stdout + result.stderr)
            updated = gradle.read_text(encoding="utf-8")
            self.assertIn('applicationId "com.q.engine.editor"', updated)
            self.assertIn('editorAppName: "Q"', updated)
            res = source / "platform/android/java/editor/src/main/res"
            expected = [res / "drawable/q_icon_foreground.xml",
                res / "drawable/q_icon_monochrome.xml",
                res / "mipmap-anydpi-v26/icon.xml",
                res / "mipmap-anydpi-v26/themed_icon.xml", colors]
            for path in expected:
                self.assertTrue(path.is_file(), str(path))
                ET.parse(path)
            self.assertIn('#00000000', colors.read_text(encoding="utf-8"))
            self.assertIn('android:strokeColor="#72E0B2"',
                (res / "drawable/q_icon_foreground.xml").read_text(encoding="utf-8"))


if __name__ == "__main__":
    unittest.main()
