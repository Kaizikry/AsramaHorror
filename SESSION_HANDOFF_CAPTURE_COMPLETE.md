# Asrama: Wan capture checkpoint

17 December 2026. User completed the Wan AI learner playtest and requested capture. Implemented and saved **Studio version 47**, unpublished; left Edit. Second save returned NotNeeded. All eight changed runtime sources were read back/compared to local files with line-ending/trailing-whitespace normalization and matched.

Place: Asrama, placeId 80264638023595, universe 10777076477. Last editor Studio id 84e34724-deb2-45d0-8be9-f9cf648cd403; rediscover next time. Workspace is the existing Roblox asrama directory. No geometry changes or full local place backup.

## Implemented

- Personal three-catch limit. First two display a warning for two seconds, then reload at Dorm 8 with fresh movement/stamina/light. Six-second protection starts only after MovementReady. Third catch eliminates and spectates in co-op; solo goes to failure/results.
- Server-only validation: current attempt, Active/living eligibility, selected Chase target, collidable vision, three-stud distance and no protection. Duplicate contact cannot consume another warning. No client capture remote.
- Capture closes/releases keypad, excludes recovering/eliminated players from objective and movement/light actions via existing eligibility, and preserves shared key/code/journal/gate progress. No independent keypad code; PrepCodeService.GetCode remains definitive.
- Wan forgets captured position/target and resumes patrol. Protected player is excluded from sight/capture. Recovering counts as pending so co-op cannot end during recovery. Both eliminated produces failure; mixed elimination/escape remains team success with personal results.
- Warning HUD shows personal count/final chance/protection; recovery panel explains return to Dorm 8 and persistent progress; results list each warning count. New Round clears all capture state and uses existing GateService.ResetAttempt/character reset.
- Recovery callbacks guard departure, round, record, generation, status and body identity. Core Reset Character reuses CharacterAdded without clearing counts; load failure exposes retry feedback. Those two unusual branches were reviewed but not individually fault-injected.

New modules: CaptureConfig, CaptureService. Modified: RoundService, WanService, WanVision, WanConfig, AsramaRound.client, AsramaWan.client. No new Init scripts. Truth lives on server-owned member Instance attributes, not mutable module locals. CaptureConfig is the only catch-distance/default source.

## Evidence

See tests/CAPTURE_TESTS.md and newest GREYBOX_PROGRESS entry. Passed full solo validation/recovery/protection/third-catch cycle, stale delayed recovery, natural AI catch with keypad open and real protection expiry, actual two-client personal elimination/spectating, survivor crossing/team success, both-eliminated failure, native repeated restart and actual departure during recovery. Final vision/lifecycle and escape/restart regression passes included new count/protection reset assertions.

Source/local save is verified. The learner confirmed the capture playtest passes and explicitly requested uploading the capture scripts, tests and latest notes to Kaizikry/AsramaHorror. This export builds on Wan commit ccf6c5a8e645acecf5506e05023ca1fb043b3b84; its resulting commit and read-back verification are recorded in the local GITHUB_CAPTURE_UPLOAD_RECEIPT.md after completion. Local Git remains unsynchronized/unborn; do not force refs.

All Play-only positioning, forced final-chance state, extended screenshot timers, protected fixtures and temporary roster entries were discarded when tests ended. Default production recovery/protection remains 2/6 seconds. Desktop presentation inspected. Earlier phone-warning layout is retained; physical-phone capture usability is unverified. Last simulator restore used default device, stored LandscapeLeft and Sensor game orientation; no graphics tuning persisted.

Tool caveat: execute_luau can roll a runtime Scriptable-to-Custom camera transition back during its cleanup. This was explicit in tool output; do not add a game loop forcing camera type to compensate. Native multiplayer restoration passed. Known external CCL package/old-character loading and animation caveats remain; investigate only a new failure. Do not retry the blocked external diagnostics disclosure without explicit permission.

## Learner acceptance and next step

The learner reported: "The capture playtest passes." The supplied check covered collecting key/code, first and second catches with protected Dorm 8 recovery, third-catch solo elimination, and native NEW ROUND reset. Record this as learner acceptance; it does not add evidence for untested group sizes, devices or network conditions.

Developer two-client checks already passed. The next development milestone is the agreed single-occupant locker system with witnessed versus unseen entry rules. Do not begin it without the next user instruction. Wan remains the unanimated noncolliding blockout mover on the current flat greybox.

Three/four actual simultaneous active-player tests, actual same-account network reconnection, abrupt network timeouts, physical phones and gameplay balance remain UNVERIFIED. User explicitly deferred reconnection and assumed 3/4-player behavior; do not promote that assumption to test evidence. No publishing, punishment typing, rescue, extra hunter senses, lockers or final animation in this checkpoint. Use roblox-game and ponytail; no subagents needed.
