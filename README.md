# NEXUS ENGINE

**A mobile-first game creation studio built around an optimized, open-source engine core.**

NEXUS ENGINE aims to let creators build, test, and export 2D and 3D games from Android, with a companion desktop workflow and optional AI-assisted creation tools.

 > Status: **Early prototype foundation.** The repository now includes a Godot 4.8 starter project, a structural validator, and CI checks. It is still not a complete engine or NEXUS Android editor; no NEXUS APK is available yet.

## Product principles

1. **Mobile-first, not desktop UI squeezed onto a phone.** Touch targets, compact panels, portrait/landscape layouts, and tablet support are first-class requirements.
2. **Runtime performance comes first.** AI authoring tools must not become a mandatory runtime dependency or add background overhead to shipped games.
3. **Offline core.** Scene editing, scripting, asset management, local builds, and project opening should work without an AI service or permanent internet connection wherever technically feasible.
4. **AI is optional and provider-independent.** Users may connect a hosted model or a local model. Core editor functionality must remain usable without AI.
5. **Real tests, not screenshots.** Each milestone must build, run, and pass defined tests before being called complete.
6. **Transparent asset licensing.** Imported assets must retain source and license metadata. No unlicensed asset scraping or copied proprietary engine code.

## Initial technical direction

- Engine foundation: evaluate and pin a stable Godot 4.x upstream revision; maintain changes as a clearly documented fork.
- Native Android editor experience: design a purpose-built mobile workspace rather than simply shrinking the desktop editor.
- Desktop companion: Windows and Linux workflows, with project portability and optional synchronization.
- Asset interchange: glTF/GLB as the preferred 3D interchange format; Blender automation through scripts and file-based pipelines.
- Scripting: retain the engine's supported scripting workflow and add visual scripting only as a separately scoped feature.
- Rendering: select renderer per device capability; provide scalable quality presets and a compatibility path.
- AI authoring: structured project plans and validated editor actions, with human review, undo, and version history.

## Current prototype assets

- `examples/blank_3d/` — minimal Godot 4.8-compatible 3D starter project.
- `tools/validate_project.py` — dependency-free structural project checker.
- `.github/workflows/validate.yml` — Python syntax and starter-project validation on pushes and pull requests.
- `docs/GODOT_ANDROID_FEASIBILITY.md` — updated Godot 4.8 Android and GABE feasibility review.

Run the structural check from the repository root:

```bash
python tools/validate_project.py examples/blank_3d
```

This check does not replace importing and running the project in Godot on a real device.

## Planned milestones

See [ROADMAP.md](ROADMAP.md) and [ARCHITECTURE.md](ARCHITECTURE.md).

## Repository layout (planned)

- `docs/` — architecture, decisions, requirements, testing.
- `tools/` — build, validation, asset-pipeline utilities.
- `platform/android/` — Android-specific editor integration.
- `platform/desktop/` — desktop companion integration.
- `modules/ai_authoring/` — optional AI orchestration and safe project actions.
- `modules/asset_pipeline/` — import, conversion, and metadata tools.
- `tests/` — automated validation and performance test projects.

The exact layout will be aligned with the pinned upstream engine source before implementation begins.

## Contributing

Read [CONTRIBUTING.md](CONTRIBUTING.md). Do not commit generated binaries, credentials, model keys, or assets without clear redistribution rights.

## License

The project license will be selected after the upstream engine revision, bundled dependencies, and asset policy are audited. Until then, do not assume every component has one shared license.
