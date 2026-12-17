# NEXUS Project Metadata Format

## Compatibility rule

A NEXUS project is always a normal Godot project. The root `project.godot`, scenes, scripts, and assets remain readable by compatible upstream Godot versions. NEXUS metadata is additive and must never be required by Godot to open or run the project.

## Metadata location

Each newly created NEXUS project stores its editor metadata at:

```text
.nexus/project.json
```

The metadata is versioned independently from the Godot project format.

## Schema version 1

```json
{
  "schema_version": 1,
  "project_id": "nexus-unique-id",
  "name": "MyGame",
  "engine": "godot",
  "template": "2d",
  "created_utc": "2026-12-17T10:00:00Z",
  "minimum_nexus_version": "0.1.0"
}
```

Required fields:
- `schema_version`: integer; currently `1`.
- `project_id`: stable non-empty project identifier.
- `name`: display name.
- `engine`: currently `godot`.
- `template`: `2d` or `3d`.
- `created_utc`: ISO-8601 UTC timestamp.
- `minimum_nexus_version`: minimum NEXUS editor version expected to understand this metadata.

## Migration and forward compatibility

- Unknown metadata keys must be preserved when rewriting the file.
- A newer unsupported `schema_version` must produce a clear warning; do not silently rewrite or downgrade it.
- Migrations must create a recoverable backup before changing metadata.
- The Godot project must remain usable if the `.nexus` directory is absent or unreadable.
- Do not store credentials, private user data, or machine-specific absolute paths in this file.
- Project sync must use stable IDs and explicit conflict handling; it must not use the display name as identity.

## Current implementation

The Android shell prototype writes schema version 1 when it creates a local 2D or 3D starter project. `tools/validate_project.py` validates the optional metadata file. Full migration, backup, and sync behavior remain future work.
