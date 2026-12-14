# 3D Survival Game

An Android-first 3D survival prototype built with Godot 4.

## Current gameplay slice

- Procedurally placed low-poly forest trees, rocks and collectible resources.
- Third-person follow camera.
- Touchscreen virtual joystick and sprint button.
- Keyboard movement fallback for desktop testing.
- Basic survival needs: health, hunger and thirst.
- Automatic pickup of wood and berries.
- Player methods for consuming berries and restoring thirst; dedicated UI actions are planned next.

## Controls

- Mobile: drag the virtual joystick to move; hold SPRINT to move faster.
- Desktop: use arrow keys / UI direction actions.
- Walk near glowing pickups to collect them.

## Verification status

This is the first gameplay slice, not a finished game. It uses generated primitive meshes as placeholders. The project has not yet been opened in a Godot runtime in this workflow, so runtime parsing, touch behavior, and Android export still need verification on the target Godot version/device.

## Planned next milestones

1. Add a proper character model and animation controller.
2. Add water sources, eating UI, crafting and inventory.
3. Add day/night cycle, weather and wildlife.
4. Add save/load and world progression.
5. Replace placeholder meshes with optimized Blender GLB assets.
6. Run Godot headless checks and Android device performance tests.

## Blender assets

Export static props as GLB/glTF without a rig. Animated characters need a skeleton/armature and animation clips (or another animation approach). Keep imported assets lightweight and test materials and scale in Godot.
