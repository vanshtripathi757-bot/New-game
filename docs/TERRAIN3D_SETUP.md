# Terrain3D integration notes

Terrain3D repository: https://github.com/TokisanGames/Terrain3D

Terrain3D is a Godot 4 GDExtension written in C++. It is not a pure GDScript addon. A working installation needs:

1. The Terrain3D addon files.
2. A compiled native library for the exact operating system and CPU architecture.
3. A library build compatible with the project's Godot version and GDExtension API.
4. The extension descriptor and plugin configuration in the expected addon location.

## Before enabling it

- Confirm the exact Godot 4.x version used to export the game.
- Select a Terrain3D release/build that explicitly supports that Godot version.
- For Android, verify that the release includes a compatible Android native library for the target ABI. A desktop library will not work on Android.
- Keep the simple placeholder ground scene available until the extension loads successfully.

## Planned integration

The initial scene intentionally uses a PlaneMesh placeholder. Once the matching Terrain3D binaries and addon files are available, replace the placeholder ground with a Terrain3D node, configure its material and textures, then test editor loading and Android export separately.

Official documentation: https://terrain3d.readthedocs.io/en/stable/docs/installation.html
