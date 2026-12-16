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

This file records lesson progress. Roblox holds the saved place; the extension build command alone is not a complete backup of Studio geometry.

