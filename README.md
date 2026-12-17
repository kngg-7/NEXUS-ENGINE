# NEXUS ENGINE

**A mobile-first game creation studio built around an optimized, open-source engine core.**

NEXUS ENGINE aims to let creators build, test, and export 2D and 3D games from Android, with a companion desktop workflow and optional AI-assisted creation tools.

> Status: **Runnable Android preview prototype.** A debug APK now builds through GitHub Actions. This is an early shell and sandbox, not a complete game editor or a production release.

## Product principles

1. **Mobile-first, not desktop UI squeezed onto a phone.** Touch targets, compact panels, portrait/landscape layouts, and tablet support are first-class requirements.
2. **Runtime performance comes first.** AI authoring tools must not become a mandatory runtime dependency or add background overhead to shipped games.
3. **Offline core.** Scene editing, scripting, asset management, local builds, and project opening should work without an AI service or permanent internet connection wherever technically feasible.
4. **AI is optional and provider-independent.** Users may connect a hosted model or a local model. Core editor functionality must remain usable without AI.
5. **Real tests, not screenshots.** Each milestone must build, run, and pass defined tests before being called complete.
6. **Transparent asset licensing.** Imported assets must retain source and license metadata. No unlicensed asset scraping or copied proprietary engine code.

## Initial technical direction

- Engine foundation: Godot 4.8-stable, pinned to upstream commit `6b1d9928daae3867beddb1110a99468b4b09cf34`; source has not yet been vendored or forked.
- Native Android editor experience: design a purpose-built mobile workspace rather than simply shrinking the desktop editor.
- Desktop companion: Windows and Linux workflows, with project portability and optional synchronization.
- Asset interchange: glTF/GLB as the preferred 3D interchange format; Blender automation through scripts and file-based pipelines.
- Scripting: retain the engine's supported scripting workflow and add visual scripting only as a separately scoped feature.
- Rendering: select renderer per device capability; provide scalable quality presets and a compatibility path.
- AI authoring: structured project plans and validated editor actions, with human review, undo, and version history.

## Current prototype assets

- `examples/mobile_shell_prototype/` — Android-first shell with Home, Editor, Projects, Assets, and Settings pages.
- Local 2D and 3D project generation, saved under the app's `user://NEXUSProjects` directory.
- A 3D sandbox viewport with add/select/delete/reset, orbit, two-finger pan, pinch zoom, and axis-based move/rotate/scale controls.
- Arabic/English shell localization with right-to-left layout and locale-aware addon labels.
- `addons/nexus_mobile_workspace/` — an editor-side Godot plugin for creating starter 2D/3D scenes, adding shapes and objects, inspecting selection, saving, running, and undo/redo.
- `templates/nexus_3d_starter/` — starter 3D project with the NEXUS addon enabled; downloadable as a ZIP artifact.
- `examples/blank_3d/` — minimal Godot 4.8-compatible 3D starter project.
- `.nexus/project.json` — versioned, engine-independent NEXUS project metadata; see [project format](docs/PROJECT_FORMAT.md).
- `tools/validate_project.py` and `tools/validate_asset_manifest.py` — project structure, metadata, and asset provenance/GLB checks.
- `assets/manifest.json` — asset provenance registry; currently empty until licensed assets are verified.
- `tools/blender/export_glb_with_manifest.py` — Blender background export helper that registers verified source/license metadata.
- `examples/performance_benchmark/` — repeatable device benchmark for FPS, P95/P99 frame time, memory, and render counts.
- `tests/` — automated unit tests.
- `.github/workflows/validate.yml` — headless Godot import, runtime smoke tests, and generated 2D/3D project validation.
- `.github/workflows/android-preview.yml` — debug APK build, package/signature verification, and downloadable addon/template artifacts.
- `.github/workflows/android-editor-source.yml` — manual build of a NEXUS-branded Godot Android Editor from the pinned source.
- `docs/GODOT_ANDROID_FEASIBILITY.md`, `docs/MOBILE_UX_SPEC.md`, and `docs/ANDROID_DEVICE_TEST_PLAN.md` — feasibility, UX, and device test requirements.

The standalone shell APK is signed with a temporary CI key and is only a UX preview, not the final editor or a Play Store release. The previous Android editor build changed the package/app label but still showed Godot branding inside the editor. A full in-editor rebrand patch now replaces the Project Manager logo, editor title, and boot splash; a new source build is required before this branding can be considered verified.

Run the structural check from the repository root:

```bash
python tools/validate_project.py examples/blank_3d
```

This check does not replace importing and running the project in Godot on a real device.

## Full Android editor

The previous debug editor build is available from [build run #50038106100](https://github.com/kngg-7/NEXUS-ENGINE/actions/runs/50038106100), but it still showed Godot branding inside the editor. The full NEXUS in-editor branding fix is committed and a fresh build is required. Check the [source-build workflow](https://github.com/kngg-7/NEXUS-ENGINE/actions/workflows/android-editor-source.yml) for the new artifact.

## Preview downloads

A successful debug preview build is available from [GitHub Actions run #50039053749](https://github.com/kngg-7/NEXUS-ENGINE/actions/runs/50039053749). Download the `NEXUS-Mobile-Shell-debug` artifact for the standalone shell APK, `NEXUS-3D-Starter-Template` for a starter project, or `NEXUS-Mobile-Workspace-addon` for the editor addon. GitHub artifacts expire after 14 days; newer builds appear in the [Android preview workflow](https://github.com/kngg-7/NEXUS-ENGINE/actions/workflows/android-preview.yml).

The full branded Godot Android Editor has now built successfully. Download the `NEXUS-ENGINE-Android-Editor-debug` artifact from [successful source build #50038106100](https://github.com/kngg-7/NEXUS-ENGINE/actions/runs/50038106100). The [source-build workflow](https://github.com/kngg-7/NEXUS-ENGINE/actions/workflows/android-editor-source.yml) rebuilds it from the pinned Godot source.

## Build and test

See [ROADMAP.md](ROADMAP.md), [ARCHITECTURE.md](docs/ARCHITECTURE.md), and [Android preview build notes](docs/ANDROID_PREVIEW_BUILD.md).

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
