# Jolt Physics in this Godot project

Upstream library: https://github.com/jrouwe/JoltPhysics

Jolt is a multi-core-friendly rigid-body physics and collision-detection library. Its feature set includes rigid bodies, common primitive and mesh shapes, height-field terrain, constraints/joints, sensors, character simulation, vehicles, and soft bodies. The upstream project is C++17 and is distributed under the MIT license.

## Recommended integration path

For this project, use the Jolt physics module already integrated into Godot rather than embedding the standalone C++ library directly.

- Jolt was added as a built-in 3D physics option in Godot 4.4.
- In Godot 4.6 documentation, new projects use Jolt by default.
- To select it manually, open Project Settings > Physics > 3D > Physics Engine, choose **Jolt Physics**, then save and restart the editor.
- The built-in module has some differences from Godot Physics, especially around joint properties and a few specialized interactions. Review the documentation before relying on those features.

Official Godot documentation: https://docs.godotengine.org/en/4.6/tutorials/physics/using_jolt_physics.html

## Android considerations

The upstream Jolt library lists Android ARM64 and ARM32 among its supported platforms. That does not mean the standalone library can simply be copied into a Godot project: native builds must match the engine integration and target ABI. Using Godot's built-in module avoids adding a separate Jolt native library to this starter project.

## Project decision

Do not add the raw Jolt source tree or a second physics extension at this stage. First confirm the exact Godot version used for export, then enable and test the built-in Jolt backend. Keep gameplay code on Godot's standard physics nodes (such as CharacterBody3D, StaticBody3D, and RigidBody3D) so the project remains maintainable.

## Planned tests

1. Player movement and floor collision.
2. Rigid-body objects settling and colliding.
3. Collision behavior on uneven terrain / height fields after Terrain3D integration.
4. Physics performance on the target Android device.
