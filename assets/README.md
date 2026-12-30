# Assets

Large binary packs are **not** committed (keep the git clone small). Fetch them once locally.

```
assets/
  README.md
  CREDITS.md         ← list packs actually on disk
  manifest.json      ← approved free sources
  catalog.json
  cc0/               ← created by fetch script
    buildings/       ← Kenney City Kits (GLB)
    vehicles/        ← Kenney Car Kit (GLB)
    environment/     ← Kenney City Kit Roads (GLB)
    props/           ← Kenney Nature Kit (GLB)
    characters/
    textures/
  generated/         ← TRELLIS / custom outputs
```

## Quick start

```bash
# from repo root
chmod +x tools/fetch_cc0_assets.sh
./tools/fetch_cc0_assets.sh --kenney-only
```

This pulls **CC0 Kenney** packs via OpenGameArt mirrors (stable direct zip links):

| Pack | Folder | Use |
|------|--------|-----|
| City Kit Commercial | `cc0/buildings` | street / commercial blocks |
| City Kit Suburban | `cc0/buildings` | low-rise housing |
| City Kit Industrial | `cc0/buildings` | docks / industrial edge |
| City Kit Roads | `cc0/environment` | road tiles, sidewalks |
| Car Kit | `cc0/vehicles` | traffic + player sedans |
| Nature Kit | `cc0/props` | trees, rocks, ground props |

Godot project links them as `godot/assets/cc0` → `../../assets/cc0`.

`AssetContinuum` indexes every `.glb` at boot and upgrades procedural boxes when a matching stem exists.

## Engine expectation

- Format: **glTF 2.0 / GLB**
- License: **CC0 only** for third-party art
- Official Kenney pages (browser download): https://kenney.nl/assets
