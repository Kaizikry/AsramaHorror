# Asrama: individual escape, results and round restart

Prepared 17 December 2026 for a NEW SESSION explicitly requested by the user.

Latest exact request:
> The gate opens and the movement controls are back. Can you add individual escape, results and a round restart next? Do it in a new session.

## Confirmed starting checkpoint

The learner has now personally confirmed the gate opens and movement controls are back. Preserve that working checkpoint. Do not repeat the missing-HUD investigation or gate implementation unless a new failure appears.

Read this, SESSION_HANDOFF_GATE_COMPLETE.md, the latest GREYBOX_PROGRESS.md, src/README.md, relevant installed source, FIRST_PLAYABLE_BUILD_PLAN.md and DECISIONS_AND_FIRST_PLAYABLE.md. SESSION_HANDOFF_GATE_AND_MOVEMENT.md and SESSION_HANDOFF_GREYBOX.md retain historical context; their starting implementation status is outdated.

## Workspace and saves

- Local project: C:\Users\ROG STRIX\OneDrive\Documents\ChatGPT\Roblox asrama.
- Codex project ID: ac01fc62-a687-4dde-b738-ea661c8a4dcc. Use the existing local environment.
- Roblox Asrama: place 80264638023595, universe 10777076477; last discovered Studio 24845531-f108-41ce-8466-31f4014cd222. Rediscover before engine work.
- Saved place version **34**, not published. Last left in Edit; inspect current state.
- GitHub Kaizikry/AsramaHorror main, verified gameplay/docs commit **23dbac5e7a03a091063603ba8103075f23ceefe1**. All 15 files in that save were fetched back and matched. The user explicitly approved that upload after automatic approval review required export authorization. This new request/handoff is recorded locally after that commit.
- Local Git is still an unsynchronized/unborn checkout with no reliable push setup. Prefer connected GitHub tools for meaningful authorized saves; do not overwrite user changes or force refs. No full local place backup exists.

## Requested implementation

Implement the next small playable checkpoint directly in the existing inspected place: individual escape through the unlocked gate, readable results, and a repeatable new attempt. User authorizes the work; no pitch interview, map rebuild or repeated edit permission question. Use current Roblox tools/skills and documentation before engine work. The user previously requested roblox-game and ponytail; both are installed. No fullstack skill was found. No subagents are needed.

Preserve these agreed decisions from the design documents:

- Gate unlock is shared and remains open for the current attempt. Each active player must actually cross the exit to earn personal escape; unlocking alone does not escape anyone.
- An escaped player spectates and cannot re-enter gameplay or operate objectives. Remaining active teammates continue playing.
- Solo escape ends the attempt immediately. Co-op ends when nobody remains active because everyone escaped, was eliminated or disconnected. Do not end on the first co-op escape.
- Results distinguish individual outcomes and show the number escaped. At least one escape counts as a team escape; personal escape credit belongs only to players who crossed.
- A new attempt relocks the gate, clears discoveries/journal/accepted requirements/operator/retry state, generates the one definitive code consistently, restores player state, movement/camera/flashlight/UI and returns players to Dorm 8. It must work repeatedly without stopping Studio Play.
- No hard round timer, mandatory headcount or permanent cross-server progression. Wan, lockers, warning/capture consequences and polished onboarding remain later checkpoints. Establish player/round states compatible with future recovering/eliminated players without implementing their full systems prematurely.
- Update objective eligibility so escaped/spectating/eliminated/recovering players cannot keep interacting. Existing living-character checks alone are insufficient once spectator/round states exist. Release keypad occupancy when transitioning out of active play.
- Server owns round membership, escape validation, outcomes and reset. Handle double triggers, crossing while locked, repeat escape, departure, round-boundary stale requests, late joins and restart contention. Choose the smallest coherent operational behavior for previously undecided restart ownership/late joins, explain it plainly and record it; do not silently present new defaults as prior design decisions.
- Inspect the actual area beyond the gate and add only the minimal safe exit geometry/trigger needed. The current greybox gate is a hidden/noncolliding block on unlock; no exit trigger/landing/outcome exists yet. Preserve the established routes/cover.

Complete implementation and appropriate checks, save Studio without publishing, verify source/docs saves, then give the solo beginner one small practical playtest. Real two-client checks are still pending; do not call sentinel tests a real multiplayer test.

## Existing services and reset interfaces

- ReplicatedStorage.AsramaObjectives: HasGateKey, JournalCode, GateKeyApplied, GateCodeAccepted, GateUnlocked, KeypadOperator; GateRequest RemoteEvent.
- ServerStorage.AsramaRoundState.GateCode is the single definitive four-digit string. PrepCodeService.GetCode reads it. Never generate a second keypad code or compare against client journal truth.
- GateService.Reset resets only gate accepted/operator/retry state. **GateService.ResetAttempt** also calls GateKeyService.Reset and PrepCodeService.Reset; reuse this for a full new attempt. GateService.Release(player) releases an operator.
- AsramaGate startup initializes key/note idempotently then gate. AsramaGateKey and AsramaPrepCode startup scripts still exist. Inspect/reconcile startup ownership when adding a round controller so a late Init does not reset an active attempt.
- ObjectiveInteraction.canUse centralizes membership/alive/distance/collidable LOS for key/note/gate. GateKeyService.TryCollect, PrepCodeService.RecordForTeam, GateService.ApplyKey/OpenKeypad/Submit are server-facing consumers. Inspect all callers before adding round eligibility.
- Client scripts: AsramaObjectives (shared status/journal), AsramaGate (modal keypad), AsramaSprint, AsramaFlashlight. All current ScreenGuis ResetOnSpawn=false; avoid duplicate UI/listeners across retries.
- CCL/Input Action System: walk16/sprint24/crouch8; Shift/Ctrl, touch toggles. Native first-person camera. Preserve current headroom behavior, unlimited flashlight and night lighting.

## Movement and tool caveats

Prior intermittent missing HUD was reproduced as a stalled @rbx/AvatarAbilities require before UI creation. Startup is now isolated and HUD diagnostics remain visible. MovementReady and AsramaStamina.MovementStatus describe readiness; stalled character/package loading gets a restart-Play message after 12 seconds. Underlying Roblox library/asset loading and a separate locomotion animation warning are not solved. User now confirms controls are back; preserve the fix and don't claim to have patched Roblox internals.

Some fresh Play tests had delayed avatar creation and HTTP asset timeouts; wait for a living, ready character before player-dependent checks. A connected physical controller can change PreferredInput and send unwanted UI/movement input. Any diagnostic anchors, visibility guards or cameras must remain Play-only and be discarded. Touch buttons intentionally follow PreferredInput; stamina bar should always exist.

CCL's native camera ignored Modal pointer release in testing. AsramaGate frees MouseBehavior after camera update while open and sinks mouse/right-stick look without changing camera type/CFrame or disabling movement. Restore/reset cleanly for spectators/results/restart. Galaxy A06 landscape and portrait layouts were checked; journal remains visible and bar reflows while keypad is open. Studio's injected mouse clicks were inaccurate in the simulator; real Studio-window @oai/sky clicks worked. Read current computer-use skill and returned window selection if needed. Restore simulator/orientation/graphics after testing.

Ten developer specs under tests/ passed at the checkpoint: sprint_state, crouch_headroom, flashlight_protocol, gate_key_pickup, prep_code_journal, movement_hud.client, movement_startup.client, gate_unlock, gate_lifecycle, keypad_pointer.client. These are checks to execute in Studio, not runtime Scripts. Lifecycle checks included real death/respawn; true multiplayer/late-join/disconnect and real-phone tests remain pending.

An attempted diagnostic feedback submission to Roblox was rejected by automatic approval review because external diagnostic disclosure was not authorized. No feedback was sent. Do not retry that disclosure through another route without explicit user authorization. This does not block local gameplay implementation.
