# Asset credits

Only list files **actually present** under `assets/cc0/` or `assets/generated/`.

| Pack | Author | License | Source |
|------|--------|---------|--------|
| City Kit Commercial / Suburban / Industrial | Kenney | CC0 | kenney.nl (OGA mirrors) |
| City Kit Roads | Kenney | CC0 | kenney.nl |
| Car Kit | Kenney | CC0 | kenney.nl |
| Nature Kit | Kenney | CC0 | kenney.nl |
| Mini Characters 2.0 | Kenney | CC0 | kenney.nl / OpenGameArt |

```bash
./tools/fetch_cc0_assets.sh --kenney-only
# includes mini-characters when script is updated; or:
curl -fL -o assets/.cache/cc0/mini-characters.zip \
  "https://opengameart.org/sites/default/files/kenney_mini-characters_2.0.zip"
# extract Models/GLB format/character-*.glb → assets/cc0/characters/
```
