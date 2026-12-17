# Blender to NEXUS GLB pipeline

The Blender export helper creates a GLB and adds its provenance record to `assets/manifest.json`.

## Requirements

- Blender with the glTF 2.0 exporter enabled.
- A NEXUS repository checkout.
- Verified redistribution rights for the source asset.

## Example

Run from a terminal using Blender's background mode:

```bash
blender --background source_model.blend --python tools/blender/export_glb_with_manifest.py -- \
  --repo-root . \
  --asset-id injector_sample_001 \
  --output assets/models/injector_sample_001.glb \
  --source-url https://example.org/source-page \
  --author "Author or organization" \
  --license-id "CC-BY-4.0" \
  --license-url https://creativecommons.org/licenses/by/4.0/ \
  --attribution "Required attribution text" \
  --redistribution-allowed
```

The example values are placeholders; replace them with verified source and license details. Do not use the redistribution flag unless the license actually permits redistribution.

Add `--selected-only` to export only selected objects. Use `--overwrite` only after reviewing the existing asset and manifest entry.

The helper validates the GLB header and file length, calculates SHA-256, and writes the provenance record. Run `python tools/validate_asset_manifest.py assets/manifest.json` afterward.
