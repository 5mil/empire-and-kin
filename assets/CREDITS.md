# Asset credits

Only list files **actually present** under `assets/cc0/` or `assets/generated/` (or shipped in a build).

| File / pack | Author | License | Source URL |
|-------------|--------|---------|------------|
| City Kit (Commercial) 2.1 — buildings `building-*.glb`, skyscrapers, details | Kenney | CC0 | https://kenney.nl/assets/city-kit-commercial (mirror: OpenGameArt) |
| City Kit (Suburban) 2.0 — suburban houses / lots | Kenney | CC0 | https://kenney.nl/assets/city-kit-suburban |
| City Kit (Industrial) 2.0 — factories, tanks, solar/wind | Kenney | CC0 | https://kenney.nl/assets/city-kit-industrial |
| City Kit (Roads) 2.2 — road tiles, sidewalks, crossings | Kenney | CC0 | https://kenney.nl/assets/city-kit-roads |
| Car Kit 3.1 — sedans, trucks, emergency, debris | Kenney | CC0 | https://kenney.nl/assets/car-kit |
| Nature Kit 2.1 — trees, rocks, ground | Kenney | CC0 | https://kenney.nl/assets/nature-kit |

CC0 does not require attribution; we still record provenance for the team.

Fetch locally (binaries not in git):

```bash
./tools/fetch_cc0_assets.sh --kenney-only
```

Godot sees them via `godot/assets/cc0` → `../../assets/cc0`.
