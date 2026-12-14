# 3D Survival Game

An Android-first Godot 4 survival-game prototype.

## Current playable loop

1. Explore a procedurally generated forest clearing.
2. Move with the on-screen virtual joystick; hold SPRINT to move faster.
3. Walk close to glowing pickups to collect wood, stone, berries and water.
4. Use EAT and DRINK to manage hunger and thirst.
5. Gather 5 wood and 3 stone, then craft a campfire.
6. Keep supplies available: hunger or thirst reaching zero causes health loss.
7. If health reaches zero, the game-over screen appears and PLAY AGAIN restarts the run.

## Included systems

- Third-person player controller with a temporary capsule placeholder.
- Portrait-oriented 720x1280 viewport and touch controls.
- Procedural low-poly forest, trees, rocks and collectible resources.
- Health, hunger, thirst and resource inventory.
- Campfire crafting with resource requirements and feedback.
- Day/night lighting and in-game clock.
- Save/load for player stats, inventory, position and day-cycle time.
- Game-over and replay flow.
- Movement-state signal (idle, walk, sprint) prepared for Mixamo animation integration.

## Controls

- Mobile: drag the virtual joystick to move.
- Hold SPRINT to move faster.
- EAT and DRINK consume collected supplies.
- CRAFT FIRE spends 5 wood and 3 stone.
- SAVE GAME / LOAD GAME store and restore the player state.

## Character integration

The capsule is temporary. A Mixamo FBX character and animation clips can replace it later. The player script emits movement_state_changed with idle, walk and sprint states for an AnimationTree/controller to use.

## Godot 4.8 Android Editor setup

1. Open this repository folder in Godot 4.8 Android Editor using the project manager's Import option.
2. Let Godot complete the first import scan before opening the main scene.
3. Open `scenes/main.tscn` and press the Play button to run the project.
4. Use the left virtual joystick to move. The action buttons are stacked on the lower-right side to reduce overlap on portrait screens.
5. If the Android Editor reports a script/parser error, capture the complete error message and the file/line number before changing code.

The project intentionally uses built-in Godot nodes and GDScript. Do not add Terrain3D or another native GDExtension until a build specifically compatible with Godot 4.8 and Android is available.

## Verification status

The project files have been updated in GitHub, but this environment does not have the Godot runtime installed. Therefore the project has **not yet been run or verified** in Godot. Open it in the Godot 4 editor, import the project, and run the main scene to check parsing, UI placement, touch behavior and physics. Android export also remains to be configured and tested.

## Mobile performance direction

The project uses the Compatibility renderer and simple procedural meshes as a low-end mobile starting point. Final performance depends on the imported character, textures, device settings and runtime testing.
