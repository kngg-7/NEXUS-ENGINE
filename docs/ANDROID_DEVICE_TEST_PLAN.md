# Android Device Validation Plan

## Purpose

Record repeatable device tests before claiming NEXUS is stable or broadly compatible.

## First target device

The first hands-on validation target is POCO X6 Pro 5G (Dimensity 8300-Ultra). Record the exact RAM/storage variant, Android build, GPU driver, and free storage from the test device rather than assuming them. This is one test point, not evidence of compatibility across all Dimensity devices.

## Device tiers

- Low tier: limited RAM/GPU and older supported Android version.
- Mid tier: common current Android phone.
- High tier: recent performance-oriented Android phone or tablet.
- Desktop companion: Windows and Linux systems for project portability.

Record the exact model, SoC, RAM, Android version, GPU/driver, free storage, and thermal state for every run.

## Required test cases

| ID | Test | Required result |
|---|---|---|
| AND-001 | Cold launch | App opens without crash; first interactive screen appears within recorded target |
| AND-002 | Background/resume | Project state remains intact |
| AND-003 | Create project | Valid project folder and main scene are created |
| AND-004 | Save/reopen | Project survives force-stop and relaunch |
| AND-005 | GLB import | Geometry, materials, textures, skeletons, and animations are checked |
| AND-006 | Viewport gestures | Orbit, pan, zoom, select, and transform are responsive |
| AND-007 | Run project | Sample runs on the same device |
| AND-008 | Export Android | Exported APK installs and launches |
| AND-009 | Thermal soak | No uncontrolled memory growth or persistent UI lockup |
| AND-010 | Low storage | Clear error; no partial corruption of existing projects |

## Measurements

Capture:
- Cold/warm launch time.
- Project open/save time.
- Asset import time and output size.
- Peak and steady-state memory.
- Viewport frame-time percentiles.
- CPU/GPU utilization where available.
- Thermal throttling and battery impact.
- Crash logs and recovery behavior.

## Current status

No real-device NEXUS test has passed yet. The mobile shell is source code only until it is imported and run with the pinned Godot editor on actual Android hardware.
