# Installed gameplay source

These files are copies of the scripts installed in the Studio test place. This directory is not a complete place backup and is not an automatic sync setup.

| File | Studio location |
| --- | --- |
| `ReplicatedStorage/AsramaMovement/Config.luau` | `ReplicatedStorage.AsramaMovement.Config` (ModuleScript) |
| `ReplicatedStorage/AsramaMovement/StaminaState.luau` | `ReplicatedStorage.AsramaMovement.StaminaState` (ModuleScript) |
| `ReplicatedStorage/AsramaMovement/Headroom.luau` | `ReplicatedStorage.AsramaMovement.Headroom` (ModuleScript) |
| `ServerScriptService/AsramaSprint.server.luau` | `ServerScriptService.AsramaSprint` (Script) |
| `StarterPlayerScripts/AsramaSprint.client.luau` | `StarterPlayer.StarterPlayerScripts.AsramaSprint` (LocalScript) |

The folder `ReplicatedStorage.AsramaMovement` also contains the `SprintRequest` and `CrouchRequest` RemoteEvents.

Before installing these scripts into another place, enable the **AvatarAbilities Character Controller Library** beta in **File > Beta Features** and restart Studio. Also enable **Character Controller Library** in **Avatar > Settings > Movement > Abilities**, leaving Running enabled. The experience's Jumping option is disabled. The movement script removes the unused built-in sprint, jump and object manipulation abilities from each character so they do not conflict with the prototype or advertise unimplemented actions. Avatar Settings apply across the experience; copying scripts alone does not reproduce them or the local beta setting.

Sprint uses the CCL ControllerManager's BaseMoveSpeed, the Input Action System and a server-owned stamina state. With the beta active, native Crouching handles the character's body pose, ground offset, speed factor, toggle and ceiling continuation. No legacy rig joints or Humanoid.WalkSpeed are edited. The first-person camera remains Roblox's camera; a small smoothed CameraOffset accompanies stance changes without periodic bob or FOV effects.

Press Ctrl (or gamepad B) to toggle crouch; touch uses the Crouch/Stand button. Crouch speed is 8 studs/second and costs no stamina. Sprint attempts stand up only after a shared collidable-volume headroom check succeeds and the native stance actually ends. The client reports native stance changes to the server so sprint cannot drain stamina or boost base speed during crouch. MoveSpeed is the controller's base speed; native crouch applies its 0.5 speed factor to that value.

The current CCL exposes its documented third input slot as `AbilityAction3`. The client attaches public InputBindings to that action for touch and a scripted stand request; it does not require or patch PlayerModule internals. Recheck the slot name and the observed `CrouchingToggleIntent` state if updating Roblox's controller library. Input-device hint changes do not cancel held sprint; focus loss, menu/text entry and release still do.

Provisional crouch tuning is in Config: height-offset percentage 0.35, extra camera offset -0.25 studs and camera transition time 0.16 seconds. A lower stance was rejected after movement testing showed floor contact. Both low-cover blocks are now 3.5 studs tall with their tops at Y=4.5, matching the tested character's crouched head while allowing standing sightlines. Other avatar proportions still require testing.

Provisional tuning lives in Config: walk 16, sprint 24 studs/second; 100 stamina; six seconds of continuous moving sprint; one-second recovery delay; 20 stamina/second recovery; exhausted sprint becomes available again at 25 stamina after input is released and pressed again. Standing still does not drain stamina, and walking can recover it. These are test values, not final balance.

The server accepts only a boolean sprint request, limits start-request frequency and always permits stop requests. Stamina resets on respawn. Workspace AuthorityMode remains Automatic; this prototype is not a complete movement anti-cheat system.

`tests/sprint_state.spec.luau` and `tests/crouch_headroom.spec.luau` are developer checks to execute in Studio after the modules exist. They are not runtime game scripts. Real device comfort, varied avatar sizes and multiplayer behavior still need playtests.

