# Asrama: Lampu Padam — current decisions and first playable

Discussion record · 16 December 2026

This is the current design direction. It supersedes conflicting proposals in DEVELOPMENT_ROADMAP_DRAFT.md and the original concept. The original concept remains reference material rather than an instruction to implement every feature.

## Confirmed by the creator

- Develop toward a proper public game, starting with a small scope.
- Onboarding uses a brief skippable introduction in Dorm 8, an objective checklist, contextual controls, room signs and readable spotting cues. Wan starts away from the dorm. The creator accepted this approach, including no mandatory tutorial chores or permanent item markers.
- Discuss details one at a time before settling the first playable.
- Remove the headcount mechanic. Exploration must not be interrupted by compulsory returns to the dorm.
- Center play on exploring the school, avoiding Wan's detection, and being chased when he sees the player.
- Support solo, two, three and four players. Eight-player design is superseded.
- Use a first-person camera. The creator wants immersion and fear with camera movement that remains comfortable for mobile players. Specific comfort settings remain recommendations to test rather than settled tuning values.
- Use stamina-based sprinting with automatic recovery and tap-to-toggle sprint on mobile. Exact speeds, duration and recovery timing remain tuning decisions. Walking while exhausted and recovery while walking are recommendations pending detailed movement design.
- The first playable requires one gate key and one four-digit code to open the back gate. Locations, shared progress and keypad behavior have since been agreed below; exact timing and layout dimensions remain test values.
- Wan uses vision-based detection with a brief warning before starting a chase. The creator accepted the proposed system of limited forward vision, solid cover blocking sight and readable spotting feedback. Exact range, timing and feedback presentation remain tuning/design decisions.
- After losing sight, Wan investigates the last observed position, searches nearby, then returns to patrol if unsuccessful. He does not track a concealed player's live position. Reacquiring sight during the active pursuit/search resumes the chase immediately; the initial warning is for a fresh encounter. The creator accepted this behavior; search duration remains provisional tuning.
- The first playable uses steel lockers as its single dedicated hiding type, one occupant each. Unseen entry conceals the player, including after breaking sight during a chase. Witnessed entry makes Wan approach and check that locker; he catches the occupant only if still present. He does not randomly open lockers whose entry he did not witness. Players can enter/exit on touch or PC and have limited visibility and audible surroundings inside. No breathing task or forced hiding timer. The creator accepted these rules.
- Each player has three personal chances. The first two catches give warning letters and automatic recovery; the third eliminates that player for the attempt. Solo elimination leads to failure and retry; co-op elimination leads to spectating while remaining players continue. The creator accepted this baseline. The preceding recovery proposal returns players promptly to Dorm 8, preserves objective progress and prevents immediate recapture; transition/protection durations remain to be tuned. Spectator downtime remains a playtest concern.
- Gate key access and the code journal are shared team progress. One key pickup enables any active teammate to use it; examining the code clue records the digits for everyone. Players still deliberately enter the code at the keypad. Discoveries persist through catches, elimination and disconnects for the current round, then reset for a new round. The creator accepted these rules.
- Objective locations are the office key hook in Bilik Warden and the gate-code note on the Bilik Prep noticeboard. The creator accepted the proposed placements. Both rooms are accessible in either order without those objectives. Initial testing uses fixed locations; changing the code per round remains the proposed replay variation. Wan periodically passes the office rather than permanently guarding its key.
- Gate interaction rules are confirmed: the operator remains vulnerable, can cancel immediately, and can read the shared journal beside the keypad. One player operates it at a time. Shared key use and correct code entry work in either order and persist for the round; both unlock the gate. Incorrect codes cause a brief retry delay without losing objectives. Exact delays and interaction ranges remain tuning values.
- Movement includes walking, stamina-based sprinting and crouching. Crouching slows movement and lowers the character/viewpoint to use solid cover; it does not conceal a player in the open. It costs no stamina, uses mobile tap-to-toggle and a comfortable camera-height transition, and exits to stand for sprinting when headroom permits. The creator accepted these rules. Exact speeds and heights remain test values. Jumping and vaulting remain outside the initial movement scope.
- Every player starts with an unlimited-battery flashlight. The creator accepted the proposal for toggle controls, readable environmental lighting and no separate flashlight-beam detection sense for Wan in the first playable. Detailed lighting values remain test decisions.
- Wan pursues one player at a time. He chooses the first fully spotted player, or the nearest visible reachable player if several finish spotting together. He retains a visible target; after losing sight he can switch to another fully spotted player, with that player's warning respected. Otherwise he investigates and searches as agreed. The creator accepted these targeting rules.
- Individual escapes are confirmed: the unlocked back gate stays open for everyone for that round, but each player must cross it to escape. Escaped players spectate; the round ends when no active players remain. Individual results distinguish escape from elimination/disconnection. At least one escape counts as a team escape; solo escape completes the round immediately.
- The first playable has no hard round timer. Completion time will be measured during tests; a deadline is a possible later change rather than a current rule.
- The creator accepted a single-floor corridor loop with two entrances to each objective room. The map contains Dorm 8, Bilik Prep, Bilik Warden, connecting corridors and the back gate. Room dimensions, exact cover and locker positions remain greybox decisions.
- Malam Sama Opah and Monochrome are creator-supplied references for exploration and evading a hunter. This does not imply copying all their features or adopting an unverified description of their mechanics.
- The creator is developing alone and is a beginner in Roblox Studio and Luau. They want step-by-step guidance starting with the greybox map. Budget, weekly availability and the baseline test phone remain unknown. The creator broadly accepts the earlier recommendations, except the explicitly revised features above.

## Consequences of removing headcount

- Remove return countdowns, bed attendance checks, breathing minigames and headcount rewards/quests/badges.
- Sleepy AI dormmates are no longer needed to satisfy a solo attendance check.
- Ketua Dorm's attendance perk has no function under the new design; classes remain deferred and any eventual perk needs redesign.
- Headcount can no longer trigger the ghost hunt. Whether to retain the ghost, its trigger and its counterplay are later decisions.
- The ninth bed and Wan's protective history can remain story possibilities, but the original counting reveal and Cukup Lapan ending need rewriting if retained. They are not silently approved for the first playable.
- Revise difficulty descriptions and sample-round fiction that depended on scheduled counts.
- Dorm 8 can remain the starting location and a place to explore. It has no mandatory recurring return role.
- Public lobby capacity, transport and matchmaking remain undecided; four players is the supported round size, not an approved lobby specification.

## Revised test question

Does exploring for an escape objective while avoiding Wan create understandable tension, enjoyable chases and a desire to try again, both alone and with friends?

Proposed loop: explore → discover useful information or an item → navigate around Wan → flee and break sight if detected → recover or hide → continue objective progress → escape.

The core detection, pursuit, hiding, capture and escape rules are agreed below. Exact timing, speeds, interaction distances and detailed feedback still require design and playtesting.

## First-playable scope review

The agreed gameplay is consolidated in [FIRST_PLAYABLE_BUILD_PLAN.md](FIRST_PLAYABLE_BUILD_PLAN.md). This overview mixes confirmed features and explicitly identified presentation recommendations:

- One compact school section with connected paths and at least one route around the hunter. Use a dorm, corridors and a few useful rooms rather than the full campus.
- One NPC Wan with patrol, readable sight detection, chase, last-known-position search and return to patrol. Behavior can begin simply and expand as tests require.
- First-person controls, walking, stamina sprint, crouching and the agreed gate/locker interactions. Numerical tuning and exact UI layout remain open.
- One clearly communicated hiding interaction. Escaping pursuit should involve player decisions rather than a hunter that always knows the player's current location.
- One shared gate key from the office and a four-digit code from the prep-room note, entered at the back-gate keypad. The mamak remains the proposed destination; the prototype ending presentation needs agreement.
- Three personal chances, automatic recovery after catches one and two, and elimination on catch three, using the confirmed solo/co-op outcomes.
- Reliable solo and 2/3/4-player sessions, with critical progress recoverable if someone leaves.
- Clear success/failure feedback and round restart.
- Temporary but recognizable selipar, torch and voice cues, plus readable lighting and basic UI.
- PC and touch usability as an accepted planning direction; choose actual test devices before fixing performance budgets.

Keep classes, paid packages, progression, ghost hunts, human-controlled Wan, events, alternate endings and a fully rideable group bicycle outside the initial experiment unless later discussion explicitly changes that scope.

## Revised roadmap

1. Agree the camera, movement, objective, Wan behavior, hiding, capture consequences and map needs through sequential discussion. Record decisions here.
2. Build a small greybox experiment: movement and interaction, Wan's sight and chase, routes to escape pursuit, and a basic objective.
3. Connect it into a complete round and test solo plus all three multiplayer sizes. Observe clarity, fair detection, chase recovery and useful cooperation.
4. Produce one representative section at intended art/audio/UI quality and validate it on the baseline phone.
5. Expand only the validated design into the agreed public-release scope.
6. Closed beta, limited release, launch and ongoing maintenance, using the evidence gates and platform references from the earlier review where still applicable.

Early visual work remains useful: Malaysian school references, Wan silhouettes, corridor lighting, mobile UI and the sound palette. Full-campus asset production follows gameplay scale and layout decisions.

## Next discussion

Camera decision settled: first-person, with mobile comfort as an explicit requirement. Proposed starting settings are no head bob, no forced camera shake or rolling, no sudden field-of-view changes, adjustable look sensitivity, and a mobile sprint toggle. These settings still need agreement and testing.

Sprinting decision settled: stamina-based sprinting, automatic recovery and mobile tap-to-toggle. Exact speeds, sprint duration and recovery time follow testing; no paid stamina upgrades are proposed.

Escape requirements settled: one gate key and one four-digit code open the back gate, with one prep-room clue and shared objective progress. A simple escape screen remains the recommended initial ending presentation. No task should require another player's presence because solo is a confirmed requirement.

Initial detection settled: vision-based detection with a brief warning before pursuit. Exact timing, range, indicator and whether torch direction exactly matches detection remain to be designed and tested. Hearing and smell are deferred recommendations, not confirmed omissions.

Pursuit decision settled: chase → last-seen-position investigation → local search → patrol. Wan stops receiving a concealed player's live position. Reacquiring sight during pursuit/search resumes pursuit immediately. Roughly 8–12 seconds of searching remains a test hypothesis, not approved tuning. Communicate the different states through movement, voice and audio.

Hiding decision settled: the confirmed locker rules above. Distribute enough accessible lockers for up to four players. Hiding does not advance objectives. Under-bed hiding and randomized locker inspections remain possible later experiments, not first-playable commitments.

Capture decision settled: three personal chances, automatic recovery after catches one and two, elimination on catch three, solo retry and co-op spectating. Tune capture transitions, recovery stamina and protection. No typing punishment or teammate-dependent release is planned for the first playable. Individual escape outcomes and round termination are settled in the escape outcome decision below. Revisit elimination if spectator downtime harms the group experience.

Team objective progress settled: shared gate key access and a shared code journal, with manual keypad entry and current-round persistence as recorded above.

Objective placement settled: office key hook and prep-room noticeboard clue. Keep the note clearly labeled and readable on phones. The prototype clue can become a more involved puzzle later if testing supports it.

Map decision settled: a single-floor corridor loop, with two entrances to each objective room. Proposed blockout arrangement: four corridor junctions form the loop; Dorm 8 branches off the southwest junction, the back gate branches off the northeast junction, Bilik Prep connects the northwest and southwest junctions, and Bilik Warden connects the southeast and northeast junctions. The regular corridor loop remains usable without entering either objective room. Offset doorways or interior cover should prevent long unbroken sightlines. A small enclosed/scenic courtyard can occupy the center without adding a shortcut. These exact placements are greybox recommendations rather than locked dimensions.

Blockout recommendations: use four distributed single-occupant lockers with adequate interaction clearance, rather than clustering hiding beside the key. Place the gate keypad in a recessed approach with nearby solid cover and room to retreat onto the loop. It is not a guaranteed safe zone. Keep Dorm 8 off routine patrol paths to support recovery, without silently deciding it is permanently invulnerable. Start Wan away from the player start. Use landmarks and readable signs for navigation. Keep initial doorways simple; moving door mechanics are not a prerequisite to testing this layout. Validate corridor widths with four moving players and Wan; determine dimensions through greybox walking, sprint and search tests. No extra floors, toilet block, dining hall, laundry or vehicle route are proposed for this initial layout.

### Map connection sketch

Connections only; not a scale drawing.

```mermaid
flowchart TB
    N[North corridor] --- E[East corridor]
    E --- S[South corridor]
    S --- W[West corridor]
    W --- N
    P["Bilik Prep · Code"] --- N
    P --- W
    O["Bilik Warden · Key"] --- E
    O --- S
    D["Dorm 8 · Start and recovery"] --- W
    G["Back gate · Exit"] --- N
```

Round timer decision settled: the first playable has no hard round countdown. Record completion time and hiding/spectator downtime during tests. Wan and personal chances provide pressure; a deadline can be reconsidered if rounds stall. Idle-player handling remains undecided, and finished rounds must still terminate.

Escape outcome decision settled: unlocking the back gate opens it for the whole team for the remainder of that round. Each active player must cross the exit to escape personally, then spectates without re-entering. Remaining players can continue. The round ends when nobody remains active because all players escaped, were eliminated or disconnected. Report individual outcomes and the number escaped; at least one escape counts as a team escape, while personal escape credit belongs only to players who crossed the exit. Solo escape ends the round immediately. The gate resets for a new round. Anti-stalling and spectator downtime still need testing.

Multiplayer targeting settled: pursue one player at a time. Chase the first fully spotted player; if several complete the spotting interval simultaneously, choose the nearest visible, reachable player. Keep the current target while sight is maintained. After losing sight, another fully spotted player can become the target after that player's normal spotting warning; reacquiring the active pursuit target resumes pursuit immediately as agreed. With nobody else spotted, investigate the last-seen position, search and return to patrol. Tune distraction exploits through co-op tests rather than silently introducing hidden-player tracking or extra hunters.

Personal lighting settled: each player starts with an unlimited-battery flashlight. The accepted proposal uses a mobile button/PC key to toggle it, readable clues on phones, enough environmental light to recognize routes with the flashlight off, and a distinct appearance for Wan's torch. The flashlight beam does not separately attract Wan in the initial vision-only design. Actual light intensity, beam width and button placement remain to be tested.

Movement scope settled: walking, stamina-based sprinting and crouching are included. The creator explicitly added crouching to the proposed movement set. Jumping and vaulting remain outside the first-playable scope.

Crouching behavior settled: slower movement, lowered character and first-person viewpoint, actual concealment behind suitable solid cover, and continued detectability in the open. Crouching costs no stamina, uses mobile tap-to-toggle and a smooth height transition without head bob. Sprinting exits crouch when there is sufficient headroom. Exact stance height and movement speed remain test values. Include suitable low cover in the blockout. Crawl tunnels, under-bed hiding and hearing modifiers are not implied by this decision.

Gate interaction settled: Wan and the world stay active while the keypad is used; the operator remains vulnerable. Closing the keypad or moving away exits immediately, and capture closes it. Show the code journal alongside large mobile keypad buttons. One player operates the keypad at a time. A simple gate interaction applies the shared key; key use and successful code entry work in either order. Accepted progress persists for the round, and both requirements unlock the gate for the team. Wrong codes give clear feedback and a short retry delay without resetting collected objectives. Exact interaction range and retry delay remain tuning values. Release keypad occupancy if its operator leaves, is caught or disconnects.

Onboarding settled: a brief skippable goal/controls introduction in Dorm 8, a compact objective checklist, contextual PC/touch interaction prompts, readable room signs and clear spotting feedback. Wan starts away from the dorm to allow orientation, without granting permanent invulnerability. Use ordinary play rather than compulsory tutorial chores, long cutscenes or permanent through-wall item markers. Test unfamiliar players without live coaching.

Scope review and execution plan: see [FIRST_PLAYABLE_BUILD_PLAN.md](FIRST_PLAYABLE_BUILD_PLAN.md) for the consolidated feature list, ordered milestones, acceptance checks and proposed session defaults. Core gameplay decisions are agreed; engineering details and operational defaults remain clearly marked as proposals. The creator is a solo beginner; confirm weekly availability and a baseline phone before calendar estimates. No implementation has started. The user requested a new guided greybox session; begin from [SESSION_HANDOFF_GREYBOX.md](SESSION_HANDOFF_GREYBOX.md), which preserves the design and beginner lesson checkpoints.
