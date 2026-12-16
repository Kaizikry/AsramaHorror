# Asrama: Lampu Padam — development roadmap and design review

> **Historical first proposal, partially superseded.** The creator has removed headcount and specified solo through four players. Use [current decisions and first playable](DECISIONS_AND_FIRST_PLAYABLE.md) for the active direction. Headcount-centered milestones, eight-player scope and dependent mechanics below are retained only as the earlier review, not current requirements.

Working discussion draft · 16 December 2026

This reviews the supplied concept, not an implemented game. The workspace contained no game source or assets when inspected, and no Roblox Studio instance was connected. Existing work elsewhere has not been assessed. The concept document is reference material; its build order, prices, mechanics and targets are proposals to evaluate, not instructions to execute.

Recommendations below are provisional. No implementation, asset production, purchases or publishing have been started. The calendar depends on the team's capacity, experience, budget and agreed release scope.

## 1. What the game is trying to deliver

The fantasy is sneaking out of a Malaysian boarding school with friends to watch football at a mamak. The distinctive interaction is being forced back into bed while a frightening warden counts everyone. The emotional turn is learning that the adult hunting you is protecting you from something worse.

The intended rhythm is: leave safety → explore and make progress → hear a threat → hide or run → return for headcount → survive scrutiny → resume with less time remaining. Comedy provides relief between tense moments. The mamak is the reward and emotional contrast to the school.

Suggested design pillars:

1. **Recognisably Malaysian:** architecture, language, objects and social situations support the setting.
2. **Shared tension:** players create stories together through rescues, risky trips and headcount.
3. **Understandable danger:** players can learn why Wan noticed them and what to try next.
4. **Horror with warmth:** the ghost is tragic, the warden has a protective motive, and jokes do not erase suspense.

These are suggested priorities, not proof of demand. The document's assertions about uniqueness, virality and players discovering secrets remain hypotheses.

## 2. Where to begin

Begin with a short product brief, a tiny gameplay prototype, and a limited art/audio study in parallel. Avoid commissioning an entire campus before the movement, camera, sightlines and return timing are known.

The first prototype should answer: **Is leaving the dorm, rushing back and pretending to sleep enjoyable after the third repetition?**

The art study should answer: **Can we make the dorm unmistakably Malaysian, Wan readable and unsettling, and darkness navigable on the intended phone?**

Roblox describes prototyping as a way to expose design and technical problems early and recommends keeping each experiment focused. That supports a small test before implementing the complete concept. [Roblox: Prototyping](https://create.roblox.com/docs/production/game-design/prototyping)

## 3. Design audit

| Area | Issue or unanswered rule | Recommended direction to test |
| --- | --- | --- |
| Headcount return | Twenty seconds may be impossible from distant rooms, particularly in socks, during a chase or with low stamina. | Measure routes and interaction delays first. Make the warning and available routes support a fair return; do not treat 20 seconds as sacred. |
| Headcount repetition | Mandatory returns can turn exploration into commuting. A long inspection creates waiting for everyone outside the spotlight. | Compare a short inspection, limited spotlight checks and the proposed full count. Observe repeated rounds. |
| Breathing interaction | A rhythm task could be tense, fiddly on touchscreens, or unrelated to the threat. | Compare simple hold/release with a forgiving rhythm interaction. Keep the one players understand and enjoy. |
| Bed rules | The document permits pretending to sleep in any bed but specifies returning to Dorm 8. Occupancy, assigned beds and the ninth bed are undefined. | Specify valid beds, occupancy, bunk interactions and whether the ninth bed is forbidden mechanically or only narratively. |
| Variable attendance | Solo has three AI sleepers; co-op may have 2–8 people. Eight beds, nine beds, an extra head and “Cukup Lapan” do not yet form a consistent counting rule. | Establish whether the dorm always contains eight ordinary students, or whether Wan counts the current roster. Narrative and ending logic must follow that choice. |
| Player states | It is unclear how jail, expulsion, escape, disconnects, AFK players and late joins affect attendance. | Define eligible students before each count. A disconnected player must not trap the team in an unwinnable round. |
| Wan fairness | Sight, hearing, smell, hiding checks, capture escort and headcount can demand conflicting behavior. | Prototype vision first. Define which state takes priority when a bell interrupts pursuit or an escort. Add senses individually. |
| Hiding | The proposed prototype makes hiding cancel sight checks, but final lockers and beds are conditionally unsafe. | Treat binary hiding as an experiment. Later distinguish entering unseen, being seen entering, and a deliberate search. Communicate those differences. |
| Jail | A solo player cannot rely on a teammate rescue. Ten typed sentences can be frustrating on a phone. | Provide a bounded automatic release and one short optional interaction; rescue should accelerate release. Decide when temporary protection ends. |
| Elimination | Three catches might happen rapidly. One-letter Nightmare can leave someone watching almost an entire round. | Measure time excluded, prevent immediate recapture at release, and revisit early permanent elimination before adding hard modes. |
| Objectives | Four keys plus four digits may produce repetitive errands and excessive work in solo. | Start with one key and one simple clue. Add objectives only if they create useful choices. Scale workload against measured player-count results. |
| Objective dependencies | Random keys may spawn behind their own locks. The sample has a player using laundry before finding its key. | Make an explicit unlock graph and validated spawn pools. Decide whether restricted rooms have alternate entrances. |
| Inventory | Used keys persist, but ownership, dropped items, disconnect recovery and whether one pickup grants everyone's shoes are unspecified. | Prototype shared team progress. Define recovery rules for every critical item. |
| Keypad | Guessing and brute force could bypass the clues. | Make wrong attempts cost a small amount of time or create a readable consequence; avoid irreversible lockouts. |
| Bicycle | One bike must serve 1–8 players. Mounting, seats, separation and remaining teammates are undefined. | Use a short scripted escape sequence first. A fully rideable group vehicle is a separate feature. |
| Eight-player scale | Eight players can collect objectives faster while creating more crowding, noise and inspection time. | Compare solo, four-player and eight-player sessions before claiming supported capacity. Small-group fun is not evidence that eight works. |
| Ghost | An unavoidable hunter plus a power cut may remove the stated counterplay of reaching light. Wan's protection needs understandable behavior. | Guarantee reachable safe light, warning time and clear hunt termination. Prototype the ghost only after the ordinary round works. |
| Smell | Invisible trails risk feeling like unfair omniscience. Continuous trail simulation also adds complexity. | First test a temporary scent source with a clear duration and feedback. Add spatial trails only if the simpler version lacks useful decisions. |
| Time and fiction | Eleven PM to 5:30 AM is 390 in-game minutes in roughly ten real minutes. The sample's 12:10 headcount is about 1.8 real minutes in, inconsistent with Hard's three-minute interval if the clock is linear. A 3:10 arrival is also only ten minutes after the stated kickoff, despite the halftime joke. | Define one clock mapping, event schedule and football timeline. Mark narrative timestamps illustrative until then. |
| Headcount badge | Ten headcounts cannot normally fit into ten minutes at the stated Easy/Hard intervals. | Change the badge to cumulative survival across rounds, or create a deliberately longer mode later. |
| Class balance | Atlet skips an escape requirement; Anak Cikgu changes catches; Ketua Dorm can negate absence. These are not merely style changes. | Test the full game with a neutral class. If classes remain, balance their impact and decide whether direct gameplay advantages can ever be sold. |
| Paid hunter | A player-controlled Wan requires controls, information limits, counterplay, matchmaking and anti-griefing distinct from NPC design. | Treat it as a future game mode with its own prototype, not a simple shop item. |
| Pranks | Blinding a teammate or faking a critical signal may sabotage a public team. | Prefer harmless visual jokes; test disruptive pranks only in an explicit opt-in setting. |
| Progression | Difficulty doors and account progression both use Tingkatan 1–5, which may confuse new players. Daily quests also risk interfering with team goals. | Separate the labels visually and make early quests reward ordinary cooperative play. Build progression after replayability is demonstrated. |
| Content and assets | Named branded pyjamas, a familiar song, football footage and recordings introduce asset sourcing questions. | Prefer original pyjamas, an original hummed motif and a fictional match. Record provenance and permitted use for all final assets. This is a production recommendation, not a determination about any specific licence. |
| Cultural treatment | The no-surau-scares and respectful religious treatment are valuable proposed boundaries. | Confirm them with the creator and local reviewers; preserve context in audio, localization and event timing. |
| Event cadence | Weekly and seasonal changes require ongoing design, testing, support and promotion. | Do not promise a live calendar before establishing the team's maintenance capacity. |

## 4. Roadmap with evidence gates

The sequence is dependency-based. A milestone advances when its evidence is satisfactory; merely finishing its task list is insufficient.

| Milestone | Work and outputs | Evidence required to advance |
| --- | --- | --- |
| **0. Product definition** | Agree project goal, team responsibilities, available time and budget, audience, target devices, pillars, first test scope and deferred features. Produce a one-page brief and decision log. | Everyone can describe the same first playable and what question it will answer. |
| **1. Focused experiments** | Build dorm/corridor/one objective room; movement, bed entry, bell, return and a basic inspection. Run a separate Wan vision/chase experiment. Create a small visual reference board and sound palette. | Players understand the actions; tension survives repetition; failures are explainable; a basic network session works. |
| **2. Complete greybox round** | Connect exploration, basic Wan, hiding, a small objective chain, jail, win/loss and restart. Test solo and small groups; then stress eight players if that remains the intended release capacity. | Several consecutive rounds complete without blocked objectives or stale state. Uncoached players understand the goal and want another attempt. |
| **3. Vertical slice** | Bring one representative route—Dorm 8 to an objective and back—to intended quality: final-style environment kit, Wan appearance/animation, UI, audio, subtitles and lighting. Retain the playable round. | The game looks and sounds coherent, and the quality is affordable to reproduce at the device/performance budget. This is a production sample, not the full map. |
| **4. Production / alpha** | Expand the validated map and objectives, finish baseline onboarding, add agreed replay variation and account systems, and complete the agreed ordinary round. | All launch-critical systems work together. Remaining work is primarily tuning, fixes and polish, not discovering the core game. |
| **5. Closed beta** | Test with unfamiliar target players, phones and mixed groups. Examine funnel drop-offs, failed returns, capture causes, quit points, session stability and data persistence. | Major failure causes are understood and resolved; progression saves reliably; supported devices and player counts meet agreed quality targets. |
| **6. Limited release** | Release to a controlled audience, exercise production matchmaking and operational support, use footage from actual play, and evaluate the first audience cohorts. | No critical data or round-stopping issues; acceptable performance; enough evidence to judge retention and prioritize fixes. Small cohorts are directional, not conclusive. |
| **7. Launch and operation** | Expand promotion gradually, monitor reliability, maintain a rollback process and publish a sustainable update cadence. | Updates preserve the baseline experience. New content responds to observed player behavior and available capacity. |

Calendar estimates should follow the first prototype. Estimate remaining tasks in person-days, allow for integration and rework, and convert using actual weekly availability. Asset outsourcing and feedback delays belong in the schedule. A full feature list containing three modes, eight classes, two hunters, multiple endings and seasonal events is not a credible “quick first game” commitment without capacity evidence.

## 5. Concrete first playable

Proposed experiment scope:

- Dorm 8, a short corridor, one objective room, a simple holding area and an exit.
- One shared objective, deliberately placed at first; randomization comes after the route works.
- One bell and one headcount interaction with adjustable timings.
- Wan as a placeholder with readable patrol, sight and pursuit.
- One bed interaction and one locker interaction.
- Simple capture/release, clear round end and reliable restart.
- Temporary but recognizable bell, footsteps, count voice and caught feedback.
- Touch and keyboard controls for every required action.
- No progression, shop, classes, smell, ghost, expensive cutscenes or detailed campus.

Suggested implementation order once design is agreed:

1. Project backup/versioning convention, test access and a tiny shared test map.
2. Camera, movement, interaction range and bed entry on the target inputs.
3. Bell → return window → inspection → release, tested without the full hunter.
4. Separate Wan patrol/sight/chase test; integrate with headcount using explicit priorities.
5. One objective that forces leaving the dorm; one way to escape; time expiry.
6. Catch/jail/release and a consistent round reset.
7. Repeated multiplayer tests and changes based on observed problems.

This moves headcount earlier than the concept's build order. Four keys, four digits and a full NPC system are not prerequisites for learning whether its signature interaction works.

## 6. Early art and audio work

Produce a bounded exploration package:

1. One reference board: real asrama corridors, bunks, lockers, noticeboards, courtyard surfaces and mamak lighting. Separate cultural reference from assets permitted for use.
2. Two or three contrasting visual directions, compared in the same scene; choose one before producing an asset library.
3. Wan silhouette exploration: readable torch, posture, clothing and facial proportions at actual gameplay distance.
4. A Dorm 8 lighting study showing quiet exploration, inspection and danger. The exit and interactable silhouettes must remain legible.
5. One mobile HUD sketch with objective status, warning time and interaction feedback.
6. Temporary sound cues for selipar, whistle, bell, counting and safe ambience. Test through a phone speaker as well as headphones.

Concept art establishes the intended look. The vertical slice establishes whether that look works in the game. Map scale, camera distance and animation needs should inform final character and prop production.

Select an actual baseline phone before setting detailed art budgets. Roblox recommends testing on a baseline device throughout development; Studio emulation does not fully reproduce physical device behavior. [Design for performance](https://create.roblox.com/docs/performance-optimization/design), [Test on hardware](https://create.roblox.com/docs/performance-optimization/test-on-hardware)

## 7. Technical foundations that belong early

These are architecture requirements for later implementation, not a claim that they currently exist:

- The server owns round phase, eligible roster, catches, warnings, objective completion and escape results. Clients present controls and effects and request actions that the server validates.
- Model round phase, player status and Wan behavior separately. Document precedence for a bell during a chase, a capture during inspection and an escape just before expiry.
- Keep tuning values and objective locations configurable. Verify that every generated objective chain can be completed.
- Maintain recoverable critical items and shared progress when a player disconnects. Establish a late-join policy before matchmaking production work.
- Test the smallest multiplayer slice early. Do not develop the complete game as single-player and add synchronization at the end.
- Keep save data separate from temporary round state. Add persistence only when there is persistent progress worth saving; test failure and retry behavior before release.
- Use simple diagnostic events from the prototype: round start/end, bell, return, inspection result, catch cause, objective completion and player departure. Expand into production analytics later.
- Keep a rights/source record for audio, art, fonts, models and outsourced work. Avoid importing unreviewed scripts with decorative models.

## 8. Playtest plan

Use friends to find obvious problems, then unfamiliar players to test whether onboarding and feedback stand alone. Friends who already know the pitch cannot establish that new players understand it.

| Question | Observe or record | What a failure suggests |
| --- | --- | --- |
| Do players know what to do? | First purposeful action, explanations required, confusion after the bell. | Improve onboarding, cues or controls before adding content. |
| Is returning fair? | Starting position, route, stamina, warnings, return success and interruptions. | Adjust geometry, warning time or movement rules. |
| Is inspection enjoyable? | Behavior during the first and third headcounts, time waiting, voluntary replay. | Shorten or redesign inspection; a more elaborate animation may not solve it. |
| Are captures understandable? | Player's explanation of what detected them versus the actual cause. | Improve threat feedback or change the detection rule. |
| Does cooperation matter? | Rescues, information sharing, coordinated decisions and contribution distribution. | Replace chores with useful cooperative decisions. |
| Is failure tolerable? | Time in jail/spectate, repeat capture, departures after failure. | Reduce forced downtime and improve recovery. |
| Can the target device handle it? | Frame rate, memory, readable UI, load time, heat and sustained play. | Reduce cost or revise the target before expanding art. |
| Does player count break it? | Solo workload, four-player pacing, eight-player congestion and trivial objective collection. | Scale specific rules or reduce supported capacity. |

Provisional goals for discussion: new players understand the goal within the first minute with built-in cues; a knowingly initiated reasonable return route is usually achievable; most testers can explain a capture; repeated rounds restart cleanly; players voluntarily ask for another round. A sustained 30 FPS floor on an agreed baseline phone is a possible initial engineering target, not a universal Roblox requirement. Set exact acceptance thresholds after establishing the baseline. Small tests guide design; they do not prove market success.

## 9. Scope after the prototype

**Candidate first public version:** one validated map, one NPC hunter, one difficulty, a complete escape ending, clear onboarding, headcount, rescue/release, modest objective variation and reliable round replay. Supported player count and whether solo ships are explicit decisions. Include a small, deliberate ninth-bed tease if the mystery is central; do not advertise a playable ghost hunt until it exists.

**Candidates after validation:** richer scent decisions, the ghost and protector behavior, secret ending, additional difficulties, meaningful progression and cosmetic customization. The order should follow the player promise and test results, not how many ideas are in the concept.

**High-cost later work:** a human-controlled warden mode, live events, a fully simulated shared bicycle, elaborate locker social spaces and a large class roster.

Daily rewards cannot fix an ordinary round that players do not want to repeat. Monetization and acquisition work follow a stable experience, although the monetization philosophy must be agreed early because paid power affects balance.

Platform requirements verified on 16 December 2026:

- Paid care packages with randomized classes require disclosure of possible outcomes and numerical odds. Paid boosts to those odds also require numerical explanation. Handle eligibility per player through Roblox's policy information; do not infer it from the game's intended market. A free earning route does not authorize restricted players to use the paid random offer. [Paid random item guidelines](https://create.roblox.com/docs/production/monetization/paid-random-items)
- A desired “mild horror” label is not an assigned rating. Actual fear content and frequency determine suitability, including stronger content in optional modes. Assess the ghost hunt and Nightmare alongside the ordinary round. [Content ratings](https://create.roblox.com/docs/production/promotion/content-ratings)
- Reaching under-16 players currently involves additional creator verification, 2FA, a qualifying subscription or refundable publishing fee, and an evaluation process. Schedule this as a launch dependency and recheck the requirements before release; publication alone does not establish access for the proposed younger audience. [Kids and Select publishing requirements](https://create.roblox.com/docs/production/publishing/kids-and-select)

Recommended business starting point: direct cosmetic purchases, with gameplay progression earned through play. This is a design recommendation, not a claim that Roblox prohibits every other model. Set prices after the product and audience are clearer.

## 10. Discussion tree

Resolve decisions in rounds so later questions use actual answers:

1. **Foundations:** project ambition, available people/time/budget, creative priorities, audience and fear level, target devices, freedom to revise the concept.
2. **Player experience:** camera, control complexity, supported group sizes, solo promise, strangers versus friend groups, voice-independent cooperation and onboarding.
3. **Headcount contract:** eligible roster, beds, timing, inspection input, exceptions, failure consequences and repeated-round variation.
4. **Escape and threat:** map topology, objective graph, inventory, Wan's senses, hiding, capture recovery, fairness and ghost counterplay.
5. **World and presentation:** visual direction, audio identity, Malaysian detail, localization, lore consistency and story reveal order.
6. **Progression and business:** rewards, class fairness, cosmetic scope, purchases, content suitability, pricing research and realistic event workload.
7. **Delivery:** launch scope, task ownership, estimates, test recruitment, acceptance criteria, release process and operating capacity.

The first interview should resolve foundations. Do not silently treat provisional recommendations in this draft as approved answers to later rounds.
