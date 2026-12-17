# NEXUS Mobile Editor UX Specification

**Status:** Prototype requirements, not a claim that the production editor exists.

## Product posture

NEXUS is designed for phones first, then tablets and desktop. It must not present a desktop editor squeezed into a narrow display. The interface should keep the active task obvious and expose advanced controls only when needed.

## Primary navigation

1. **Home** — create a project, continue recent work, open tutorials.
2. **Projects** — local projects, import, duplicate, rename, backup, and recent files.
3. **Editor** — scene viewport, hierarchy, inspector, assets, and timeline.
4. **Assets** — local library, GLB/glTF import, materials, textures, animation, and license details.
5. **Settings** — renderer, quality profile, language, input, storage, backups, and connected desktop.

The first shell prototype currently implements Home, Projects, Assets, and Settings navigation. Editor integration is not implemented yet.

## Layout behavior

### Portrait
- Prioritize project management, scene hierarchy, inspector forms, asset browsing, and guided creation.
- Use a single main content column.
- Keep primary navigation reachable near the bottom.
- Use bottom sheets or full-screen panels for secondary controls.
- When the software keyboard opens, keep the active field visible and preserve access to save/cancel actions.

### Landscape
- Prioritize the scene viewport.
- Use a central viewport with collapsible side panels.
- Keep the hierarchy and inspector compact and context-sensitive.
- Put timeline and animation controls in a collapsible lower panel.

### Tablet and desktop
- Reuse the same project model and commands.
- Allow denser multi-panel layouts without changing project compatibility.
- Keyboard and mouse shortcuts supplement touch; they must not be required.

## Touch and input rules

- Aim for 48 dp minimum interactive targets where practical.
- Never rely on hover-only controls.
- Provide visible selection and transform feedback.
- Viewport gestures must be discoverable and avoid conflicting with page scrolling.
- Support external keyboard, mouse, and stylus.
- Provide undo/redo for every scene mutation.
- Confirm destructive project-wide actions and provide recovery.

## Editor workflow

1. Create or import a project.
2. Select a template and target platform.
3. Open the scene workspace.
4. Add objects through a searchable create menu.
5. Select an object and edit it through contextual inspector controls.
6. Import assets and review their source/license metadata.
7. Preview/run the project.
8. Validate and export with clear build errors.

## Accessibility and localization

- Arabic and English are first-class interface languages.
- Arabic must use correct right-to-left layout and mixed-script handling.
- Text must remain readable at increased display/font sizes.
- Color must not be the only signal for errors, selection, or status.
- Provide labels and accessible names for icon-only controls.

## Reliability and performance

- Autosave must be recoverable and must not overwrite the only valid project copy.
- Long imports and builds need progress, cancellation where safe, and useful error details.
- Keep editor memory use separate from exported-game runtime memory.
- Reduce viewport quality on thermal or memory pressure rather than freezing the UI.
- Profile on real devices; do not promise universal compatibility.

## Out of scope for the first prototype

- Full visual scripting system.
- Multiplayer/cloud collaboration.
- AI generation of a finished game in one prompt.
- Full desktop feature parity on a phone.
- Arbitrary shell access from editor extensions or AI services.
