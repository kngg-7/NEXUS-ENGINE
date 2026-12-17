#!/usr/bin/env python3
"""Validate NEXUS asset provenance, redistribution rights, and GLB integrity."""

from __future__ import annotations

import hashlib
import json
import re
import struct
import sys
from pathlib import Path
from urllib.parse import urlparse


REQUIRED_FIELDS = (
    "id",
    "file",
    "source_url",
    "author",
    "license_id",
    "license_url",
    "attribution",
    "redistribution_allowed",
    "sha256",
)


def validate_url(value: object) -> bool:
    if not isinstance(value, str):
        return False
    parsed = urlparse(value)
    return parsed.scheme == "https" and bool(parsed.netloc)


def validate_glb(path: Path) -> str | None:
    try:
        data = path.read_bytes()
    except OSError as exc:
        return f"Cannot read GLB: {exc}"
    if len(data) < 12:
        return "GLB is shorter than its 12-byte header."
    magic, version, declared_length = struct.unpack("<4sII", data[:12])
    if magic != b"glTF":
        return "Invalid GLB magic; expected 'glTF'."
    if version != 2:
        return f"Unsupported GLB version {version}; expected 2."
    if declared_length != len(data):
        return f"GLB length header says {declared_length}, actual file is {len(data)}."
    return None


def validate_manifest(manifest_path: Path) -> list[str]:
    errors: list[str] = []
    try:
        manifest = json.loads(manifest_path.read_text(encoding="utf-8"))
    except (OSError, json.JSONDecodeError) as exc:
        return [f"Cannot read manifest: {exc}"]

    if not isinstance(manifest, dict) or manifest.get("schema_version") != 1:
        return ["Manifest must be an object with schema_version = 1."]
    assets = manifest.get("assets")
    if not isinstance(assets, list):
        return ["Manifest 'assets' must be an array."]

    root = manifest_path.parent.resolve()
    seen_ids: set[str] = set()
    for index, asset in enumerate(assets):
        prefix = f"assets[{index}]"
        if not isinstance(asset, dict):
            errors.append(f"{prefix} must be an object.")
            continue

        for field in REQUIRED_FIELDS:
            if field not in asset:
                errors.append(f"{prefix} is missing required field '{field}'.")

        asset_id = asset.get("id")
        if not isinstance(asset_id, str) or not asset_id.strip():
            errors.append(f"{prefix}.id must be a non-empty string.")
        elif asset_id in seen_ids:
            errors.append(f"{prefix}.id duplicates '{asset_id}'.")
        else:
            seen_ids.add(asset_id)

        if not validate_url(asset.get("source_url")):
            errors.append(f"{prefix}.source_url must be an HTTPS URL.")
        if not validate_url(asset.get("license_url")):
            errors.append(f"{prefix}.license_url must be an HTTPS URL.")
        for field in ("author", "license_id", "attribution"):
            if not isinstance(asset.get(field), str) or not asset[field].strip():
                errors.append(f"{prefix}.{field} must be a non-empty string.")
        if asset.get("redistribution_allowed") is not True:
            errors.append(f"{prefix}.redistribution_allowed must be true.")

        relative_file = asset.get("file")
        if not isinstance(relative_file, str) or not relative_file.strip():
            errors.append(f"{prefix}.file must be a non-empty relative path.")
            continue
        relative_path = Path(relative_file)
        if relative_path.is_absolute() or ".." in relative_path.parts:
            errors.append(f"{prefix}.file must stay inside the assets directory.")
            continue

        file_path = (root / relative_path).resolve()
        if root not in file_path.parents:
            errors.append(f"{prefix}.file resolves outside the assets directory.")
            continue
        if not file_path.is_file():
            errors.append(f"{prefix}.file does not exist: {relative_file}")
            continue

        expected_hash = asset.get("sha256")
        if not isinstance(expected_hash, str) or not re.fullmatch(r"[0-9a-fA-F]{64}", expected_hash):
            errors.append(f"{prefix}.sha256 must be a 64-character hexadecimal SHA-256.")
        else:
            actual_hash = hashlib.sha256(file_path.read_bytes()).hexdigest()
            if actual_hash.lower() != expected_hash.lower():
                errors.append(f"{prefix}.sha256 does not match the file.")

        if file_path.suffix.lower() == ".glb":
            glb_error = validate_glb(file_path)
            if glb_error:
                errors.append(f"{prefix}.file: {glb_error}")

    return errors


def main() -> int:
    if len(sys.argv) != 2:
        print("Usage: python tools/validate_asset_manifest.py <manifest.json>")
        return 2
    manifest_path = Path(sys.argv[1]).resolve()
    errors = validate_manifest(manifest_path)
    if errors:
        for error in errors:
            print(f"FAIL: {error}")
        return 1
    print(f"PASS: {manifest_path}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
