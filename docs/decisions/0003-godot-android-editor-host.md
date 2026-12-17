# ADR 0003: Use the Godot Android Editor as the first real NEXUS host

- **Status:** Accepted for the next implementation milestone.
- **Date:** 2026-12-17

## Context

The first NEXUS shell APK proves that a mobile-first interface, local project generation, and a simple 3D sandbox can be built and exported. It is not yet a real editor: it cannot open arbitrary projects, save its sandbox scene, import GLB assets into an edited project, or export games.

Godot 4.8 already has an Android editor with project management, filesystem access, scene editing, import, and export. Its UI still has documented phone UX limitations, but building the Android editor from source is officially supported.

## Decision

The next real NEXUS editor baseline will be a branded Godot Android Editor build from the pinned Godot 4.8 source.

NEXUS will:
- Keep the upstream editor/runtime architecture and avoid rewriting project management, scene editing, and exporters.
- Change Android app identity and branding in an isolated, reproducible patch.
- Distribute the NEXUS Mobile Workspace addon with NEXUS project templates first.
- Improve mobile workflows incrementally through editor plugins and isolated upstream changes.
- Keep the standalone mobile shell as a UX experiment, not the final editor host.

## Consequences

- The first NEXUS-branded editor will still look and behave substantially like upstream Godot.
- NEXUS-specific mobile UX will be delivered incrementally, starting with the workspace addon and templates.
- Upstream updates can be merged more safely because changes are kept narrow and documented.
- The build requires a real Android editor source compilation, not only project export templates.

## Reversal criteria

Reconsider this host strategy only if the pinned Godot Android editor cannot meet essential NEXUS workflows after the plugin/template approach has been tested on real Android hardware.
