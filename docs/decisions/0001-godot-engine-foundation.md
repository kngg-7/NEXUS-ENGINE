# ADR 0001: Use Godot as the NEXUS Engine Foundation

- **Status:** Accepted for prototype; upstream commit not yet pinned.
- **Date:** 2026-12-17

## Context

NEXUS needs a mature 2D/3D renderer, scene system, physics, audio, scripting, import pipeline, and Android export path. Reimplementing all of these before validating the product would create unnecessary technical and schedule risk.

Godot is open source under the MIT license and already has an Android editor. However, its stock Android editor has documented usability and performance limitations on phones.

## Decision

Use Godot 4.8-stable at commit `6b1d9928daae3867beddb1110a99468b4b09cf34` as the prototype baseline. This is a pinned reference, not yet a vendored or built engine source tree.

NEXUS will:
- Build a distinct phone-first Android editor experience.
- Keep the game runtime separate from editor-only features.
- Prefer extensions and isolated integration layers over invasive core modifications.
- Keep AI optional and outside exported-game runtime by default.
- Support a renderer compatibility strategy based on measured device capabilities.
- Preserve Godot and third-party copyright/license notices.

Do not vendor or modify the upstream source until an unmodified source build is reproduced and documented.

## Consequences

**Positive**
- Reuses a mature engine foundation rather than rebuilding core game technology.
- Reduces legal uncertainty compared with copying proprietary engine code.
- Allows NEXUS-specific mobile UX to evolve independently from much of upstream.

**Risks**
- Godot's Android editor limitations may constrain the first prototype.
- Building and maintaining a custom editor may require substantial native Android and engine expertise.
- Android export/signing and resource-heavy projects must be validated on real devices.

## Reversal criteria

Reconsider the foundation only if the source-build audit or proof of concept demonstrates a blocking limitation that cannot reasonably be addressed through an isolated integration layer or upstream contribution.
