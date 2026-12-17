import hashlib
import importlib.util
import json
import struct
import tempfile
import unittest
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
SPEC = importlib.util.spec_from_file_location("validate_asset_manifest", ROOT / "tools" / "validate_asset_manifest.py")
MODULE = importlib.util.module_from_spec(SPEC)
assert SPEC and SPEC.loader
SPEC.loader.exec_module(MODULE)
validate_manifest = MODULE.validate_manifest


class AssetManifestTests(unittest.TestCase):
    def setUp(self):
        self.temp = tempfile.TemporaryDirectory()
        self.root = Path(self.temp.name)
        (self.root / "models").mkdir()
        self.glb = b"glTF" + struct.pack("<II", 2, 12)
        (self.root / "models" / "cube.glb").write_bytes(self.glb)
        self.asset = {
            "id": "test_cube",
            "file": "models/cube.glb",
            "source_url": "https://example.org/cube",
            "author": "Test Author",
            "license_id": "CC0-1.0",
            "license_url": "https://creativecommons.org/publicdomain/zero/1.0/",
            "attribution": "Test Author, CC0-1.0",
            "redistribution_allowed": True,
            "sha256": hashlib.sha256(self.glb).hexdigest(),
        }

    def tearDown(self):
        self.temp.cleanup()

    def write_manifest(self, assets):
        path = self.root / "manifest.json"
        path.write_text(json.dumps({"schema_version": 1, "assets": assets}), encoding="utf-8")
        return path

    def test_empty_manifest_passes(self):
        self.assertEqual(validate_manifest(self.write_manifest([])), [])

    def test_valid_glb_asset_passes(self):
        self.assertEqual(validate_manifest(self.write_manifest([self.asset])), [])

    def test_missing_license_metadata_fails(self):
        asset = dict(self.asset)
        del asset["license_url"]
        self.assertTrue(any("license_url" in error for error in validate_manifest(self.write_manifest([asset]))))

    def test_path_traversal_fails(self):
        asset = dict(self.asset, file="../outside.glb")
        self.assertTrue(any("inside the assets directory" in error for error in validate_manifest(self.write_manifest([asset]))))

    def test_hash_mismatch_fails(self):
        asset = dict(self.asset, sha256="0" * 64)
        self.assertTrue(any("does not match" in error for error in validate_manifest(self.write_manifest([asset]))))

    def test_duplicate_asset_ids_fail(self):
        self.assertTrue(any("duplicates" in error for error in validate_manifest(self.write_manifest([self.asset, self.asset]))))

    def test_non_https_source_fails(self):
        asset = dict(self.asset, source_url="http://example.org/cube")
        self.assertTrue(any("source_url" in error for error in validate_manifest(self.write_manifest([asset]))))

    def test_redistribution_not_allowed_fails(self):
        asset = dict(self.asset, redistribution_allowed=False)
        self.assertTrue(any("redistribution_allowed" in error for error in validate_manifest(self.write_manifest([asset]))))

    def test_invalid_glb_magic_fails(self):
        bad = b"BAD!" + struct.pack("<II", 2, 12)
        (self.root / "models" / "bad.glb").write_bytes(bad)
        asset = dict(self.asset, file="models/bad.glb", sha256=hashlib.sha256(bad).hexdigest())
        self.assertTrue(any("Invalid GLB magic" in error for error in validate_manifest(self.write_manifest([asset]))))

    def test_glb_length_mismatch_fails(self):
        bad = b"glTF" + struct.pack("<II", 2, 99)
        (self.root / "models" / "bad.glb").write_bytes(bad)
        asset = dict(self.asset, file="models/bad.glb", sha256=hashlib.sha256(bad).hexdigest())
        self.assertTrue(any("actual file" in error for error in validate_manifest(self.write_manifest([asset]))))


if __name__ == "__main__":
    unittest.main()
