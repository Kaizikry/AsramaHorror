# Installed gameplay source

These files are copies of the scripts installed in the Studio test place. This directory is not a complete place backup and is not an automatic sync setup.

| File | Studio location |
| --- | --- |
| `ReplicatedStorage/AsramaMovement/Config.luau` | `ReplicatedStorage.AsramaMovement.Config` (ModuleScript) |
| `ReplicatedStorage/AsramaMovement/StaminaState.luau` | `ReplicatedStorage.AsramaMovement.StaminaState` (ModuleScript) |
| `ServerScriptService/AsramaSprint.server.luau` | `ServerScriptService.AsramaSprint` (Script) |
| `StarterPlayerScripts/AsramaSprint.client.luau` | `StarterPlayer.StarterPlayerScripts.AsramaSprint` (LocalScript) |

The folder `ReplicatedStorage.AsramaMovement` also contains the `SprintRequest` RemoteEvent.

Before installing these scripts into another place, enable **Character Controller Library** in **Avatar > Settings > Movement > Abilities** and leave Running enabled. Jumping was disabled in the current place, consistent with the agreed movement scope. These Avatar Settings apply across the experience; copying scripts alone does not reproduce them.

Sprint uses the CCL ControllerManager's BaseMoveSpeed, the Input Action System and a server-owned stamina state. The installed AvatarAbilities library does not expose the newer custom-ability registration helpers described in current documentation, so this checkpoint uses the documented controller property directly. It does not write Humanoid.WalkSpeed or add a custom camera.

Provisional tuning lives in Config: walk 16, sprint 24 studs/second; 100 stamina; six seconds of continuous moving sprint; one-second recovery delay; 20 stamina/second recovery; exhausted sprint becomes available again at 25 stamina after input is released and pressed again. Standing still does not drain stamina, and walking can recover it. These are test values, not final balance.

The server accepts only a boolean sprint request, limits start-request frequency and always permits stop requests. Stamina resets on respawn. Workspace AuthorityMode remains Automatic; this prototype is not a complete movement anti-cheat system.

`tests/sprint_state.spec.luau` is a developer check to execute in Studio after the modules exist. It is not a runtime game script. Real device comfort and multiplayer behavior still need playtests.

