# Effekseer VFX integration

Upstream editor/runtime: https://github.com/effekseer/Effekseer
Godot 4 integration: https://github.com/effekseer/EffekseerForGodot4

Effekseer is a particle-effect authoring tool and runtime. It can be used to create stylized effects and play them in Godot through the EffekseerForGodot4 plugin.

## Potential use in this survival game

- Campfire sparks and smoke
- Dust and footstep effects
- Rain splashes and environmental particles
- Magical / mystery atmosphere effects
- Item pickup and crafting feedback
- Small ambient effects such as fireflies

Use effects sparingly and profile on the target Android device. Large particle counts, overdraw, transparency, and expensive materials can reduce frame rate and battery life.

## Godot integration

Use the dedicated Godot 4 plugin, not the Godot 3 plugin:
https://github.com/effekseer/EffekseerForGodot4

The plugin documentation describes installing the prebuilt plugin's `addons` directory, enabling it in Project Settings > Plugins, importing `.efkefc` effect resources, and placing an `EffekseerEmitter` in a 3D scene.

Official usage guide:
https://effekseer.github.io/Help_Godot/v4/en/how-to-use.html

## Android and compatibility checks

The plugin repository documents Android native builds using Python, SCons, and the Android NDK. This means Android support requires the correct native plugin binaries; copying only GDScript or the editor project is not sufficient.

Before adding the plugin to this game:

1. Choose the exact Godot 4.x version.
2. Select a released EffekseerForGodot4 plugin version compatible with that Godot version. Do not use the upstream Effekseer `master` branch as a production dependency.
3. Confirm that the plugin release includes Android binaries for the game's target ABI (normally arm64-v8a).
4. Confirm rendering backend compatibility with the project's renderer.
5. Test import, playback, pause/resume, scene changes, and Android export on-device.

## Current project status

Effekseer is **researched but not installed** in this starter repository. No native binaries or effect assets have been added because the exact Godot version, plugin release, Android ABI, and renderer compatibility have not yet been confirmed.

The project currently uses Godot's GL Compatibility renderer as a conservative starter setting. Revisit this setting only after checking the chosen plugin release and testing the target device.

## References

- Effekseer main project: https://github.com/effekseer/Effekseer
- Godot 4 plugin: https://github.com/effekseer/EffekseerForGodot4
- Plugin usage: https://effekseer.github.io/Help_Godot/v4/en/how-to-use.html
- Plugin releases: https://github.com/effekseer/EffekseerForGodot4/releases
