# Voxel Tools evaluation

Repository: https://github.com/Zylann/godot_voxel
Documentation: https://voxel-tools.readthedocs.io/en/latest/
Releases: https://github.com/Zylann/godot_voxel/releases

## What it provides

Voxel Tools is a Godot 4 C++ module/GDExtension for volumetric terrain. Unlike a heightmap terrain, voxel terrain can represent overhangs, caves, tunnels, and terrain that can be edited or destroyed at runtime. It supports chunked mesh generation, streamed/infinite terrain, smooth terrain with Transvoxel LOD, blocky terrain, physics integration, custom voxel generators, and surface decoration/instancing.

## Potential use in this survival game

- Caves and underground passages
- Cliffs, overhangs, and rock formations
- Diggable or destructible terrain
- Procedurally generated terrain chunks
- Trees, rocks, and other surface decoration

## Android and Godot compatibility

The project has two editions:

1. **Module:** a custom Godot build with Voxel Tools integrated. This has historically been the primary edition.
2. **GDExtension:** a plugin for official Godot builds. The documentation describes it as newer and less tested than the module edition.

The GDExtension documentation lists Android arm64 and Android x86_64 binaries among its supported targets. Its current release listings show Voxel Tools GDExtension 1.7 for Godot 4.5+, while newer module releases are tied to custom Godot builds. Confirm the exact release assets and compatibility before selecting one.

References:
- Installation/edition differences: https://voxel-tools.readthedocs.io/en/latest/getting_the_module/
- Releases: https://github.com/Zylann/godot_voxel/releases

## Relationship to Terrain3D

Voxel Tools and Terrain3D solve different terrain problems:

- **Terrain3D:** heightmap-style landscape; well suited to broad outdoor terrain such as hills and valleys.
- **Voxel Tools:** volumetric terrain; supports caves, tunnels, overhangs, and editable/destructible ground.

For this survival game, Voxel Tools is the stronger candidate if caves, mining, digging, or destructible terrain are core mechanics. Terrain3D is a simpler fit if the world is mostly a conventional outdoor landscape. Avoid integrating both until there is a clear design need; using both adds plugin, memory, and performance complexity.

## Mobile performance considerations

Voxel terrain generation and chunk streaming can be CPU- and memory-intensive. On Android, start with small view distances, conservative chunk sizes, limited concurrent generation, simple materials, and measured LOD settings. Profile on the actual target phone; do not assume desktop performance translates to mobile.

## Current project status

Voxel Tools has been researched but is **not installed** in the starter project. No plugin binaries, voxel scenes, or terrain assets have been added.

Before integration, decide:
1. Exact Godot 4 version.
2. Whether the game needs caves/digging/destruction or only a heightmap landscape.
3. The matching Voxel Tools release and Android arm64 binary.
4. Whether the renderer and target phone can sustain the chosen terrain settings.
