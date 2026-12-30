# Godot asset roots

On Unix/macOS the fetch layout is linked:

```
cc0       → ../../assets/cc0
generated → ../../assets/generated
```

If the links are missing (e.g. Windows without symlink support):

```bash
# from repo root after fetch
mkdir -p godot/assets
# copy or junction:
cp -R assets/cc0 godot/assets/cc0
# or: mklink /J godot\assets\cc0 assets\cc0
```

Then open the `godot/` project in Godot 4.3+ — `AssetContinuum` will index the GLBs.
