# Asrama: onboarding and objective guidance checkpoint

18 December 2026. User accepted lockers, uploaded the 16-file checkpoint, then requested onboarding/objective guidance. Implemented and saved **Studio version 56**, unpublished. Second save returned NotNeeded; final Studio state was Edit. The learner subsequently confirmed the onboarding playtest passes and explicitly requested uploading the scripts, tests and latest notes to Kaizikry/AsramaHorror. This export builds on locker commit 0543ee3fcf7509da8969f951595b75cd1297c5a1; its resulting commit and exact read-back verification are recorded locally in GITHUB_ONBOARDING_UPLOAD_RECEIPT.md after completion. Local Git remains unsynchronized/unborn; never force refs.

Place Asrama: placeId 80264638023595, universe 10777076477. Current editor Studio id 8d93e35b-6868-4fc3-8340-5809c1147485; rediscover next session. Work in the existing Roblox asrama folder. No full place backup. No publishing or retry of the previously blocked external diagnostics disclosure.

## Implemented

New StarterPlayerScripts.AsramaGuidance LocalScript and updated AsramaObjectives LocalScript. Existing room/exit/Dorm 8 signs updated by studio/update_guidance_signs.luau (already applied, twelve labels, no geometry). The source command guards Workspace.GuidanceSignsInstalled. Room signs now explain key/code purpose; no floating through-wall markers.

First connected, Active, MovementReady admission near Dorm 8 gets a skippable goal/controls card. H/Guide reopens; Enter/Skip closes. Y/B bindings are present but physical controller remains unverified. Controls follow PreferredInput. A late spectator waits for active admission. Dismissed cards do not repeat on respawn/restart. Only an interrupted initial automatic card is re-armed if its initial body is removed while displayed. Local UI state is not persisted across new client sessions.

The world stays active. No camera type changes, movement freeze, invulnerability or server gate changes. Reading sinks only desktop/right-stick look and releases pointer. Skip explicitly warns Wan stays active. Threats, keypad, hiding, recovery/results, menu/text entry and character removal close the card; leaving Dorm closes its automatic display. Neutral warning count yields to reading, then returns; a threat immediately takes priority. Body uses independent fixed-font text measurement and scrolling; buttons are at least 44px and safe-area aware.

Existing key/journal/gate panels retain names/positions for keypad compatibility. They show discovery/application/acceptance checks and the next action for either objective order. An already accepted code is not an unfinished clue task, even if not recorded in the journal, and does not reveal undiscovered digits. Gate-open instruction says each player must cross. All gameplay truth still comes from existing server Instances and PrepCodeService.GetCode. No new remotes, server scripts, tutorial DataStore, sounds, cutscenes or chores.

## Evidence

See tests/ONBOARDING_TESTS.md. Passed desktop card/H/Enter/real walking with unchanged Custom camera, both objective orders, unrecorded accepted-code edge, keypad/locker/threat/recovery cleanup, phone landscape/portrait layout and public VirtualInput touch open/scroll/Skip/reopen. Two actual clients verified first player vs late spectator, first active admission, shared discoveries, respawn/no duplicate intro, recovery UI, both actual escape crossings/results and native restart. Final multiplayer server Output only Main ready; second client empty. No new production errors. Existing external CCL loading caveats remain.

Important testing update: use UserInputService.CreateVirtualInput, set ScreenInsets.CoreUISafeInsets and call SendTouch for actual virtual touch. The legacy mouse tool can miss in portrait or recenter under first-person control. The new tests use documented public VirtualInput, not internal VirtualInputManager, manual GUI callback firing or game coordinate workarounds. Temporary failed mouse/modal/pointer probes were discarded.

Editor simulator restored to default, stored LandscapeLeft/Sensor, Automatic Edit/Play, original SavedQualityLevel QualityLevel1, Selected device graphics, Not simulated/Low memory with stored 15 GB. All Play-only protection, placements, transition/attribute probes and UI overrides were discarded. Final read-back comparison matched both installed runtime scripts to local copies after newline/trailing-whitespace normalization.

## Accepted learner playtest

The supplied learner check was: F5, read or Skip the introduction, use H/Guide to reopen, check movement/light, complete a round following room signs/checklist/NEXT, inspect keypad/journal, cross personally and restart. The checklist should reset while the dismissed intro stays closed. The learner reported: "The onboarding playtest passes." This is acceptance of the current greybox checkpoint, not additional evidence for an unfamiliar tester or untested devices/network conditions.

Next, arrange an unfamiliar-player clarity check and continue the integrated first-playable review in FIRST_PLAYABLE_BUILD_PLAN.md. Temporary audio/threat sound cues and real-device testing remain later work; this UI milestone does not mark that entire plan complete. No next implementation task is pre-authorized by this handoff.

Physical phones/controllers, actual same-account reconnection/timeouts, 3/4 actual active clients, varied avatars, sustained performance and unfamiliar-player comprehension remain UNVERIFIED. The user's earlier assumption about 3/4 players is not test evidence. Capture, lockers and onboarding are learner-accepted for the current greybox. Use roblox-game and ponytail, no subagents needed.
