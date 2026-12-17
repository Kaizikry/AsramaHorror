# Asrama: completed gate checkpoint

17 December 2026. Supersedes the implementation status in SESSION_HANDOFF_GATE_AND_MOVEMENT.md; keep the original greybox/design documents for continuity.

Latest learner confirmation: **the gate opens and movement controls are back**. They requested individual escape, results and round restart in a new session. Continue from SESSION_HANDOFF_ESCAPE_AND_ROUNDS.md; the playtest instructions below are now the historical checkpoint.

## Saved state

- Studio Asrama, place 80264638023595, universe 10777076477, saved version **34**. Not published. Left in Edit.
- Workspace: C:\Users\ROG STRIX\OneDrive\Documents\ChatGPT\Roblox asrama.
- Repository Kaizikry/AsramaHorror main holds source/docs, not a full place backup. Local Git remains an unsynchronized/unborn checkout; do not assume git push works.
- Device simulator restored to default, stored LandscapeLeft orientation, game ScreenOrientation Sensor, Automatic Edit/Play/saved quality, original Not simulated memory and Selected device graphics. All cameras, anchors, probes, fixtures, gamepad guards and debugger logpoints were Play-only or cleared.

## Movement diagnosis and limit

User independently confirmed one F5 run had movement visible. Later reproduced their full missing-HUD failure: AsramaSprint enabled, journal/flashlight alive, but no stamina GUI/input/controller/stamina attributes. Independent LocalScript probe stalled at `require("@rbx/AvatarAbilities")` for minutes. Native actor initialization also requires that package. Our require-before-HUD order caused all movement feedback to vanish on the package stall. Exact internal Roblox loading cause remains unknown; later avatar/asset HTTP timeouts reinforce a loading problem but do not prove its internal cause. The earlier animation-graph warning is separate/unresolved.

Client HUD/input now starts before the package is required asynchronously per life; server listener registration also precedes per-life require. Ready state is explicit. HUD shows loading and, after 12 seconds, a restart-Play message if character/controller startup stalls. It remains visible and recovers if loading finishes. No fake camera crouch, deprecated fallback, forced avatar change, package patch or arbitrary retry was added. A default-description spawn probe was used only in one Play run after avatar loading stalled, then discarded.

Verified: dependency-stall regression failed before/passed after; fresh HUD/ready state; Shift sprint peak 24.000002 studs/second; earlier moving sprint stamina drain; Ctrl crouch and -0.25 CameraOffset; real death/respawn readiness; one instance of each Asrama GUI. Engine package stalls can still prevent native movement; restarting Play may be necessary. Do not claim that external engine issue is eliminated.

An attempted Roblox diagnostic feedback submission was blocked by automatic approval review because the user authorized debugging but had not authorized disclosure to Roblox feedback. No feedback was sent. Do not retry via another route without explicit authorization.

## Gate implementation

- GateService + AsramaGate startup + AsramaGate client, source mappings and reset contract in src/README.md.
- Explicit shared-key lock prompt at (74,4.5,92.7), separate keypad prompt at (81.35,4.5,90), seven-stud visible/eight-stud server range with existing living/membership/LOS validation.
- GateKeyApplied, GateCodeAccepted, GateUnlocked and KeypadOperator on ReplicatedStorage.AsramaObjectives. Retry deadline on server-only AsramaRoundState. All mutable gameplay truth is on Instances, preserving the prior cross-execution-context lesson.
- Valid four-digit string compared to PrepCodeService.GetCode, never another generated code or client journal. Both requirement orders work. Shared key discovery is not consumed. Wrong code gives feedback and 1.5-second delay without clearing accepted/discovered progress.
- One operator, synchronous admission; cancel/move/death/character removal/disconnect release. Future capture calls GateService.Release(player). World/movement remain active. Gate stays unlocked for everyone in this attempt.
- Keypad has 60×44 digit buttons, DEL/OK, 44×44 close, numeric/numpad/Backspace/Enter/Q keyboard controls, gamepad GUI selection/B cancel. Journal stays visible. Mouse look is sunk and cursor released after the native first-person camera; camera type/CFrame and movement controls are not replaced. Streamed world anchors cannot block keypad UI startup.
- Gate.Reset relocks only gate state. Gate.ResetAttempt resets gate + key + Prep code/journal consistently for a future round. Startup calls the existing discovery Init methods idempotently before gate Init. No round controller yet.
- Greybox gate becomes invisible/noncolliding on unlock; lintel says GATE UNLOCKED. Individual exit/results/spectator/round restart remain future work.

## Evidence and limits

Passed all ten developer specs in tests/: stamina state, crouch headroom, flashlight protocol, key pickup, Prep journal, movement HUD, movement stalled dependency, gate unlock, gate lifecycle and keypad pointer. Player-dependent tests initially ran before a character existed in an unusually slow spawn, then passed after readiness. Gate lifecycle includes actual death and respawn, accepted/discovered progress retention, a sentinel other-owner rejection and orphan cleanup. Those sentinel checks are not a real two-client disconnect/concurrency test.

Native E opened keypad and applied the shared key. Keyboard 0042 was accepted against a server-only leading-zero fixture; applying key afterward opened the gate. Actual Studio-window Galaxy A06 phone-preview clicks exercised DEL, every digit used, OK, wrong-code feedback and accepted journal code. Tool-injected mouse input had inaccurate simulator targeting; @oai/sky actual-window clicks succeeded. Landscape (705×338 viewport / 705×280 usable) and portrait (359×718 / 359×660 usable) layouts were inspected and adjusted. Temporary visibility/gamepad guards were Play-only because a connected physical controller kept changing PreferredInput and issuing UI input. Real touch hardware, true multi-client sharing/late joins/disconnects and latency remain unverified.

## Next small learner playtest

F5; confirm stamina bar, Shift sprint and Ctrl crouch first. If a loading-stall message remains, stop/restart Play and report the message. Find the key and record the note. At the gate, E on the lock applies the shared key; E at the wall keypad opens manual entry. Enter a wrong code once, then the journal code. Both accepted requirements should open the gate for this attempt. Q/X closes the keypad; walking away should close it too. Reverse key/code application order on another Play if desired. Stop afterward.

Do not restart the pitch or rebuild the map. After learner verification, the next scoped checkpoint can be individual exit/results and a simple attempt restart; Wan/lockers/capture remain separate later work.
