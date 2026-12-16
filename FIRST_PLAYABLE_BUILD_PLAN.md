# Asrama: Lampu Padam — first playable scope and build plan

Scope review · 16 December 2026

This consolidates the creator's agreed gameplay decisions. The build sequence, engineering approach, acceptance checks and session defaults below are recommendations for execution, not completed work. No playable build or Studio place has been inspected or implemented. No Studio instance was connected during this review. See [the decision record](DECISIONS_AND_FIRST_PLAYABLE.md) for discussion details and [the historical roadmap](DEVELOPMENT_ROADMAP_DRAFT.md) for the original review.

## Purpose

Prove that exploring a Malaysian boarding school while avoiding Wan is understandable, tense, fair and enjoyable to repeat, alone and with up to three friends.

The first playable is a private test build, not the full public release. Success means the complete round works and gives useful evidence about its appeal and problems. Attractive screenshots alone are not its acceptance gate.

## Agreed gameplay scope

| Area | Included |
| --- | --- |
| Players | Solo and groups of two, three and four. No task requires multiple players. |
| Camera | First-person with mobile comfort as a requirement. Crouch changes viewpoint smoothly without head bob. Other comfort settings and sensitivity values remain tuning/design choices. |
| Movement | Walk, stamina-based sprint with automatic recovery, and slower crouching. Mobile sprint/crouch toggles. Sprinting stands the player when headroom permits. No jumping or vaulting. |
| Crouch concealment | Actual lowered body and solid cover determine visibility. Crouching in the open remains detectable and costs no stamina. |
| Personal light | Toggleable unlimited-battery flashlight. Environmental lighting keeps paths recognizable. The beam does not independently attract Wan. |
| Map | One floor: Dorm 8, Bilik Prep, Bilik Warden, corridor loop and back gate. Two entrances to each objective room. No mandatory returns to Dorm 8. |
| Objective | Find one gate key on the office hook and one four-digit code on the prep-room noticeboard note. Locations are fixed for the baseline test. |
| Shared progress | Key access and code journal shared by the team. Discoveries survive catches, elimination and disconnects for that round; new rounds reset progress. |
| Gate | One operator at a time; manual code entry with journal visible. Key and correct code work in either order; both unlock the gate. Wrong entries cause a brief retry delay. Wan stays active; the operator can cancel or move away. |
| Detection | Wan uses limited forward vision with solid cover blocking sight and a brief warning before a fresh chase. |
| Pursuit | One target at a time. First fully spotted player, or nearest visible reachable player for simultaneous spotting. Retain a visible target. Respect a new target's warning when switching. |
| Lost sight | Investigate the last observed position, search locally, then patrol. No concealed-player position tracking. Reacquiring the active pursuit target resumes the chase immediately. |
| Hiding | Single-occupant steel lockers. Unseen entry conceals the player. Witnessed entry lets Wan check that locker and catch someone still inside. No random opening of lockers whose entry was unseen. Voluntary exit and limited view/audio inside. |
| Captures | Three personal chances. First two catches give a warning and automatic return to Dorm 8, preserving objectives with protection against immediate recapture. Third catch eliminates. No rescue requirement or typing punishment. |
| Escape | Each player must cross the exit. The unlocked gate stays open for the team for that round. Escaped players spectate and cannot re-enter. |
| Round end | Solo escape or elimination ends the attempt. Co-op ends when nobody is active because players escaped, were eliminated or disconnected. Show individual results; at least one escape counts as a team escape. |
| Round duration | No hard countdown. Measure completion times, hiding time and spectator waits. |
| Onboarding | Brief skippable goal/controls introduction in Dorm 8, compact objective checklist, contextual input prompts and room signs. Wan starts away from the dorm. No compulsory tutorial chores or permanent through-wall item markers. |

## Blockout arrangement

The map connection sketch in the decision record is the starting topology, not a scale drawing. Build the corridor loop first, attach the objective rooms with two usable doorways each, then add the dorm branch and recessed gate approach.

Use a handful of solid cover pieces to break sight and several low pieces to test crouching. Offset room entrances so they do not reveal the whole room from one doorway. Start with four distributed lockers, adjusting position rather than decorating them. Keep recovery away from the routine patrol without assuming Dorm 8 is a permanently safe zone.

Test corridors with four players passing Wan and each other. Establish dimensions by walking, sprinting and escaping through the greybox. The courtyard can remain enclosed scenery. Additional floors, dining hall, toilets, laundry and bicycle route are outside this first layout.

## What to build first

### 0. Prepare the project

Agree who owns the Studio place and how the editable place and eventual scripts will be backed up. Connect Studio when implementation begins; load its current guidance before choosing concrete APIs. Keep private test access and a repeatable start/restart route. GitHub currently holds design documents, not an automatic backup of the Studio place.

Create a small task board using the milestones below. Record unknowns and test findings; do not silently promote proposed defaults into agreed rules. Establish one baseline phone for real device checks before visual budgets are fixed.

**Done when:** a saved test place can be opened/recovered, the project/source backup process is understood, and the first implementation task is unambiguous.

### 1. Greybox the routes and establish the player shell

Build floors, walls, doorways, clear room labels and a temporary gate. Use simple colored blocks. Establish a minimal round roster and player states early: active, temporarily recovering, escaped and eliminated. Connect two clients early, rather than postponing multiplayer until the game is finished.

Implement comfortable first-person control, walk/sprint/crouch, stamina feedback and flashlight toggle. Verify crouch body height and camera agree, and standing is blocked where headroom is insufficient. Keep essential prompts/buttons away from thumbstick/look gestures.

**Done when:** PC and phone players can navigate both objective rooms and the loop, use stance/sprint controls, read signs, and pass each other without geometry or input problems. Nothing requires jumping.

### 2. Complete an escape loop without Wan

Add the key pickup, code note, shared journal, key application, keypad, gate opening, individual exit, result display and restart. Use fixed item positions. A different code each new round is a recommended small replay variation, with note/journal/keypad always agreeing; it is not a prerequisite to validating the first route.

The server should own critical outcomes and validate interaction requests. Keep world progress separate from individual warnings/status. Reset all temporary state between rounds, including gate state, code entry, room interactions and player state. Begin testing both solo and two clients here.

**Done when:** a player can complete a full attempt and retry; either objective order works; either gate requirement can be completed first; discoveries synchronize; a departed key finder cannot break completion; the new round starts locked and clean.

### 3. Add Wan's patrol, spotting and pursuit

Use a placeholder character. Implement the agreed patrol → spotting → chase → last-seen investigation → search → patrol behavior, then target selection. Keep tuning values editable. Produce temporary visual/debug indicators for sight and last-known position during development, excluded from ordinary player presentation.

Test walls, corners and crouched cover before relying on animations or effects. Wan's knowledge must come from observations. After sight breaks, moving elsewhere behind walls must not silently update his destination. Catch events can initially be logged while recovery is built next.

**Done when:** fresh spotting is readable, cover blocks sight, pursuit is escapable through a valid route, the correct last-seen point is investigated, and two-player distractions follow the target rules.

### 4. Add lockers and capture recovery

Build a single locker interaction and reuse it. Keep occupancy authoritative and exclusive; resolve simultaneous entry requests. Track witnessed entry from actual sight rather than simply from chase state. Restore player movement/camera correctly on exit and release occupancy on elimination/disconnect/reset.

Connect Wan's catch to personal warnings, short recovery at Dorm 8, temporary recapture protection, third-catch elimination and spectating. Only one catch may count during a capture/recovery transition. Avoid sending Wan to camp the recovery point. Restore enough stamina for a meaningful return to play; exact values are adjustable test settings.

**Done when:** unseen versus witnessed locker entry produces the intended result; leaving a witnessed locker can leave Wan checking an empty spot; nobody gets stuck hidden; three catches have the correct solo/co-op outcomes; world objectives persist through recovery.

### 5. Integrate readable feedback and onboarding

Add the agreed short introduction, contextual prompts, objective checklist, journal, keypad, warning count, results and spectator controls. Add temporary selipar footsteps, spotting cue, whistle, search/patrol lines and ambient room sound with a recorded source/licence. Audio and visuals should communicate the same threat state.

Keep flashlight light, clue text and Wan's approaching torch legible on the phone at low graphics settings. Gate UI must release control promptly on cancel, movement, capture or departure, and not become a safe pause screen. Avoid forced camera shakes and abrupt effects as a recommended comfort baseline.

**Done when:** an unfamiliar player can identify the goal and controls through the game; mobile interactions are usable; players can explain the difference between being spotted, chased and searched for.

### 6. Playtest and revise the complete greybox

Run solo, two-, three- and four-player sessions. Test repeated rounds rather than only one successful escape. Observe without coaching after initial orientation. Record gameplay and event timings with testers' agreement.

Prioritize confusing detection, impossible escapes, repeated recovery catches, objective blockers and long spectator waits. Change one relevant tuning variable or layout problem at a time when diagnosing an issue. Repeat tests affected by each change.

**Done when:** the complete loop meets the checks below and testers give enough evidence to decide whether to iterate the core design or proceed to a vertical slice.

## First session of implementation

The creator is a solo beginner and requested step-by-step teaching. Start with a saved or inspected test place, the necessary Studio panels and one anchored floor/corridor section. Walk that section to understand scale before extending the map. See [SESSION_HANDOFF_GREYBOX.md](SESSION_HANDOFF_GREYBOX.md) for the beginner lesson sequence and continuation context.

Across subsequent small lessons, complete the labeled loop and rooms, first-person controls and a basic two-client check. Walk Dorm 8 → Prep → Office → Gate and both directions around the loop. Evaluate corridor width, room exits, corners and crouch cover. Custom crouch/stamina code and a complete map are not prerequisites for the first floor lesson.

The first complete gameplay milestone after that is a peaceful objective → gate → escape → restart loop. Then introduce Wan so route, objective and UI failures can be distinguished from hunter behavior.

## Art and audio alongside the greybox

Keep early exploration bounded: one Malaysian school reference board, Wan silhouette options, a representative corridor/dorm lighting study, mobile HUD sketches and temporary sound references. Choose a visual direction after comparing options in gameplay context. Produce a full-quality representative section only after the greybox loop is promising.

Temporary assets are appropriate, but record sources and permitted use. The player-facing experience should feel like a school after lights out even before final art; room signs, torch cues and recognizable objects can provide that identity cheaply.

## Acceptance checks for the first playable

These are proposed practical checks, not claims that tests have passed:

- A complete attempt can be started, played, finished and restarted repeatedly in solo and every supported group size, without stuck objectives or stale state.
- All required actions work with keyboard/mouse and real touch controls.
- An unfamiliar tester can identify the goal, inspect the clue and attempt the gate using in-game guidance.
- The code note, journal and accepted keypad value agree. Key/code application works in either order. Two players cannot corrupt progress or concurrently own the keypad/one locker.
- Solid cover blocks sight; crouching behind suitable low cover is useful; crouching in the open does not provide unexplained invisibility.
- A fresh spotting warning is visible/audible; players can describe why they were detected. Search uses last-observed information and can end without finding the player.
- Witnessed and unseen locker entry follow the agreed rules. Emptying a locker does not trigger a remote catch.
- First/second capture recovery cannot immediately grant another warning; the third catch removes only that player's active attempt. Escaped or eliminated players cannot interact with objectives.
- Disconnects release lockers/keypad and do not remove shared critical progress. A finished round ends with no active players remaining.
- The gate stays open after one escape and resets on retry. Individual results reflect actual escape, expulsion or departure.
- Measure completion time, quit points, repeated captures, hiding and spectator time. Ask whether players want another round and observe whether they actually play it.
- Measure sustained frame rate, load behavior and readable dark scenes on the baseline phone. A 30 FPS floor is a possible initial target to agree after the actual device is chosen, not a platform rule or a currently validated guarantee.

Technical correctness alone is insufficient: if players understand the game but find it dull or frustrating, revise routes, threat pressure or objectives before expanding production.

## Open execution details

These can use documented prototype defaults once agreed; they do not require new progression systems:

- **Team capacity:** the creator is working alone and is a beginner with Studio and Luau. Teach in small practical checkpoints. Weekly availability, budget and the specific Studio place ownership/backup workflow still need establishing before calendar estimates.
- **Baseline hardware:** actual phone and PC test access.
- **Testing session access:** recommend a directly launched private test session rather than building a public lobby or matchmaking now. Late joiners could spectate until the next attempt; this remains a proposal.
- **Idle/stalling:** no hard timer does not require infinite unattended sessions. For private testing, a host-controlled abort/restart is a recommended practical tool. Public idle handling needs a later explicit decision.
- **Tuning:** speeds, stamina values, crouch height, sight range/angle, spotting/search durations, catch range, recovery protection and keypad retry delay. Use editable starting values and test them; they are not settled balance guarantees.
- **Spectating:** choose a simple view of active teammates for the prototype. Decide whether/when spectators can leave and rejoin later public sessions.
- **Ending presentation:** a short result screen referencing the mamak is recommended; a bicycle ride and cinematic are deferred.

## Scope boundaries

**Removed from the current design:** headcount, compulsory periodic dorm returns and the headcount breathing interaction.

**Outside the first playable:** extra floors/blocks, jumping/vaulting, under-bed hiding, smell/hearing senses, random unseen-locker inspections, ghost hunts, player-controlled Wan, classes, progression, save economy, paid items, public lobby/matchmaking, seasonal events, alternate endings and a rideable bicycle. Some are deferred recommendations rather than permanent rejections. Do not advertise unimplemented features.

Keep one map, one difficulty, one hunter and one escape path through shared objectives until testing supports expansion. Development-only private session tools and temporary debug feedback are acceptable without making them public gameplay features.

## Schedule

Use the milestones as the initial work order. Set calendar estimates after confirming capacity and measuring the first blockout/control milestone. Track implementation, integration, testing and rework separately. No release date or implementation duration has been promised.
