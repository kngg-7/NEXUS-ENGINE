import importlib.util
import tempfile
import unittest
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
SPEC = importlib.util.spec_from_file_location("validate_project", ROOT / "tools" / "validate_project.py")
MODULE = importlib.util.module_from_spec(SPEC)
assert SPEC and SPEC.loader
SPEC.loader.exec_module(MODULE)


class ValidateProjectTests(unittest.TestCase):
    def setUp(self):
        self.temp = tempfile.TemporaryDirectory()
        self.project = Path(self.temp.name) / "project"
        (self.project / "scenes").mkdir(parents=True)

    def tearDown(self):
        self.temp.cleanup()

    def write_project(self, scene_text='[gd_scene format=3]\n'):
        (self.project / "project.godot").write_text(
            '[application]\nrun/main_scene="res://scenes/main.tscn"\n',
            encoding="utf-8",
        )
        (self.project / "scenes" / "main.tscn").write_text(scene_text, encoding="utf-8")

    def test_valid_minimal_project(self):
        self.write_project()
        self.assertEqual(MODULE.validate(self.project), 0)

    def test_missing_main_scene_fails(self):
        (self.project / "project.godot").write_text(
            '[application]\nrun/main_scene="res://scenes/missing.tscn"\n',
            encoding="utf-8",
        )
        self.assertEqual(MODULE.validate(self.project), 1)

    def test_missing_resource_fails(self):
        self.write_project(
            '[gd_scene format=3]\n'
            '[ext_resource type="Script" path="res://scripts/player.gd" id="1"]\n'
        )
        self.assertEqual(MODULE.validate(self.project), 1)

    def test_existing_resource_passes(self):
        (self.project / "scripts").mkdir()
        (self.project / "scripts" / "player.gd").write_text("extends Node\n", encoding="utf-8")
        self.write_project(
            '[gd_scene format=3]\n'
            '[ext_resource type="Script" path="res://scripts/player.gd" id="1"]\n'
        )
        self.assertEqual(MODULE.validate(self.project), 0)


if __name__ == "__main__":
    unittest.main()
