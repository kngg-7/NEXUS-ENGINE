#!/usr/bin/env python3
"""Small, dependency-free structural validator for NEXUS Godot starter projects."""

from __future__ import annotations

import re
import sys
from pathlib import Path


def fail(message: str) -> int:
    print(f"FAIL: {message}")
    return 1



def validate_nexus_metadata(project_dir: Path) -> list[str]:
    metadata_file = project_dir / ".nexus" / "project.json"
    if not metadata_file.exists():
        return []
    try:
        import json
        metadata = json.loads(metadata_file.read_text(encoding="utf-8"))
    except (OSError, ValueError) as exc:
        return [f"Invalid NEXUS metadata JSON: {exc}"]
    if not isinstance(metadata, dict):
        return ["NEXUS metadata must be a JSON object."]
    errors: list[str] = []
    if metadata.get("schema_version") != 1:
        errors.append("NEXUS metadata schema_version must be 1.")
    for field in ("project_id", "name", "engine", "template", "created_utc", "minimum_nexus_version"):
        if not isinstance(metadata.get(field), str) or not metadata[field].strip():
            errors.append(f"NEXUS metadata '{field}' must be a non-empty string.")
    if metadata.get("engine") != "godot":
        errors.append("NEXUS metadata engine must be 'godot'.")
    if metadata.get("template") not in ("2d", "3d"):
        errors.append("NEXUS metadata template must be '2d' or '3d'.")
    return errors


def validate(project_dir: Path) -> int:
    project_file = project_dir / "project.godot"
    if not project_file.is_file():
        return fail(f"Missing project.godot: {project_file}")

    text = project_file.read_text(encoding="utf-8")
    match = re.search(r'^\s*run/main_scene\s*=\s*"res://([^"]+)"', text, re.MULTILINE)
    if not match:
        return fail("project.godot must define application/run/main_scene")

    main_scene = project_dir / match.group(1)
    if not main_scene.is_file():
        return fail(f"Main scene does not exist: res://{match.group(1)}")

    checked = 0
    missing: list[str] = []
    resource_pattern = re.compile(r'path\s*=\s*"res://([^"]+)"')
    for scene in project_dir.rglob("*.tscn"):
        scene_text = scene.read_text(encoding="utf-8")
        for resource in resource_pattern.findall(scene_text):
            checked += 1
            if not (project_dir / resource).is_file():
                missing.append(f"{scene.relative_to(project_dir)} -> res://{resource}")

    if missing:
        return fail("Missing scene resources:\n  " + "\n  ".join(missing))

    metadata_errors = validate_nexus_metadata(project_dir)
    if metadata_errors:
        return fail("Invalid NEXUS project metadata:\n  " + "\n  ".join(metadata_errors))

    print(f"PASS: {project_dir}")
    print(f"  Main scene: res://{main_scene.relative_to(project_dir)}")
    print(f"  Scene resource references checked: {checked}")
    return 0


if __name__ == "__main__":
    if len(sys.argv) != 2:
        print("Usage: python tools/validate_project.py <Godot-project-directory>")
        raise SystemExit(2)
    raise SystemExit(validate(Path(sys.argv[1]).resolve()))
