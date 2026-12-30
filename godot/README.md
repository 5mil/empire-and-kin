# Empire & Kin — Godot 4 (Native Path)

**Active production path** for PC and Android.  
Web playable companion: [5mil/Emp](https://github.com/5mil/Emp) v0.7.0.

Systems from the Zig BETA and the web slice are ported as autoloads + street-level play. Art is still mostly procedural; mesh upgrades land via `AssetContinuum` + CC0/TRELLIS GLBs.

**Version:** `0.3.0-godot`

## Requirements

- [Godot 4.3+](https://godotengine.org/download) (Forward Plus recommended)
- Export templates (for Windows / Linux / Android builds)

## Open

```bash
git pull
# Godot → Import / Open → empire-and-kin/godot/
# F5
```

Or CLI:

```bash
godot --path .
```

## Controls

| Key | Action |
|-----|--------|
| WASD | Move / drive |
| Mouse | Look |
| Shift | Sprint / **handbrake** (in car) |
| E | Interact / enter·exit vehicle / start job |
| F5 / F9 | Save / Load |
| Esc | Release mouse |

On Android / touch devices, on-screen controls are shown automatically.

## What is already in

| System | Location |
|--------|----------|
| Balance numbers | `scripts/autoload/balance.gd` |
| Districts + map anchors | `scripts/autoload/districts.gd` |
| Cash, heat, wanted, clock, events | `scripts/autoload/game_state.gd` |
| Rackets / empire | `scripts/autoload/empire.gd` |
| Save/Load | `scripts/autoload/save_system.gd` |
| Interact catalog (~40 spots) | `interact_catalog.gd` + `interact_spot.gd` |
| Vehicle (Phase-5 style) | `scripts/vehicle.gd` |
| Player (SpringArm third-person) | `scripts/player.gd` |
| Jobs, HUD, empire panel, touch | `scenes/` + `scripts/ui/` |
| Hell's Kitchen block generator | `scripts/districts/hells_kitchen_block.gd` |

Full Zig → Godot mapping: [`docs/PORT_FROM_BETA.md`](docs/PORT_FROM_BETA.md)  
Native roadmap: [`docs/NATIVE_ROADMAP.md`](docs/NATIVE_ROADMAP.md)

## Export

Presets are defined in `export_presets.cfg`:

1. Install export templates in Godot (Editor → Manage Export Templates)
2. Project → Export
3. Choose **Windows Desktop**, **Linux**, or **Android**
4. Output goes under `../build/`

```bash
# Example CLI (templates required)
godot --path . --export-release "Windows Desktop" ../build/Windows/EmpireAndKin.exe
```

## Next (see NATIVE_ROADMAP)

1. First CC0 building / vehicle meshes under `assets/cc0/`
2. Empire UI + job parity with web 0.7
3. Denser street life + traffic
4. Android signed debug APK smoke test

## Layout

```
godot/
  project.godot
  export_presets.cfg
  scenes/main.tscn
  scenes/hud.tscn
  scenes/empire_panel.tscn
  scenes/touch_controls.tscn
  scripts/…
  assets/cc0/          # drop Kenney / Quaternius / Poly Haven here
  assets/generated/    # TRELLIS output
  docs/
```
