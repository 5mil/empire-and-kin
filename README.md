# Empire & Kin

**NYC mob life** — street-level open-world crime slice.

| Track | Status | Repo / folder |
|-------|--------|----------------|
| **Native (Godot 4)** | **Active production path** → PC + Android | `godot/` (this repo) |
| **Web (browser)** | Playable vertical slice 0.7.0 | [5mil/Emp](https://github.com/5mil/Emp) |
| Zig prototype | Frozen (Phase 5 physics) | branch `BETA` |

## Native path (Godot 4) — start here

```bash
git clone https://github.com/5mil/empire-and-kin.git
cd empire-and-kin/godot
# Open this folder in Godot 4.3+ (Forward+) → F5
```

**Version:** `0.3.0-godot`

**Camera contract:** street-level third-person (SpringArm), not elevated god-cam.

| Key | Action |
|-----|--------|
| WASD | Move / drive |
| Mouse | Look |
| Shift | Sprint / handbrake (in car) |
| E | Interact / enter·exit vehicle / start job |
| F5 / F9 | Save / Load |
| Esc | Release / capture mouse |

Touch controls appear automatically on mobile / touchscreen.

See [`godot/README.md`](godot/README.md) and [`godot/docs/NATIVE_ROADMAP.md`](godot/docs/NATIVE_ROADMAP.md).

### Export targets

Starter presets in `godot/export_presets.cfg`:

- Windows Desktop
- Linux
- Android (arm64)

Install Godot export templates, then Project → Export.

## Web companion

The full browser vertical slice (Hell’s Kitchen, jobs, empire panel, cops, vehicle physics, weather) lives in **[5mil/Emp](https://github.com/5mil/Emp)** at version **0.7.0**. Use it to play and experiment; port stable systems into this Godot project for native builds.

## Zig prototype (archive)

```bash
git checkout BETA
# docs/BETA_FREEZE.md — build notes
```

## License / assets

CC0 / public-domain art only for shipped content. MIT for code (see LICENSE).
