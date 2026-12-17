#!/usr/bin/env python3
"""Export the current Blender scene as GLB and register its provenance in NEXUS."""

from __future__ import annotations

import argparse
import hashlib
import json
import struct
import sys
from pathlib import Path
from urllib.parse import urlparse

import bpy


def is_https_url(value: str) -> bool:
    parsed = urlparse(value)
    return parsed.scheme == "https" and bool(parsed.netloc)


def parse_args() -> argparse.Namespace:
    argv = sys.argv[sys.argv.index("--") + 1 :] if "--" in sys.argv else []
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--repo-root", type=Path, required=True)
    parser.add_argument("--asset-id", required=True)
    parser.add_argument("--output", type=Path, required=True, help="Output path under assets/, e.g. assets/models/part.glb")
    parser.add_argument("--source-url", required=True)
    parser.add_argument("--author", required=True)
    parser.add_argument("--license-id", required=True)
    parser.add_argument("--license-url", required=True)
    parser.add_argument("--attribution", required=True)
    parser.add_argument("--redistribution-allowed", action="store_true")
    parser.add_argument("--selected-only", action="store_true")
    parser.add_argument("--overwrite", action="store_true")
    parser.add_argument("--manifest", type=Path, default=Path("assets/manifest.json"))
    return parser.parse_args(argv)


def main() -> int:
    args = parse_args()
    repo_root = args.repo_root.resolve()
    assets_root = (repo_root / "assets").resolve()
    output = (repo_root / args.output).resolve()
    manifest_path = (repo_root / args.manifest).resolve()

    if repo_root not in manifest_path.parents or manifest_path.suffix.lower() != ".json":
        print("ERROR: manifest must be a JSON file inside the repository.")
        return 2
    if not args.redistribution_allowed:
        print("ERROR: pass --redistribution-allowed only after verifying the license permits redistribution.")
        return 2
    if not is_https_url(args.source_url) or not is_https_url(args.license_url):
        print("ERROR: source-url and license-url must both use HTTPS.")
        return 2
    if not all(value.strip() for value in (args.asset_id, args.author, args.license_id, args.attribution)):
        print("ERROR: asset-id, author, license-id, and attribution must be non-empty.")
        return 2
    if assets_root not in output.parents or output.suffix.lower() != ".glb":
        print("ERROR: output must be a .glb file inside the repository assets/ directory.")
        return 2
    if output.exists() and not args.overwrite:
        print(f"ERROR: output already exists: {output}. Use --overwrite after reviewing the change.")
        return 2

    try:
        manifest = json.loads(manifest_path.read_text(encoding="utf-8"))
    except (OSError, json.JSONDecodeError) as exc:
        print(f"ERROR: cannot read asset manifest: {exc}")
        return 1
    if manifest.get("schema_version") != 1 or not isinstance(manifest.get("assets"), list):
        print("ERROR: unsupported or malformed asset manifest.")
        return 1

    existing = [item for item in manifest["assets"] if item.get("id") == args.asset_id]
    if existing and not args.overwrite:
        print(f"ERROR: asset id already exists: {args.asset_id}")
        return 1

    output.parent.mkdir(parents=True, exist_ok=True)
    result = bpy.ops.export_scene.gltf(
        filepath=str(output),
        export_format="GLB",
        use_selection=args.selected_only,
        export_apply=True,
        export_animations=True,
        export_skins=True,
    )
    if "FINISHED" not in result or not output.is_file():
        print("ERROR: Blender GLB export did not complete.")
        return 1

    data = output.read_bytes()
    if len(data) < 12:
        print("ERROR: exported GLB is shorter than its header.")
        return 1
    magic, version, declared_length = struct.unpack("<4sII", data[:12])
    if magic != b"glTF" or version != 2 or declared_length != len(data):
        print("ERROR: exported GLB failed its header/length check.")
        return 1

    asset = {
        "id": args.asset_id,
        "file": output.relative_to(assets_root).as_posix(),
        "source_url": args.source_url,
        "author": args.author,
        "license_id": args.license_id,
        "license_url": args.license_url,
        "attribution": args.attribution,
        "redistribution_allowed": True,
        "sha256": hashlib.sha256(data).hexdigest(),
        "exported_with": f"Blender {bpy.app.version_string}",
    }
    if existing:
        manifest["assets"] = [item for item in manifest["assets"] if item.get("id") != args.asset_id]
    manifest["assets"].append(asset)
    manifest["assets"].sort(key=lambda item: item["id"])
    manifest_path.write_text(json.dumps(manifest, indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
    print(f"PASS: exported {asset['file']} and updated {manifest_path}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
