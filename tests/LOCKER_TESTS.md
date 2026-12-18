# Locker checkpoint checks

17 December 2026, Studio version 51, unpublished. Run developer scripts only in disposable Play sessions. Fixtures reposition real players/Wan, set protection or entry deadlines, and may use terminal transitions to prepare a new attempt. They are not all natural playthroughs.

Learner acceptance, 18 December 2026: the creator reported "The locker playtest passes." The supplied learner check is accepted; remaining unverified cases below are unchanged.

## Passed

- `locker_cycle.spec.luau`, one ready connected player: starts its own fresh attempt. Rejects distance, wall, stale request and duplicate entry; hidden player remains participating but cannot act, be seen or be caught blindly. Blocked exit stays hidden, retry succeeds safely, appearance/collision/root restore. Chase flag without sight does not witness entry. Actual sight while Wan is still Patrol records entry, and his normal AI walks over and captures the still-present occupant. Real recovery completes. Leaving before arrival causes an empty check with no remote catch. LoadCharacterAsync while hidden releases the locker without adding a warning.
- Separately entered/exited all four lockers using their actual markers: each front/side standing-box exit found clear space in the current map.
- `wan_vision.spec.luau` and `wan_lifecycle.spec.luau` passed with the eligibility change. Full `capture_cycle.spec.luau`, `round_restart.spec.luau`, `round_escape.spec.luau`, then `round_restart.spec.luau` passed with lockers installed. Capture still has two protected recoveries/third-catch elimination; objectives and round reset work.
- `locker_coop.spec.luau`, two actual clients Active after a warm-up restart: same-locker requests admit one occupant; the other cannot evict them. A witnessed player leaves, a different protected/unseen player takes that locker, and Wan checks without catching the replacement. Both personal counts stay zero. These are two real client identities, not synthetic roster members.
- Actual terminal transition while hidden restored body and released occupancy. Restart admitted both with zero warnings, no LockerId, empty lockers, enabled prompts and cleared witness memory. Terminal setup used a server transition fixture, not a claim of a third-catch locker playthrough.
- Actual Player1 client movement crossed the unlocked exit while Player2 stayed hidden. Phase remained Playing; the escaped client's spectator banner watched the gate instead of exposing the hidden player's head. Actual Player2 StudioTestService.LeaveTest while hidden released occupancy, retained Disconnected outcome and ended the round as one-escape team success. Player1's native New Round button restored the single connected Active player and all lockers.
- Native keyboard E prompt entry and E exit passed; fresh final installed source confirmed safe-area controls, full-screen shade, Scriptable hidden view and restoration to Custom/AsramaPlaying/MovementReady/light on. Phone preview Leave button worked in landscape and portrait. Portrait and landscape screenshots fit their text and 220x44 control. Main editor simulator restored to default, stored LandscapeLeft, Sensor game orientation, Automatic Edit/Play/Saved quality, Selected device graphics and Not simulated/Low memory with stored 15 GB.
- All nine changed runtime source copies matched installed Edit scripts after newline/trailing-whitespace normalization. Save returned version 51; final status check follows in the handoff.

## Fixture/tool findings

- The first witnessed-entry scene placed Wan across the courtyard wall; vision correctly rejected it. Moved the fixture along the corridor and the complete test passed twice. No wall or sight rule was weakened.
- A long phone inspection outlasted an idle teammate's temporary protection, allowing that teammate to become eliminated naturally. A subsequent setup incorrectly assumed both players were still Active and failed its precondition partway through. Restarted from the actual Results, admitted fresh players and reran lifecycle/escape/departure checks successfully with longer Play-only protection. No production behavior was changed for that fixture error.
- Studio portrait mouse injection missed the target when using instance_path: measured InputBegan at y575 while the button center was y622. Correcting the tool click by the measured difference produced the button MouseButton1Down/InputAction request and successful server exit/camera/light restoration. The game contains no coordinate correction. This was an automation offset, not evidence of a broken touch control. UI was also improved to separate the full-screen shade from safe-area controls.
- A keyboard-tool injection of ButtonX did not exit; that is not a physical gamepad test. Gamepad bindings are present but controller behavior is UNVERIFIED. Final keyboard E test passed on fresh installed source.
- Output contained developer assertion/probe messages and the already documented old-character CCL ControllerManager warning. No new production-script errors were observed. Do not count discarded fixture errors as passing tests.

## Not checked

Physical phones/controller, three/four simultaneous active players, abrupt network timeouts, same-account reconnection, varied avatar sizes, runtime locker destruction, extreme latency and sustained performance. No final hollow asset, door animation, sound cues, breathing system, forced hiding duration or random inspections were added. Learner locker playtest is accepted as recorded above.
