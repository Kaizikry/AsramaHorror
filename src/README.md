# Installed gameplay source

These files are copies of the scripts installed in the Studio test place. This directory is not a complete place backup and is not an automatic sync setup.

| File | Studio location |
| --- | --- |
| `ReplicatedStorage/AsramaMovement/Config.luau` | `ReplicatedStorage.AsramaMovement.Config` (ModuleScript) |
| `ReplicatedStorage/AsramaMovement/StaminaState.luau` | `ReplicatedStorage.AsramaMovement.StaminaState` (ModuleScript) |
| `ReplicatedStorage/AsramaMovement/Headroom.luau` | `ReplicatedStorage.AsramaMovement.Headroom` (ModuleScript) |
| `ServerScriptService/AsramaSprint.server.luau` | `ServerScriptService.AsramaSprint` (Script) |
| `StarterPlayerScripts/AsramaSprint.client.luau` | `StarterPlayer.StarterPlayerScripts.AsramaSprint` (LocalScript) |
| `ReplicatedStorage/AsramaFlashlight/Config.luau` | `ReplicatedStorage.AsramaFlashlight.Config` (ModuleScript) |
| `ReplicatedStorage/AsramaFlashlight/Protocol.luau` | `ReplicatedStorage.AsramaFlashlight.Protocol` (ModuleScript) |
| `ServerScriptService/AsramaFlashlight.server.luau` | `ServerScriptService.AsramaFlashlight` (Script) |
| `StarterPlayerScripts/AsramaFlashlight.client.luau` | `StarterPlayer.StarterPlayerScripts.AsramaFlashlight` (LocalScript) |
| `ServerScriptService/Services/GateKeyService.luau` | `ServerScriptService.Services.GateKeyService` (ModuleScript) |
| `ServerScriptService/AsramaGateKey.server.luau` | `ServerScriptService.AsramaGateKey` (Script) |
| `StarterPlayerScripts/AsramaObjectives.client.luau` | `StarterPlayer.StarterPlayerScripts.AsramaObjectives` (LocalScript) |
| `ServerScriptService/Services/ObjectiveInteraction.luau` | `ServerScriptService.Services.ObjectiveInteraction` (ModuleScript) |
| `ServerScriptService/Services/PrepCodeService.luau` | `ServerScriptService.Services.PrepCodeService` (ModuleScript) |
| `ServerScriptService/AsramaPrepCode.server.luau` | `ServerScriptService.AsramaPrepCode` (Script) |

The folder `ReplicatedStorage.AsramaMovement` also contains the `SprintRequest` and `CrouchRequest` RemoteEvents.

Before installing these scripts into another place, enable the **AvatarAbilities Character Controller Library** beta in **File > Beta Features** and restart Studio. Also enable **Character Controller Library** in **Avatar > Settings > Movement > Abilities**, leaving Running enabled. The experience's Jumping option is disabled. The movement script removes the unused built-in sprint, jump and object manipulation abilities from each character so they do not conflict with the prototype or advertise unimplemented actions. Avatar Settings apply across the experience; copying scripts alone does not reproduce them or the local beta setting.

Sprint uses the CCL ControllerManager's BaseMoveSpeed, the Input Action System and a server-owned stamina state. With the beta active, native Crouching handles the character's body pose, ground offset, speed factor, toggle and ceiling continuation. No legacy rig joints or Humanoid.WalkSpeed are edited. The first-person camera remains Roblox's camera; a small smoothed CameraOffset accompanies stance changes without periodic bob or FOV effects.

Press Ctrl (or gamepad B) to toggle crouch; touch uses the Crouch/Stand button. Crouch speed is 8 studs/second and costs no stamina. Sprint attempts stand up only after a shared collidable-volume headroom check succeeds and the native stance actually ends. The client reports native stance changes to the server so sprint cannot drain stamina or boost base speed during crouch. MoveSpeed is the controller's base speed; native crouch applies its 0.5 speed factor to that value.

The current CCL exposes its documented third input slot as `AbilityAction3`. The client attaches public InputBindings to that action for touch and a scripted stand request; it does not require or patch PlayerModule internals. Recheck the slot name and the observed `CrouchingToggleIntent` state if updating Roblox's controller library. Input-device hint changes do not cancel held sprint; focus loss, menu/text entry and release still do.

Provisional crouch tuning is in Config: height-offset percentage 0.35, extra camera offset -0.25 studs and camera transition time 0.16 seconds. A lower stance was rejected after movement testing showed floor contact. Both low-cover blocks are now 3.5 studs tall with their tops at Y=4.5, matching the tested character's crouched head while allowing standing sightlines. Other avatar proportions still require testing.

Provisional tuning lives in Config: walk 16, sprint 24 studs/second; 100 stamina; six seconds of continuous moving sprint; one-second recovery delay; 20 stamina/second recovery; exhausted sprint becomes available again at 25 stamina after input is released and pressed again. Standing still does not drain stamina, and walking can recover it. These are test values, not final balance.

The server accepts only a boolean sprint request, limits start-request frequency and always permits stop requests. Stamina resets on respawn. Workspace AuthorityMode remains Automatic; this prototype is not a complete movement anti-cheat system.

`tests/sprint_state.spec.luau` and `tests/crouch_headroom.spec.luau` are developer checks to execute in Studio after the modules exist. They are not runtime game scripts. Real device comfort, varied avatar sizes and multiplayer behavior still need playtests.

The folder `ReplicatedStorage.AsramaFlashlight` also contains the `SetState` RemoteEvent. Flashlight starts on each life; F, gamepad R1 or the touch LIGHT button toggles it. There is no battery, drain or automatic timeout. The Input Action System respects menu/text entry, and PreferredInput chooses hints/buttons. The local camera beam follows the current view without changing the camera, including crouching. A separate replicated head attachment makes the beam visible to teammates; its brightness is suppressed only for its owner to avoid doubling their light.

The server validates boolean state and finite unit aim, rate-limits aim updates, and derives origin from the server character's head. It never accepts a client light position, range or brightness. Death turns the beam off; respawn creates a fresh beam and reuses one local source/UI. Config holds provisional brightness 4, range 45, angle 65 and shadows enabled, with aim sent at 10 Hz. No Wan detection or flashlight alert behavior is connected. The saved greybox now uses a first night-lighting pass; final art and device calibration remain later work.

`tests/flashlight_protocol.spec.luau` checks malformed state/direction rejection and valid direction normalization. One-client play verified keyboard/button toggles, server light state, vertical camera alignment, invalid request rejection and clean respawn. Small landscape-phone layout was previewed, but real phone comfort and a second player's view of the beam still require testing.

Night lighting uses saved Studio properties and ten static fixtures in `Workspace.GB_NightLighting`, with no runtime lighting script. The one-time Edit command is `studio/setup_night_lighting.luau`; it refuses to run over existing night fixtures. `studio/night_lighting_before.json` records the properties changed from the inspected daytime setup (Color3 values are normalized RGB triples). To revert the pass, restore those properties and remove only GB_NightLighting. This snapshot is not a place backup. Keep the existing Sky and Soft lighting style; the static midnight time does not advance automatically. Recheck brightness and shadows when roofs, final materials, Wan or the target phone are introduced.

Shared gate-key pickup uses `ReplicatedStorage.AsramaObjectives`, a Folder with server-owned boolean attribute `HasGateKey` (initially false). No extra RemoteEvent is required: the native ProximityPrompt invokes the server service. Create the folder and run `studio/add_shared_gate_key.luau` in Edit before installing the scripts. This adds `Workspace.GB_WardenKey`: a desk, hook, label, KeyVisual model and Interact part with CollectPrompt. It also archives the inspected legacy personal-colour HUDClient in ServerStorage.GreyboxArchive; the existing legacy services remain untouched. The new status displays the single shared key instead of five personal key slots.

E/gamepad X or a phone prompt tap takes the key for the whole server. The server checks enabled/collected state, player membership, living character, an eight-stud fixed distance limit (seven-stud visible prompt plus one-stud tolerance), a clear collidable head-to-key ray and request frequency. The claim has no yield, so repeated or simultaneous requests cannot collect it twice. The server hides the key, disables the prompt and updates the world label and shared attribute. Clients read that current attribute on startup and changes, so late arrivals receive the existing status. Progress is not tied to the finder and survives character respawn or player departure within this server attempt.

`GateKeyService.Reset()` restores availability, visuals and shared status. Startup calls it; the future round controller must call it at the start of a new round. There is no round controller or gate-unlock interaction yet, and nothing persists across new servers. Capture/elimination rules will be connected when those systems exist.

`tests/gate_key_pickup.spec.luau` is a developer integration check to run in the Play server. It temporarily moves the first player, checks distance/wall rejection, valid pickup, repeated requests and reset, then restores position. Native E and phone-preview click, replicated HUD state, respawn persistence and a fresh Play reset were checked separately. Two-client/late-join/disconnect playtests and real phone comfort remain pending.

The Prep note is created by the one-time Edit command `studio/add_prep_code_note.luau`, which also creates `ServerStorage.AsramaRoundState` with server-only `GateCode` and initializes `ReplicatedStorage.AsramaObjectives.JournalCode` to the empty string. Install its service and startup Script after the key milestone. Runtime startup generates a zero-padded four-digit string, displays it on the maintenance note and leaves the journal undiscovered. The default Edit note displays dashes until Play starts.

E/gamepad X/native touch prompt records the note for everyone. The paper stays on the board, its footer acknowledges recording, and the prompt disables. The compact, always-visible shared journal sits beneath the key status and does not pause movement or alter the camera. The panels are 220 pixels wide to clear a central prompt on the small landscape-phone preview. Both objectives use ObjectiveInteraction for living-character, distance and collidable line-of-sight checks; each service retains its own rate limit and one-time claim.

PrepCodeService.GetCode reads the server-only instance attribute, rather than a mutable local module variable. This keeps real prompt callbacks, developer resets and future round/keypad callers consistent even when they use different Luau execution contexts. PrepCodeService.Reset generates the next attempt's code, updates the paper and clears only JournalCode. It does not reset key access. The future round controller must call both objective Reset methods at the start of a round; no round controller exists yet.

The journal reads current replicated state on startup, then listens for changes. Recording survives character respawn and is independent of the finder. No extra objective RemoteEvents, backpack inventory, modal journal controls or gate/keypad behavior were added. Tests: `tests/prep_code_journal.spec.luau` covers note/journal agreement, leading zeros, distance/obstruction rejection, repeated requests, both objective orders and independent reset. `tests/movement_hud.client.spec.luau` checks visible, in-bounds stamina UI and enabled sprint input during Play. Native keyboard and simulated phone prompt interactions were checked separately against server truth and paper text.

The reported disappearance of the full movement HUD has not been reproduced. Current fresh Play checks show the bar and Shift sprint at 24 studs/second with stamina drain, and the phone preview shows Sprint/Crouch. Touch buttons intentionally hide for keyboard/gamepad; the bar should remain. AsramaSprint source was unchanged by the key and journal milestones. Some fresh runs emit the platform AvatarAbilities warning "Locomotion AnimationGraph did not initialize its required parameters"; it did not prevent the tested HUD/sprint but can leave graph-driven poses unavailable. Do not claim this warning or the reported missing HUD is fixed. Investigate if it recurs before validating movement/animation broadly.
