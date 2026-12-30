# Native Path Roadmap — Godot 4

**Status:** Active production path for PC + Android.  
**Web companion:** https://github.com/5mil/Emp (0.7.0 browser vertical slice)

The browser build proves the full loop. This Godot project is the path to native Windows / Linux / macOS / Android (and later consoles if warranted).

## Why Godot

- True native performance and input
- Built-in physics, animation, navigation, lighting
- One project → desktop + mobile export
- Matches original camera contract (street-level SpringArm third-person)
- Asset pipeline for CC0 / TRELLIS GLBs already sketched in `AssetContinuum`

## Version targets

| Version | Goal |
|---------|------|
| **0.3.0-godot** (now) | Clear native identity, export presets, Hell’s Kitchen block, parity docs |
| **0.4** | Mesh city pieces + real car/ped kits (CC0), denser street life |
| **0.5** | Raycast / VehicleBody3D tuning, full empire UI parity with web 0.7 |
| **0.6** | Streaming / larger map, save polish, audio pass |
| **0.7–1.0** | Steam/itch packaging, Android store build, visual bar from REAL_GAME_ROADMAP |

## Immediate work (0.3 → 0.4)

1. Export presets: Windows desktop, Linux, Android debug
2. Hell’s Kitchen block fidelity (roads, footprints, props) using procedural + first CC0 meshes
3. Vehicle enter/exit + handbrake feel matching web
4. Empire panel + HUD parity (collect / bribe / upgrade / loan / payday)
5. Touch controls verified on Android export
6. Drop first Kenney / Quaternius GLBs under `godot/assets/cc0/`

## Dual-track rule

- **Emp (web)** — ship playable demos fast, experiment with systems
- **empire-and-kin (Godot)** — production native builds
- Shared design: same balance numbers, same interact catalog, same district IDs, same save concept
- When a system stabilizes on web, port the logic here (not the Three.js rendering)

## Open & run

```bash
# Godot 4.3+ (Forward+)
godot --path godot/
# or open godot/ in the editor → F5
```

## Export (after presets)

```bash
godot --path godot/ --export-release "Windows Desktop" build/EmpireAndKin.exe
godot --path godot/ --export-release "Linux" build/EmpireAndKin.x86_64
godot --path godot/ --export-debug "Android" build/EmpireAndKin.apk
```

## Asset policy

CC0 / public-domain only. See repo root `assets/` and Emp `docs/ART_SOURCES.md`.
