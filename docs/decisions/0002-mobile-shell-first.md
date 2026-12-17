# ADR 0002: Prototype the mobile shell before forking the engine editor

- **Status:** Accepted for prototype.
- **Date:** 2026-12-17

## Context

Godot 4.8 improves Android touch handling and portrait support, and its Android editor remains early access with documented UX limitations. A full engine fork or native Android host would create a large maintenance cost before the basic product workflow has been proven.

## Decision

Start with a small Godot-based mobile shell prototype using standard Control nodes. Validate navigation, screen adaptation, local project creation, and the project data flow first.

Keep the prototype isolated from the upstream Godot source. Do not fork or patch the engine core unless a measured requirement cannot be met through supported APIs, plugins, or a thin platform integration.

After the first real-device proof, compare:
1. A Godot editor plugin/mobile shell.
2. A native Kotlin Android host that coordinates with Godot editor/runtime components.
3. A maintained Godot editor fork.

The choice must be based on build feasibility, storage permissions, viewport integration, editor APIs, performance, and maintenance cost.

## Consequences

- The first shell is intentionally not a complete editor.
- Local project creation is a real first workflow, but opening projects, embedding the viewport, scene editing, importing, and exporting remain future work.
- This reduces early coupling to upstream internals and keeps the path open for a native Android layer if required.
