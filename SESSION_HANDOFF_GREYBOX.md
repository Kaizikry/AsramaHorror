# Asrama: Lampu Padam — handoff for the greybox learning session

Prepared 16 December 2026. This is a continuation summary, not a new game pitch.

## User's latest request and how to continue

The creator is building the game **alone** and is a **beginner in Roblox Studio and Luau**. They want step-by-step guidance starting with the greybox map, in a separate chat that retains the planning discussion. Begin that teaching task; do not restart the design interview or ask them to reconfirm already agreed mechanics.

Teach in small practical checkpoints. Explain unfamiliar terms and the purpose of each step, show where to act, state what the result should look like, and check the result before moving into dependent work. Avoid a giant script dump or silently generating the whole map when the user is trying to learn. Exact implementation assistance can adapt to the user's preferences.

The immediate goal is a saved, walkable greybox of the school wing. A greybox is simple geometry used to test space, routes and scale before detailed art. Begin with Studio readiness and a clean or inspected place, then basic floor geometry. Do not start with final models, monetization or the full NPC system.

## Read these documents

1. **This file** for context and the immediate next task.
2. [FIRST_PLAYABLE_BUILD_PLAN.md](FIRST_PLAYABLE_BUILD_PLAN.md) for the consolidated scope, build order and proposed acceptance checks.
3. [DECISIONS_AND_FIRST_PLAYABLE.md](DECISIONS_AND_FIRST_PLAYABLE.md) for detailed agreed rules and the map connection sketch.
4. [README.md](README.md) for the repository overview.

[DEVELOPMENT_ROADMAP_DRAFT.md](DEVELOPMENT_ROADMAP_DRAFT.md) is a **historical first proposal**, partially superseded. Its headcount-focused milestones, eight-player scope and related features are not current requirements. The creator's later decisions take precedence over the original concept and any older recommendations.

## Project intent and context

- Working title: **Asrama: Lampu Padam**.
- Fictional setting: SMK Asrama Bukit Sunyi, a rural Malaysian boarding school at night. Dorm 8 is the start; the original motivation is sneaking out to watch football at Mamak Bistro Sinar.
- Intended experience: scary exploration with recognizable Malaysian details and moments of comedy. Avoid Warden Wan, gather escape information and get out with friends.
- References supplied by the user: **Malam Sama Opah** and **Monochrome**, specifically exploration, avoiding detection and being chased. This does not authorize copying assets or assume every feature of those games.
- Long-term intent: a proper public game, developed from a small validated first playable.
- Development approach: gameplay greybox and bounded visual/audio exploration first, then a complete tested round, a representative section at intended quality, production, beta, limited release and ongoing operation.
- The user initially expected concept art to come first and accepted prototype-first development with limited art/audio exploration alongside it.
- The user asked for detailed design discussion one decision at a time and accepted the rules summarized below. We used a grilling discussion to test the concept, not to turn every provisional balance value into a fixed requirement.

## Decisions already agreed

### 1. Players and camera

- Support **solo, two, three and four players**. No objective requires a second person.
- Use **first-person**, with comfortable mobile camera movement.
- Avoid head bob for crouching; broader comfort recommendations include no forced shake/roll, no sudden field-of-view effects and adjustable sensitivity. Numerical settings still need testing.

### 2. Movement and flashlight

- **Walking, stamina-based sprinting and crouching** are included. The user explicitly added crouching after a proposal to omit it; do not accidentally remove crouching.
- Sprint stamina recovers automatically; mobile sprint is tap-to-toggle.
- Crouching moves more slowly, lowers the actual body and viewpoint and allows concealment behind sufficiently tall solid cover. It is not invisibility in the open.
- Crouching uses no stamina and is tap-to-toggle on mobile. Use a smooth camera-height change. Sprinting stands the player when there is sufficient headroom.
- No jumping or vaulting in the first playable; required routes remain walkable.
- Everyone has a toggleable flashlight with **unlimited battery**. Keep routes recognizable through environmental lighting with the flashlight off.
- Flashlight beams do not independently alert Wan in this initial vision-based design. His torch should be visually distinguishable.

### 3. Escape objectives and shared progress

- Find **one gate key** on a visible hook beside Wan's desk in **Bilik Warden**.
- Find **one complete four-digit code** on a clearly labeled gate-maintenance note on the noticeboard in **Bilik Prep**.
- Both rooms are accessible in either order without the key/code. Start with fixed item locations.
- A new code per round is a recommended small variation, not a prerequisite for the first blockout. Any implemented code must agree across clue, journal and keypad.
- One pickup grants **shared team key access**; reading the clue updates a **shared code journal**.
- Discoveries and completed requirements survive captures, elimination and disconnects for the current attempt. They reset for a new round.
- Cooperation must work without voice chat.

### 4. Gate interaction and outcomes

- Players deliberately enter the four digits at a keypad with the journal visible beside it. Large mobile buttons.
- One operator at a time. Wan/world remain active and the operator stays vulnerable.
- Close or move away to leave the keypad immediately; capture closes it too. Release ownership on departure/disconnect.
- Apply the shared key through a gate interaction. Key use and correct code entry work in either order; accepted progress remains completed. Both conditions unlock the gate.
- Wrong entries give clear feedback and a brief retry delay without resetting collected objectives. Exact delay remains a test value.
- The gate stays unlocked for everyone **for that round**, not permanently across rounds.
- Each player must cross the exit personally. Escaped players spectate and cannot re-enter.
- End when no active players remain: everyone escaped, was expelled or disconnected. Display individual outcomes. At least one escape is a team escape, but personal escape credit belongs only to those who crossed.
- Solo escape or elimination ends that attempt immediately.
- **No hard round timer** for the first playable. Measure completion times, hiding and spectator waits; reconsider a deadline only if testing supports it.

### 5. Wan's detection and pursuit

- Wan patrols using a limited forward view. Solid cover blocks sight.
- A fresh detection has a **brief, readable spotting warning**, then a chase if exposure continues. Exact range, angle and time remain tunable.
- Pursue **one target at a time**. Choose the first fully spotted player; for simultaneous spotting choose the nearest visible, reachable player.
- Retain the current target while sight holds. After losing sight, another fully spotted player may become the target after that player's normal warning.
- On losing sight: go to the **last observed position**, search locally, then return to patrol if unsuccessful. Do not track the hidden player's live location.
- Reacquiring the active pursuit target resumes the chase immediately rather than granting a new warning at every corner.
- Roughly 8–12 seconds of search was suggested as a starting experiment, **not locked balance**.
- Wan periodically passes his office rather than permanently camping the key. Begin him away from the dorm.
- No extra hearing, smell or flashlight-detection sense is needed for this initial prototype; these were deferred recommendations, not a permanent rejection of future experiments.

### 6. Lockers and captures

- Steel lockers are the first playable's **single dedicated hiding type**, one occupant each, with a limited view through vents and audible surroundings.
- Unseen entry hides a player, including after breaking sight during a chase.
- If Wan sees entry, he approaches and checks that locker. Capture only if the player is actually still present; leaving can result in an empty locker check.
- No random opening of lockers whose entry he did not witness. No breathing task or forced hiding timer. Players can leave voluntarily.
- Each player has **three personal chances**. First two catches give warnings and automatically return the player promptly to Dorm 8, preserving objectives and preventing immediate recapture.
- Provide enough recovery stamina to resume meaningful play; exact amounts, transition and protection durations are tunable. Wan disengages rather than camping the recovery point.
- Third catch eliminates that player. Solo gets failure/retry; co-op gets spectating while others continue.
- No typing punishment, required teammate rescue, or paid revive is needed. Long spectator waits are a known playtest risk.

### 7. Onboarding

- Brief, skippable goal/controls introduction in Dorm 8.
- Example tone: sneak out to watch the match, find the gate key/code, and "jangan kantoi dengan Wan".
- Compact objective checklist, contextual PC/touch prompts, readable room signs and spotting feedback.
- No mandatory tutorial chores, long opening cinematic or permanent through-wall item markers.
- Test whether unfamiliar players understand without live coaching.

## Agreed map and immediate greybox work

**One floor, one corridor loop, two entrances to each objective room.** Playable spaces are Dorm 8, Bilik Prep, Bilik Warden, connecting corridors and the back-gate approach.

Connection sketch, not fixed dimensions:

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

Blockout recommendations, still adjustable through walking tests:

- A small enclosed/scenic courtyard occupies the center; no additional courtyard shortcut is necessary.
- Corridors remain usable without passing through objective rooms. Offset doorways or interior cover to avoid uninterrupted sightlines.
- Both objective rooms have two usable entrances/exits so an attentive solo player has options.
- Place solid tall cover for sight breaks and a few low cover pieces for crouching.
- Start with four distributed lockers, not a cluster at the key. Space for player interaction and traffic matters.
- Put the keypad in a recessed approach with cover nearby and a retreat onto the loop. It is not guaranteed safety.
- Keep Dorm 8 off routine patrol routes, but permanent dorm invulnerability has not been approved.
- Use simple labeled colored blocks, accessible door openings and basic neutral lighting. Detailed decoration and moving-door systems are unnecessary at this stage.
- Dimensions and speeds are not fixed. Validate player scale, headroom, passage width and routes in play mode. Check multiple players early; avoid turning every geometry measurement into another design interview.

### Suggested beginner lesson sequence

1. Verify Studio readiness and inspect the intended place before editing. If no place is open, help the user open a Baseplate. Follow the current Roblox setup guidance and required manual sign-in steps. Never request credentials.
2. Save a clearly named local test place and establish its backup location. Explain that GitHub design docs alone do not back up a Studio place.
3. Introduce only the panels/tools needed now: Explorer, Properties, a basic Part and movement/scaling. Use current UI guidance rather than guessing labels.
4. Make one anchored test floor or corridor section, explain size/position/collision, then walk it to establish scale.
5. Extend it into the loop and mark the courtyard, keeping the geometry editable and named clearly.
6. Add the two objective rooms with two entrances each, then the dorm and gate approach.
7. Add simple room labels, cover and placeholder locker positions. Keep the initial map bright enough to inspect.
8. Walk the complete route in both directions. Save, record what exists and note the next checkpoint. Add basic first-person/movement functionality as a following subtask; custom crouch/stamina are not prerequisites for placing the first floor.

This is a recommended teaching sequence, not completed map work. Explain each small action and verify before dependent steps. Offer direct Studio assistance where available, while respecting the user's desire to learn.

## Subsequent build order

Walkable greybox and player controls → complete key/code/gate/escape/restart loop without Wan → Wan patrol/spot/chase/search → lockers and captures → feedback/onboarding → repeated solo and 2/3/4-player tests → representative section at intended art/audio quality.

Introduce multiplayer checks early and keep critical state validated by the server. Exact APIs and project architecture must follow current Studio guidance when implementation starts; no scripts have been written yet.

## Removed, deferred and still open

**Explicitly removed:** scheduled headcount, compulsory returns to bed and breathing minigame. Do not bring these back. The user removed them because they interrupt exploration.

**Outside the initial playable:** eight-player rounds, extra school blocks/floors, jumping/vaulting, under-bed hiding, ghost hunts, smell/hearing systems, classes, progression/economy, purchases, public lobby/matchmaking, seasonal events, multiple endings and a fully rideable bicycle. Some are later possibilities, not permanent cancellations.

The original concept had a ninth-bed ghost and a protective-Wan reveal, care-package class rolls, Merit progression and events. The ghost trigger, headcount-dependent perks/badges, narrative count logic and "Cukup Lapan" secret ending need redesign if retained. They are not first-playable requirements.

Cultural boundaries proposed in the original concept: no surau scares, respectful treatment of prayer/religion, sad rather than gory ghost. Revisit original source only if later story work needs it. Do not let original feature lists override later user decisions.

**Known:** solo beginner creator; public-game ambition; step-by-step teaching requested.

**Unknown:** weekly availability, budget, test phone, detailed visual direction, asset workflow, Studio sign-in status and current place contents. Do not block the first floor lesson on a full business questionnaire.

**Proposed practical defaults:** private test session rather than a production lobby, late joiners spectating until next attempt, host abort/restart for testing and a simple mamak-referencing results screen. These remain recommendations, not silently approved rules.

## What has actually been done

- Read and reviewed the supplied concept, discussed the revised gameplay and wrote the planning documents.
- Saved the design documents to the public repository: **https://github.com/Kaizikry/AsramaHorror**, default branch **main**.
- Used the connected GitHub tools to create/update and verify documents. No build, place, Luau scripts, final assets or gameplay tests have been produced in this chat.
- The local workspace initially had an unborn Git `master` branch with no remote. Files exist locally, but do not assume local Git is synchronized with GitHub. Inspect before using git commands. The last CLI authentication check was unauthenticated; connected GitHub tools had repository write access. Recheck rather than assuming authentication persists.
- At the latest Studio check, one instance was discoverable but reported **Place is not open**. No place was inspected, created or edited. Recheck live state in the new session; do not claim Studio is ready or that the game exists already.
- The user has authorized continuing the design/progress record in their GitHub repository. Save meaningful milestones and verify uploads; do not claim place geometry is backed up there until its actual source/place file is saved.

## Continuity checklist for the next assistant

Read this handoff and the build plan; retain the confirmed mechanics. Inspect live Studio state and existing files. Begin the beginner greybox lesson at the first missing checkpoint. Record real progress separately from planned tasks. Use current Roblox tools/skills before giving engine or UI-specific instructions. Avoid publishing, unrelated project changes or replacing existing work without inspection. Continue from the learner's actual progress rather than restarting the pitch discussion.
