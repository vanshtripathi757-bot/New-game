# 3D Survival Game

An Android-first 3D survival prototype built with Godot 4.

## Implemented gameplay systems

- Procedurally placed low-poly forest, rocks and collectible resources.
- Third-person camera attached to the player.
- Touchscreen virtual joystick and sprint button.
- Keyboard movement fallback for desktop testing.
- Health, hunger and thirst survival stats.
- Automatic pickup of wood, stone, berries and water.
- EAT and DRINK buttons consume supplies to restore hunger and thirst.
- Crafting: spend 5 wood and 3 stone to place a campfire near the player.
- Day/night cycle with changing sky color, ambient light and sun intensity.
- Movement-state signal (idle, walk, sprint) prepared for the future Mixamo animation controller.
- Local save/load for player stats, inventory, position and day-cycle time.

## Controls

- Mobile: drag the virtual joystick to move; hold SPRINT to move faster.
- Desktop: use arrow keys / UI direction actions.
- Walk near glowing pickups to collect them.
- Gather 5 wood and 3 stone, then press CRAFT FIRE.

## Character integration

The current capsule is a temporary placeholder. The project is prepared to receive a Mixamo FBX character and animation clips later. The player script emits movement_state_changed with idle, walk, and sprint states so an AnimationTree can be connected when the character files are available.

## Verification status

This is a developing prototype, not a finished game. The scripts and scenes have not yet been run in the Godot editor/runtime in this workflow. Runtime parsing, touch layout, gameplay balancing, FBX import and Android export still need verification on the target Godot version/device.

## Mobile performance direction

- Keep environment meshes and materials simple until final art assets are added.
- Prefer baked/static lighting where possible and keep real-time shadow usage limited on lower-end devices.
- Use optimized GLB props and modest texture sizes for final assets.
