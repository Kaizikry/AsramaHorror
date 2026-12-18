# Asrama: locker hiding checkpoint

Implemented 17 December 2026; learner acceptance/upload request recorded 18 December 2026. User accepted capture, uploaded its 18-file checkpoint, then requested lockers. Implemented and saved **Studio version 51**, unpublished. Second save returned NotNeeded; final state was Edit. The learner subsequently confirmed the locker playtest passes and explicitly requested uploading locker scripts, tests and latest notes to Kaizikry/AsramaHorror. This export builds on capture commit fb29a9e419a8df7f4ddddcb063e0987315011072; its resulting commit and read-back verification are recorded locally in GITHUB_LOCKER_UPLOAD_RECEIPT.md after completion. Local Git remains unsynchronized/unborn; never force refs.

Asrama placeId 80264638023595 / universe 10777076477. Last editor Studio id 84e34724-deb2-45d0-8be9-f9cf648cd403; rediscover next session. Workspace is the existing Roblox asrama directory. No complete local place backup. Do not publish or retry the blocked external diagnostics disclosure.

## Current behavior

Four existing steel locker blockouts now have native Hide prompts, one occupant each, an anchored hidden body, limited fixed peephole view and a safe-area Leave control. E/phone prompt enters; E/Leave button exits. X bindings exist but physical gamepad is not validated. No forced hiding duration, breathing task, random inspections, art rig, door animation or new audio. Existing world audio remains audible.

Unseen entry conceals even during a chase. Actual server sight before entry records the locker, entrant, serial and attempt. When not pursuing/noticing someone visible, Wan walks to a witnessed locker. Only arrival/clear exterior sight plus the original still-present entry permits CaptureService.TryCaptureLocker. Leaving first causes an empty check/search; no catch follows the player remotely and an unseen replacement occupant cannot inherit the old catch. Failed routes time out safely. Capture uses the accepted three-warning/recovery/elimination system.

Hidden members keep Status Active for round participation, with LockerId disabling ordinary eligibility. New Round clears occupancy/witnesses/personal state; character removal, terminal transition and disconnect release the old hidden body. Hidden teammates are excluded from spectator head cameras. Key/journal/gate progress is unaffected. RoundService owns Init/reset; no competing startup script. All authoritative mutable truth is on Instances. PrepCodeService.GetCode remains the sole definitive gate code.

Runtime: new LockerConfig, LockerService, AsramaLocker.client; changed RoundEligibility, RoundService, CaptureService, WanService, AsramaRound.client, AsramaWan.client (nine files). Setup command studio/add_locker_interactions.luau is installed already; do not rerun it blindly. It preserves existing locker positions/route footprints. Prototype shortcut: solid blocks hold invisible noncolliding characters; camera is just outside the front behind a narrow UI aperture. Upgrade to hollow final assets later.

## Verification

See tests/LOCKER_TESTS.md for exact evidence, ordering and honest fixture/tool limitations. Passed solo locker lifecycle/real AI inspection, empty check, character reset, all four exit positions; existing vision/lifecycle/capture/escape/restart regressions; actual two-client exclusivity and replacement-occupant protection; hidden terminal cleanup, hidden departure after teammate's real escape, result preservation and native restart. Phone landscape/portrait layout and native Leave input passed after compensating a measured Studio tool coordinate offset, with no game coordinate workaround. Final installed source native E exit restored camera/controls/light. Nine installed source copies matched local files.

Main editor simulator is restored to default device, stored LandscapeLeft/Sensor, Automatic Edit/Play/Saved quality, Selected device graphics and original Not simulated/Low memory with stored 15 GB. All Play-only positions/protection/probes/UI reloads were discarded. Existing external CCL old-character loading caveats remain; no new production errors observed. Don't investigate unrelated package warnings unless a new actionable failure appears.

## Accepted learner playtest

1. F5, find a numbered locker. Enter unseen with E; check the narrow view and Leave button. Leave with E and confirm movement/light return.
2. Let Wan chase, break sight around a solid corner, then enter unseen. Stay hidden until he searches and leaves; confirm no warning was added.
3. Let Wan see you enter. The message should say he saw you; stay inside and confirm one capture followed by normal recovery.
4. Repeat witnessed entry, leave before his check and get out of sight. Confirm he checks the old locker without catching you remotely.
5. Finish an attempt and click New Round. Confirm lockers are available and no hidden camera/control state remains.

On 18 December 2026 the learner reported: "The locker playtest passes." The supplied check above is accepted; this does not add evidence for untested devices, group sizes or network conditions. The planned first-playable work now moves toward readable onboarding and an integrated playtest; consult FIRST_PLAYABLE_BUILD_PLAN.md before expanding scope. No next milestone is pre-authorized by this handoff.

Physical phones/controller, actual network reconnection/timeouts, three/four actual active clients, varied avatars and sustained performance remain UNVERIFIED. The user explicitly deferred real reconnection and assumed 3/4-player behavior; neither is passing evidence. Use roblox-game and ponytail; no subagents needed.
