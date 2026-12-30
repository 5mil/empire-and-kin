# Stable Kenney pack URLs

`kenney.nl` media hashes change; **OpenGameArt** hosts the same CC0 zips with stable paths.

Used by `tools/fetch_cc0_assets.sh` (update the script’s `KENNEY_JOBS` array to match this list if CDN fails).

| Pack | Target folder | Zip |
|------|---------------|-----|
| City Kit Commercial 2.1 | `assets/cc0/buildings` | https://opengameart.org/sites/default/files/kenney_city-kit-commercial_2.1.zip |
| City Kit Suburban 2.0 | `assets/cc0/buildings` | https://opengameart.org/sites/default/files/kenney_city-kit-suburban_2.0.zip |
| City Kit Industrial 2.0 | `assets/cc0/buildings` | https://opengameart.org/sites/default/files/kenney_city-kit-industrial_2.0.zip |
| City Kit Roads 2.2 | `assets/cc0/environment` | https://opengameart.org/sites/default/files/kenney_city-kit-roads_2.2.zip |
| Car Kit 3.1 | `assets/cc0/vehicles` | https://opengameart.org/sites/default/files/kenney_car-kit_3.1.zip |
| Nature Kit 2.1 | `assets/cc0/props` | https://opengameart.org/sites/default/files/Nature%20Kit%20%282.1%29.zip |

Official pages (browser / donate flow): https://kenney.nl/assets

```bash
./tools/fetch_cc0_assets.sh --kenney-only
# or curl the zips above into assets/.cache/cc0/ and unzip Models/GLB*/*.glb
```
