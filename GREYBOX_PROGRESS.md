# Greybox lesson progress

## 16 December 2026 — continuation session

- Read the handoff, first-playable plan, decision record and README.
- Live Studio discovery returned one instance with `Place is not open`.
- The Studio skill-list request also returned `Place is not open`; retry after a place opens.
- No place contents were inspected or changed. No geometry, scripts or playtest exists from this session yet.
- No local `.rbxl`/`.rbxlx` place backup was found in the workspace.

### Studio opened and inspected

- Learner confirmed sign-in and authorized using/overwriting the open project.
- Verified Edit-mode place **Asrama**, place ID `80264638023595`, universe ID `10777076477`, persisted to Roblox via Team Create.
- Save check returned `NotNeeded`: no unsaved changes. This confirms cloud save state, not a local backup or publication.
- Inspected existing `M0_TestRoom`: walls, gate and dresser, primarily between Z=-15 and Z=-45. Also inspected the baseplate and spawn. These objects were already present; this session did not create them.
- Spawn is 12×1×12 at (0, 0.5, 0); baseplate top is Y=0.
- No Studio modifications made yet. Local place backup remains pending.

Current learner checkpoint: manually insert `GB_CorridorFloor_01`, Size (12, 1, 40), Position (0, 0.5, 26), Orientation (0, 0, 0), Anchored and CanCollide enabled. This joins the spawn's positive-Z edge at matching top height and avoids the inspected test room. Creation and walking test are pending verification. Continue with a walking test after inspecting the learner's part; do not generate the complete map at once.

### First corridor floor completed

- Learner requested direct creation instead of manually inserting the part.
- Created `Workspace.GB_CorridorFloor_01`: Size (12, 1, 40), Position (0, 0.5, 26), Orientation (0, 0, 0), Anchored=true, CanCollide=true, grey SmoothPlastic.
- Independently inspected the part's properties and captured the scene: floor meets the spawn edge at the same top height. Existing test room remains present.
- Saved to Roblox successfully as place version **6**. Not published; no local place backup created.
- Next checkpoint: learner walks from the spawn pad to the far end and back, then stops the playtest. Walking/scale comfort has not yet been verified. Add corridor walls after that checkpoint.

The completed floor checkpoint supersedes the manual-insertion instructions above.

### Corridor side walls completed

- Learner confirmed walking smoothly from the spawn onto the floor and back.
- At the learner's request, added `GB_CorridorWall_West_01` and `GB_CorridorWall_East_01` in Workspace.
- Each wall is 1×12×40 studs, centered at (-6.5, 7, 26) and (6.5, 7, 26), respectively; both are anchored, collidable grey SmoothPlastic.
- Walls sit alongside the floor: 12 studs of clear passage, 12 studs tall above floor level, both ends open. These are starting dimensions to test, not locked design values.
- Verified both walls through property inspection and a scene capture. Saved to Roblox as place version **7**.
- Next checkpoint: learner walks the corridor, tries moving against each side wall to confirm collision, and reports whether the passage feels comfortable. No wall walking test or multiplayer width test has passed yet. After that, extend the corridor toward the loop in a small next lesson.

### Corridor loop built

- Learner confirmed the first corridor feels comfortable and both walls block movement correctly.
- User requested direct loop construction and use of Roblox development, fullstack development and ponytail skills. Loaded the available `roblox-game` and `ponytail` skills, and current Studio guidance. No fullstack development skill was found in the installed skill directories. Roblox skill companion workflow/template files were also absent; current official Studio documentation supplies the geometry guidance.
- Added `Workspace.GB_CorridorLoop` with 12 named, anchored, collidable parts: three floor sections, eight walls and a muted green enclosed courtyard placeholder.
- Existing corridor remains the west leg. Centerline corner positions (X,Z) are (0,0), (0,52), (60,52), (60,0). Corridors are 12 studs clear, floors top out at Y=1, and walls rise 12 studs above them. North denotes positive Z in these temporary names.
- The existing spawn pad is the southwest floor junction; it was not covered with overlapping floor geometry. Its south entrance remains open for a later branch. The old `M0_TestRoom` remains outside the loop and is not a completed Dorm 8.
- Static checks passed: 116 downward samples found floor at Y=1; a 4×5×4-stud block swept along all four centerline legs in both directions without obstruction; courtyard wall checks passed on four sides; all new parts are anchored/collidable. Overhead scene capture verified the rectangular loop.
- Saved successfully to Roblox as place version **8**; no publication performed.
- Build command source is recorded in `studio/extend_corridor_loop.luau`. It only creates this extension and refuses to run if the model already exists; it is not a full place backup or an in-game script.
- Next learner checkpoint: walk one complete lap in each direction without jumping, check all four corners, and report any snag or confusing turn. Actual character lap, multiplayer passing and mobile comfort remain unverified. After this checkpoint add the rooms with two entrances each, then the dorm/gate branches in small lessons.

### Objective rooms built

- Learner confirmed a smooth complete lap of the corridor loop in both directions.
- Added `Workspace.GB_BilikPrep` (pale blue, west side) and `Workspace.GB_BilikWarden` (sand color, east side). Each has a 24×64-stud floor, 12-stud walls and two open entrances, 8 studs wide and 8 studs high.
- Prep connects southwest/northwest junctions at Z=0/52 through X=-6.5. Warden connects southeast/northeast junctions at Z=0/52 through X=66.5. Floors and thresholds remain level at Y=1. Both rooms can be bypassed using the original corridor loop.
- Replaced only the inspected west corner wall sections and shortened the inspected east outer wall to create entrances. Added labeled jambs, lintels and thresholds. Signs on both sides of each lintel name the room and Pintu A/B; they do not render through walls.
- Static verification passed: 20 clearance sweeps covering both room routes and the original loop in both directions, 818 floor samples at Y=1, anchored/collidable geometry, all eight sign faces and retained shared middle walls. Overhead scene capture verified the layout.
- Saved to Roblox as version **9**. Source command: `studio/add_objective_rooms.luau`; run only after the corridor extension, and never rerun on existing rooms.
- Next learner checkpoint: enter each room through Pintu A and leave through Pintu B, then reverse the route. Verify no jumping/snags and readable room names. Actual character passage and phone sign readability remain unverified. Rooms are empty greyboxes; key/code interactions and interior cover are later work. Then build Dorm 8 and the gate approach.

### Dorm 8 and gate approach built

- Learner confirmed both objective rooms are smooth to walk through in both directions and their signs are readable.
- Added lavender `Workspace.GB_Dorm8`: a 32×32-stud room south of the southwest junction, a 12-stud-wide connector and an 8×8-stud doorway with a Dorm 8 sign. Floors remain at Y=1.
- Preserved the inspected original test room at `ServerStorage.GreyboxArchive.M0_TestRoom`; it is no longer active map geometry. No scripts were found within it.
- Moved the existing spawn to (0,0.5,-34) in Dorm 8, made the spawn pad invisible/noncollidable, and replaced its old junction footprint with a normal floor part. A live playtest verified the character spawned inside Dorm 8 at approximately (0,3.97,-34); stopped the playtest afterward.
- Added green `Workspace.GB_GateApproach` north of the northeast junction, through an 8×8-stud signed opening. A 12-stud connector leads into a recessed 28×18-stud landing with solid cover, a closed gate block and a labeled keypad block. Gate/keypad are static placeholders without interactions or escape logic.
- Initial clearance check identified contact at the turn around cover. Shortened cover from 10 to 8 studs; repeated checks passed. There are now seven studs between cover end and the end wall.
- Final static checks passed: 30 clearance sweeps through branches, both objective rooms and loop routes; 999 floor samples at Y=1; approach cover blocks the tested direct sightline; gate blocks the end; all new geometry is anchored/collidable and signs are occluded by walls.
- Saved to Roblox as version **10**. Command source: `studio/add_dorm_and_gate_approach.luau`; it requires the previous steps and refuses to rerun over existing branches. No publication or complete local place backup was made.
- Next learner checkpoint: start in Dorm 8, walk through both objective rooms to Pintu Belakang, move around cover to the closed gate/keypad, then retreat to the loop and return to Dorm 8. Report any snag, confusing sign or tight turn. Actual character navigation of the new branches and multiplayer/mobile comfort remain unverified. Then add route cover and four distributed locker placeholders, followed by the agreed player controls in later checkpoints.

### Corridor cover and locker placeholders built

- Learner confirmed walking from Dorm 8 through both rooms to the gate and back, including the gate cover turn, is smooth.
- Added `Workspace.GB_CorridorCover`: four tall solid pieces (one per corridor leg, 9 studs tall above the floor) and two low pieces (west and south legs, 2.5 studs tall above the floor). Pieces project five studs into the 12-stud corridor, leaving seven studs to pass. These are adjustable prototype sizes.
- Added exactly four numbered solid locker placeholders in `Workspace.GB_LockerPlaceholders`: west (-4.5,4.75,42), north (43,4.75,56.5), east (64.5,4.75,12), south (12,4.75,-4.5). Each is 4 studs wide, 3 deep, 7.5 tall, facing into its corridor. Static front labels show Locker 01–04. No interaction, occupancy, hiding or NPC behavior is implemented.
- Static checks passed: 72 clearance sweeps around cover in both directions, across room/branch routes and to all four locker fronts; 1,056 level floor samples at Y=1; four tall cover sightline tests and two low cover tests. Low cover blocks the tested low-height rays while leaving standing-height rays clear. This does not validate future crouch dimensions or Wan detection.
- New geometry is anchored/collidable and sits on the floor. Scene capture verified distribution; a close-up checked Locker 01's label.
- Build command source: `studio/add_cover_and_locker_placeholders.luau`; it requires the previous map steps and refuses to rerun over existing cover/lockers.
- Saved successfully to Roblox as version **11**; no publication performed.
- Next learner checkpoint: walk the loop in both directions around the new cover, approach each numbered locker and check room/dorm/gate access. Report tight passages, snags or unclear labels. Multiplayer passing, mobile comfort and actual cover concealment remain unverified. After this check, begin a small first-person/player-control lesson; stamina and crouching remain included in the agreed scope.

### First-person camera enabled

- Learner confirmed smooth walking around corridor cover in both directions and clear access to all four locker placeholders.
- Set `StarterPlayer.CameraMode = LockFirstPerson` and PC/touch camera movement to `Classic`, using the built-in Roblox camera. These defaults copy to new players; no custom camera controller, render loop, forced effects or sensitivity override was added. Zoom distance defaults and field of view were not changed.
- Inspected all existing LuaSourceContainer instances for camera-related overrides. Found older prototype scripts (`HUDClient`, `Main`, shared KeyColors and drawer/key/chain/validation services) already in the place. The inspected HUD/Main and camera keyword scan showed no camera overrides. They were not created by these greybox lessons and were left unchanged; review their role before implementing the new shared objective loop.
- Saved successfully to Roblox as version **12**. Build command source: `studio/setup_first_person_camera.luau`; it changes only three StarterPlayer settings and can be reapplied.
- Live client playtest passed: player received LockFirstPerson and Classic PC/touch camera settings; the camera followed the character Humanoid; distance to head was approximately 0.46 studs and camera focus distance 0.5 studs; local head transparency was 1; field of view was 70; spawn remained inside Dorm 8 at approximately (0,3.97,-34). Returned Studio to Edit mode afterward.
- Next learner checkpoint: press F5, look around with the mouse, walk a short route including a doorway and cover, and confirm the eye-level view feels comfortable and zooming does not return to third person. Esc opens the menu/releases the pointer; Shift+F5 stops the test. Real touch comfort, sensitivity preferences, respawn behavior and later spectator transitions still need validation.
- Continue with small player-control checkpoints after camera comfort is checked. Walking, stamina sprint, crouching and unlimited flashlight remain agreed scope; custom movement, stamina, crouching and flashlight have not been implemented by these lessons.

### Stamina sprint implemented

- Learner confirmed first-person comfort and inability to zoom out. Continued using the requested Roblox development and ponytail guidance; no fullstack skill is installed.
- Enabled Character Controller Library through the live Avatar Settings > Movement UI and disabled Jumping, while keeping Running and the recovery abilities enabled. This is an experience-wide Avatar Setting. A live character confirmed ControllerManager and ability configurations exist; Jumping's Enabled state was false.
- The installed AvatarAbilities library exposes initialization functions but not the newer custom-ability helpers in current docs. Used the documented ControllerManager.BaseMoveSpeed property with server stamina, rather than unsupported registration APIs or Humanoid.WalkSpeed writes. AuthorityMode remains Automatic; this is not a complete movement anti-cheat system.
- Added shared Config and pure StaminaState modules under ReplicatedStorage.AsramaMovement, its SprintRequest RemoteEvent, server Script AsramaSprint and LocalScript AsramaSprint in StarterPlayerScripts. Exact source and Studio mapping are in `src/README.md`.
- Provisional test tuning: walk 16/sprint 24 studs per second; 100 stamina; drain 100/6 per second only while moving; recover 20 per second after one second without draining, including while walking. Exhaustion returns to walking, requires at least 25 stamina and a fresh input to resume. These values remain adjustable.
- PC: hold Left Shift. Gamepad: hold L1. Touch: tap Sprint on/off. Input Action System handles bindings; PreferredInput selects prompts/button visibility. Menu/text entry/focus loss cancels requested sprint. No new camera effects or field-of-view changes.
- Server validates boolean requests, limits sprint-start requests, always accepts stopping, owns stamina and selected speed, and resets state per character. The client displays a persistent single stamina HUD and mirrors the replicated speed into its local CCL controller. Character-specific listeners are disconnected on rebinding.
- Deterministic state tests passed for stationary stamina, exhaustion, held-input lockout, restart, delayed recovery, recovery while walking, clamping and frame-rate independence. Check source: `tests/sprint_state.spec.luau`.
- Live keyboard test measured approximately 16 studs/second walking and 24 sprinting, with visible stamina drain and field of view still 70. A controlled continuous-motion test observed stamina reaching zero, speed returning to 16 and subsequent recovery; sprint did not restart automatically. Synthetic keyboard wait sequences were not used as precise timing evidence.
- Live button press/release test toggled Sprint ON (24 speed) and OFF (16 speed). Death/respawn test restored 100 stamina and walking speed, created exactly one HUD and respawned inside Dorm 8 with LockFirstPerson preserved.
- Samsung Galaxy A06 landscape preview (device 800×360, live viewport approximately 705×338) showed the touch button and stamina bar within bounds and separate from the movement control. PreferredInput was Touch. ScreenOrientation remains Sensor and the HUD uses CoreUISafeInsets. Portrait and real-phone comfort remain untested. Reset the device simulator to default and returned Studio to Edit mode.
- Saved to Roblox as version **14**; final save check returned NotNeeded. No sprint script errors appeared in Output. Studio emitted an existing Assistant plugin-version mismatch warning; the tools continued working throughout the checks. No publication performed.
- Next learner checkpoint: F5, hold Shift while walking to drain the bar, release to recover while walking, sprint to exhaustion and retry after recovery with a fresh press. Check the pace and bar readability. On touch, tap Sprint to toggle. Follow with a small crouch checkpoint once sprint feel is verified. Multi-player sprint synchronization, latency, real-device comfort, portrait layout and future round/capture integration remain unverified.

### Crouch checkpoint — movement beta restart pending

- Learner confirmed sprint pacing/recovery and exhaustion returning to walking feel good, then requested crouching.
- Re-read the installed sprint scripts and inspected live character geometry. The current avatar is R15, uses ControllerManager/GroundController, and has a standing head around Y=5.5 on the Y=1 floor. Crouching must reduce actual body height as well as viewpoint; a camera-only offset is insufficient.
- Confirmed the newer `AvatarAbilities Character Controller Library` beta was unchecked in File > Beta Features, even though the older CCL movement option is enabled for the experience. This explains the missing newer ability APIs noted in the sprint checkpoint.
- Checked that the place had no unsaved changes, enabled only that beta and clicked Save in Beta Features. Studio now displays a Restart Studio dialog stating that beta features will not activate until restart. Did not restart or close Studio automatically. Asked the learner to click Restart, reopen Asrama if needed and report readiness.
- No crouch scripts or character geometry changes have been installed. Existing saved game remains version 14; the beta preference is a local Studio setting, not a place/source backup.
- On return: rediscover Studio (its ID may change), verify the intended Asrama place and inspect the newly available library/configurations. Use supported Crouching/controller APIs rather than old rig-joint or camera-only hacks. Recheck the existing custom sprint against new built-in Sprinting/input behavior to prevent doubled speed or conflicting controls.
- Required next checks: slower crouch movement without stamina cost; physical body and first-person viewpoint lower smoothly; tall versus low cover concealment follows geometry; Ctrl/touch toggle; standing is blocked under low ceilings; sprint stands only with sufficient headroom; toggles do not fight; stance resets cleanly on respawn; first-person comfort and current sprint behavior remain intact. Exact crouch speed/height remain prototype tuning.

### Crouching completed after restart

- Learner restarted Studio and reopened the intended Asrama place. Reconnected with studio ID `59435b87-2153-4eb3-89a7-96a12712514d`; place/universe IDs are unchanged. The beta now exposes the modern AvatarAbilities APIs and native Crouching.
- Integrated the native crouch ability into the existing movement scripts: Ctrl/gamepad B toggle, explicit touch Crouch/Stand button, actual body pose/ground-height change, eight-stud/second crouch speed and no stamina drain. Added Headroom module and a validated CrouchRequest RemoteEvent. Stamina continues recovering during crouch.
- Sprint-to-stand checks a shared collidable standing volume, requests the native toggle through a public Scriptable InputBinding on CCL input slot 3, waits for the stance to end, then starts stamina sprint. The native Ceiling continuation also prevents a stand toggle from forcing the body into a low ceiling. The slot name and observed toggle state are controller-version dependencies documented in src/README.md.
- Provisional tuning: crouch HeightOffsetPercentR15=0.35, SpeedMultiplier=0.5 against base speed 16, extra camera offset -0.25 with a 0.16-second exponential transition. No periodic camera bob, rig-joint edits or FOV changes added. A lower height setting caused floor contact during moving-crouch testing and was replaced before completion.
- Raised both low-cover blocks from 2.5 to 3.5 studs tall (tops Y=4.5) to match measured crouch geometry. Footprints and walking gaps are unchanged. Updated the cover build source to reproduce the final dimensions.
- Removed unused native Sprinting/Jumping and object interaction abilities from each character through the public ability manager. This prevents duplicate sprint behavior and removes default hints for unsupported grab/throw actions. Existing older prototype scripts/HUD were otherwise left alone.
- Corrected input-hint switching so a connected controller changing PreferredInput no longer cancels a keyboard sprint. Release, focus loss, menu and text entry still cancel it. A blocked-stand hint clears after the character stands.
- Verified in live play: crouched head/body and viewpoint lower; measured moving crouch approximately 8.00 studs/second with stamina 100; open-headroom sprint-to-stand approximately 24.00 studs/second with stamina drain; low roof blocked both stand and sprint and kept the head below the roof; low west cover blocked a ray to the crouched head while the equivalent standing ray was clear. These are geometry checks, not implemented Wan detection.
- Verified death/respawn from crouch restored standing, zero CameraOffset, full stamina, one HUD, Dorm 8 spawn and LockFirstPerson. Touch button press/release toggled CROUCH to STAND and back. Form-factor preview checked two separate 100×64 touch targets and the stamina bar at approximately 705×338 viewport on the Galaxy A06 preset. Physical controller input kept changing PreferredInput during desktop tests; temporary test-only visibility guards were used for button interaction/layout checks and were removed by stopping Play. Actual phone testing remains pending.
- Headroom tests passed for measured height, open space, own-character exclusion, a solid low ceiling, ignored noncolliding decoration and missing body. Existing stamina-state regression tests passed. All temporary roofs/input bindings/fixtures stayed in Play or were destroyed; none are part of the saved map. No Asrama runtime script error was observed; some early test commands ran before the ability manager initialized and were corrected with readiness checks.
- Final saved place version is **21**. Source copies, tests and current documentation are saved alongside the project. No publication performed.
- Next learner checkpoint: F5, toggle Ctrl while walking, compare view height and speed, crouch behind the tan low cover, then press Shift with clear headroom to stand and sprint. On touch use Crouch/Stand and Sprint. Judge comfort and report snagging or unwanted camera motion. Real-phone comfort, portrait layout, other avatar sizes, multiplayer/latency and future capture/locker integration remain unverified. Once movement feels right, add the unlimited flashlight in another small checkpoint.

### Unlimited flashlight implemented — 17 December 2026

- Learner confirmed crouching feels comfortable and standing/sprinting work with sufficient headroom, then requested the unlimited flashlight.
- Installed Config/Protocol modules and SetState RemoteEvent under ReplicatedStorage.AsramaFlashlight, server AsramaFlashlight and StarterPlayerScripts LocalScript AsramaFlashlight. Source mappings and tuning are in src/README.md.
- Starts on each life. F/gamepad R1/touch LIGHT toggle it with no battery or timeout. A smooth local camera beam follows the view; teammates receive a replicated head beam. Owner-only suppression avoids duplicate light. Provisional settings: brightness 4, range 45, angle 65, shadows on, aim updates at 10 Hz. No camera effects or Wan alert logic were added.
- Server validates state and finite unit aim, limits aim updates and derives the origin from the character head. Death disables the light; respawn resets it on and reuses exactly one local source and GUI. Protocol assert tests passed for valid normalization, malformed types, zero/oversized directions, NaN and infinity.
- Live checks passed: F toggled both local and server light; touch-bound button toggled off/on; owner suppression stayed local while server brightness remained 4; camera alignment stayed correct including vertical aim; invalid remote request was ignored; death/respawn restored one enabled beam and one GUI. Wall screenshots in temporary dark Play lighting showed visible illumination when on and its removal when off. No flashlight runtime error appeared in Output.
- Samsung Galaxy A06 landscape preview used a roughly 705×338 viewport, ScreenOrientation Sensor and CoreUISafeInsets. The 100×64 LIGHT button sits left of Sprint with a visible gap and clear of Crouch below. A physical controller kept changing PreferredInput during desktop tests; temporary Play-only visibility guards allowed button interaction/layout checks. Real touch input and portrait remain unverified.
- Restored default device simulation; editor/play quality and saved graphics remained Automatic. Original landscape orientation was retained. Temporary dark lighting and visibility guards were discarded on stopping Play; saved edit lighting remains ClockTime 14.5 and Brightness 3. No map geometry changed.
- Installed source was compared with local copies. Saved successfully to Roblox as place version **23**. No publication performed.
- Next learner checkpoint: F5, face a nearby wall, press F off/on, then look up/down and walk/crouch through a doorway. Confirm the beam follows the view and the toggle feels comfortable. Daylight makes it subtler than the dark preview; final night lighting is a separate checkpoint. Second-player beam appearance, real-phone comfort, portrait, latency and full-round integration remain untested. Once flashlight feel is confirmed, continue the next small first-playable mechanic from the build plan.

### First night-lighting pass — 17 December 2026

- Learner confirmed flashlight following and toggling are comfortable while walking and crouching, then requested night lighting.
- Inspected the intended place, Lighting effects, map walls/lintels and existing light sources. There were no permanent local lights. Kept the existing Sky and Soft lighting style. No runtime script was found writing ClockTime or TimeOfDay.
- Set static midnight (ClockTime 0), Brightness 0.8, cool Ambient RGB 32/35/45 and OutdoorAmbient 40/45/58, ExposureCompensation 0, EnvironmentDiffuseScale 0.25 and EnvironmentSpecularScale 0.35, with GlobalShadows on. Atmosphere density 0.2, offset 0.25, color 160/175/195, decay 70/80/100, haze 0.4 and glare 0. Bloom is restrained to intensity 0.1, size 12, threshold 2. Disabled SunRays; DepthOfField remains off.
- Added ten named, anchored wall-lamp placeholders in Workspace.GB_NightLighting: four room entrance landmarks, north/south corridor midpoints, two room interiors, Dorm 8 and gate. Warm PointLights use attachments and shadows. Lamp parts are noncolliding, nonquerying and do not cast their own shadows; existing routes and cover geometry were not changed. Brightness ranges 0.35–0.5, range 18–23 studs. Reduced lamp strengths after the first room preview to retain darker areas.
- Live Play screenshots checked Dorm 8, west/east corridors, both objective rooms, gate signage and the approach around gate cover. With the flashlight off, sampled floor edges, cover silhouettes and entrances remained distinguishable; existing signs remained readable. West-corridor on/off comparison showed substantial added detail from the flashlight. This is a visual greybox pass, not a measured device luminance or full walking playtest.
- The screenshot tool temporarily resets direct camera edits; used a temporary Play-only inspection camera for aligned beam comparisons, then stopped Play. No preview scripts, camera overrides or test attributes were saved. Output contained camera-tool reset notices and the existing M0 startup message, with no new game-script error.
- Source: studio/setup_night_lighting.luau. Before-change property snapshot: studio/night_lighting_before.json. The command refuses to overwrite existing night fixtures; source and snapshot alone are not a complete place backup. Final property checks found ten noncolliding/nonquerying fixtures and ClockTime 0. Saved to Roblox as version **25**, without publication.
- Next learner checkpoint: F5, switch the flashlight off and walk Dorm 8 → the corridor loop → both rooms → the gate, including around cover. Confirm you can recognize the route, floor edges and signs without the flashlight. Toggle it on to inspect nearby details. Report any area that feels too dark, too bright or hard to navigate. Real-phone brightness/performance, low graphics, other displays, multiplayer lights and later roof/material changes remain untested; tune this pass after feedback.

### Shared gate key — 17 December 2026

- Learner confirmed night routes, cover and signs remain recognizable with the flashlight off and lighting feels comfortable, then requested the shared key in Bilik Warden.
- Added Workspace.GB_WardenKey beside the east outer wall: a simple solid desk near (88.3,3.5,22), a labeled hook and a gold key centered near (90.05,5.65,29). The desk leaves the room's main north/south route and both entrances clear. Key, hook and labels are anchored noncolliding/nonquerying decoration; desk geometry is anchored/collidable. Build command: studio/add_shared_gate_key.luau.
- Added GateKeyService, its AsramaGateKey startup Script and the AsramaObjectives LocalScript. ReplicatedStorage.AsramaObjectives.HasGateKey is shared server-owned progress, separate from the old personal-colour key system. Pickup uses a native prompt: E/gamepad X/touch tap, visible within seven studs. No backpack Tool or additional pickup RemoteEvent was added.
- Server checks player membership, living character, fixed eight-stud distance including tolerance, collidable line of sight, enabled/collected state and request frequency. Claim/check has no yield. One valid pickup hides the key, disables the prompt, changes its world label and updates the team status. Death, respawn or leaving do not reset shared progress. Startup resets it; GateKeyService.Reset is available for the future round controller.
- Inspected and archived the legacy HUDClient at ServerStorage.GreyboxArchive.HUDClient, replacing its obsolete five personal-colour slots with one shared Gate key status. Kept the old Main/services and archived test room unchanged. No other gameplay source was edited.
- Integration checks passed for distant pickup rejection, obstruction rejection, valid pickup, repeat rejection and state/visual reset. Source: tests/gate_key_pickup.spec.luau. A real native E interaction collected the key; client HUD and hidden key agreed with server state. Killing/respawning the finder retained shared progress and exactly one objective HUD. A fresh Play restored the key and missing-key status, first-person camera, invisible local head and Dorm 8 spawn, with no legacy bar.
- Checked the native prompt in the actual Studio window because tool scene captures omitted its BillboardGui. The nearby prompt visibly displayed Gate Key / Take for team. Samsung Galaxy A06 landscape preview (roughly 705×338 viewport, Sensor orientation, CoreUISafeInsets) showed the shared status and native touch prompt within bounds, separate from LIGHT/Sprint/Crouch. Clicking that native phone-preview prompt collected the key on the server. This was a simulated phone click, not a real touchscreen test.
- Restored default simulator, original landscape orientation and Automatic editor/play/saved graphics settings. Temporary inspection cameras, test wall and test moves stayed in Play; none were saved. Source matched installed scripts. Final Play Output contained only the existing M0 startup message; no new game-script error was observed.
- Saved to Roblox as version **27**, without publication. Exact source, build command, test and documentation are saved alongside the project. Gate opening, code note/journal, keypad and round restart remain unimplemented.
- Next learner checkpoint: F5, walk into Bilik Warden, approach the labeled gold key beside the desk and press E (or tap Take for team). Confirm the key disappears and the top-left status becomes Gate key: shared with team. Leave the room and return; it should stay collected. Stop/restart Play to see a fresh key. Report reachability, prompt readability or desk snagging. Two-client synchronization, simultaneous players, late join/disconnect, real-phone comfort and future capture/round integration remain untested in live multiplayer. Next small objective checkpoint is the code note and shared journal in Bilik Prep.

This file records lesson progress. Roblox holds the saved place; build commands and gameplay scripts alone are not a complete backup of Studio geometry and experience settings.
