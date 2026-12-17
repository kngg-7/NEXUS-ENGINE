#!/usr/bin/env python3
"""Small, dependency-free structural validator for NEXUS Godot starter projects."""

from __future__ import annotations

import re
import sys
from pathlib import Path


def fail(message: str) -> int:
    print(f"FAIL: {message}")
    return 1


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

    print(f"PASS: {project_dir}")
    print(f"  Main scene: res://{main_scene.relative_to(project_dir)}")
    print(f"  Scene resource references checked: {checked}")
    return 0


if __name__ == "__main__":
    if len(sys.argv) != 2:
        print("Usage: python tools/validate_project.py <Godot-project-directory>")
        raise SystemExit(2)
    raise SystemExit(validate(Path(sys.argv[1]).resolve()))
