# Onboarding and guidance evidence

18 December 2026. Final Studio version 56, unpublished. Two changed runtime files, twelve existing world-label text changes, no server gameplay edits. Use disposable Play sessions for the following developer checks.

Learner acceptance: the creator subsequently reported "The onboarding playtest passes." The supplied learner check is accepted; the unfamiliar-player/device/group-size/network limits below are unchanged.

## Client checks

- `guidance_ui.client.spec.luau`: run with a ready Active player and Roblox menu closed. Checks minimum button sizes, card/label fit, undiscovered-code privacy, no gameplay-key bindings in reading contexts, unanchored active participation, available movement input and unchanged Custom camera. Passed with guide closed/open on desktop and Galaxy A06 landscape/portrait during development, and on the installed source in a real two-client test. Final accepted-without-journal edge also passed the updated check.
- `guidance_touch.client.spec.luau`: run in a phone preview while Active, ready and not threatened/using keypad. Uses the documented public UserInputService.CreateVirtualInput and VirtualInput.SendTouch with ScreenInsets.CoreUISafeInsets. Passed opening, touch-control copy, scrolling down the instructions, Skip, repeated reopening and camera/control restoration. No hardcoded coordinate correction or permanent mouse-unlock change is used by this test or the game.
- Native H opens/reopens, Enter closes; measured real walking while reading moved over five studs, with Custom camera unchanged. First ready spawn showed the automatic guide. The neutral warning count was hidden during reading to avoid its phone overlap with the title; threat presentation takes priority.

## Objective and lifecycle checks

Used existing validated server services with explicit scene positioning to isolate guidance, not a claim of an uncoached full discovery playthrough:

- Fresh round: Explore and no undiscovered journal code. Key first: FindCode; record note: Gate; apply key: EnterCode; submit definitive PrepCodeService.GetCode: Exit and personal crossing instruction.
- Another actual round: code recorded first gives FindKey. Code accepted before applying key, then key collected, gives ApplyKey. No unnecessary duplicate code step.
- Final installed-source solo edge: submitted the real correct server code without recording the note. JournalCode stayed empty. UI showed Accepted at gate and FindKey, without disclosing digits.
- Real keypad opening while guide was open closed the guide, disabled its reading context and kept the journal available. Locker entry while help was open hid guide/help and left locker camera/controls in charge; native E exit returned Custom camera without reopening the guide.
- A client-only WanSpotting attribute fixture closed the guide and restored the warning HUD. This isolates presentation; it is not a new AI sight test. A real server Recovering transition fixture likewise closed guide/help; returning Active and continuing the attempt worked. Existing capture/Wan gameplay was not changed or broadly retested in this UI task.

## Two actual clients

The first connected Active player saw the introduction. The late spectator had IntroSeen=false and no guide/help. Dismissed first client's intro, finished warm-up via terminal transition fixture and restarted: first client stayed dismissed, former spectator saw their first active introduction. Dismissed the second card.

Player1 collected key/note through the existing services; Player2's checklist, shared journal and next action updated. LoadCharacterAsync on Player2 retained one guide GUI, shared progress and dismissed state. Recovery transition fixture released reading input. Player1 then unlocked the gate via validated services. Both clients crossed the exit using actual client navigation; escaped spectators had no guidance/input obstruction and results counted two escapes. Native New Round reset guidance to Explore/undiscovered journal for both while leaving the dismissed introductions closed. Final server Output was Main ready only; second client Output was empty.

## Problems found and corrected

- Initial scroll sizing clipped lower instructions and failed the open-card text assertion. TextBounds was constrained by the label/window, so feeding it back into label height also failed. Changed to TextService.GetTextSize for the fixed built-in font with independent wrapping width and explicit scroll canvas height. Final open-card and touch-scroll checks passed.
- Initial first-spawn inspection found IntroSeen set but the card already gone. Added a narrow safeguard for an automatic card interrupted by initial character replacement; subsequent ready-spawn and first-admission checks showed the card. No server round initialization was altered.
- Legacy mouse automation in portrait had an inset mismatch and first-person recentering when trying to reopen Guide. Several probe assertions failed and are not passes. Temporary pointer/modal probes were discarded. Current public VirtualInput with CoreUISafeInsets and SendTouch avoids both problems and passed the full touch test; prefer it for future touch QA. Nothing was patched into gameplay to compensate for the tool.
- Existing CCL/asset-loading caveats remain; no new production-script error appeared. Startup/test protection durations and positions were Play-only fixtures and were discarded.

## Remaining checks

An unfamiliar tester finding the goal/clue/gate without coaching, physical phones/controllers, true same-account reconnection/timeouts, 3/4 active clients, varied avatars and sustained performance. Learner acceptance is recorded above. This checkpoint does not finish audio or validate the whole first playable. No new audio, cinematic, mandatory tutorial chores, through-wall markers, AI safe pause, tutorial DataStore or publication.

Main editor restored to default device, stored LandscapeLeft, Sensor orientation, Automatic Edit/Play quality, original SavedQualityLevel QualityLevel1, Selected device graphics and Not simulated/Low memory with stored 15 GB.
