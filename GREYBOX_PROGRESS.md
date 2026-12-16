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

This file records lesson progress only. It does not back up Studio geometry.

