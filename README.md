# Asrama: Lampu Padam

A Malaysian boarding-school stealth horror game being designed for solo through four players. Explore after lights out, avoid Warden Wan, and find a gate key and four-digit code to escape.

**Status:** guided greybox development, saved Studio version **34**. The map, first-person movement, flashlight, night lighting, shared key and code journal now include gate key application and a manual keypad. Either requirement order unlocks the gate for the team. Missing movement was reproduced as a stalled Roblox AvatarAbilities load before HUD creation; HUD startup is now independent and reports stalled loading. Roblox package/asset loading and the separate animation warning remain external limitations. Individual exits/results, round flow, Wan, locker interactions and final art remain pending. This repository is not a complete place backup.

## Start here

- [Current handoff: completed gate checkpoint](SESSION_HANDOFF_GATE_COMPLETE.md): implemented behavior, movement diagnosis, tests, limitations and next learner playtest. Read this first when continuing.
- [Earlier gate/movement request](SESSION_HANDOFF_GATE_AND_MOVEMENT.md): historical starting context for this checkpoint.

- [Current greybox progress](GREYBOX_PROGRESS.md): completed geometry, verified checks, saved place versions and the next learner checkpoint. Read this after the original handoff for current implementation status.

- [Greybox session handoff](SESSION_HANDOFF_GREYBOX.md): full conversation summary and beginner checkpoints for the next guided session.
- [First-playable scope and build plan](FIRST_PLAYABLE_BUILD_PLAN.md): consolidated gameplay, ordered build milestones, acceptance checks and open execution details.
- [Current decisions and first playable](DECISIONS_AND_FIRST_PLAYABLE.md): the authoritative record of agreed gameplay, proposed implementation details, a map connection sketch and the next open decision.
- [Original roadmap and design review](DEVELOPMENT_ROADMAP_DRAFT.md): historical analysis and production guidance. It predates the decision to remove headcount and reduce the maximum round size to four. Its superseded mechanics are not current requirements.

## Agreed foundation

- First-person exploration with comfortable mobile camera movement.
- Walking, stamina-based sprinting with automatic recovery, and crouching; mobile sprint/crouch toggles.
- Unlimited-battery flashlights and readable environmental lighting.
- Vision-based detection with a brief warning before Wan chases.
- Last-seen-position investigation and local search after breaking sight.
- Steel locker hiding, with witnessed entry allowing Wan to check the locker.
- Three personal chances: automatic recovery after two catches, elimination on the third.
- Shared gate key access and a shared code journal, with manual keypad entry.
- Key hook in Bilik Warden; code note on Bilik Prep's noticeboard.
- One floor with a corridor loop and two entrances to each objective room.
- No headcount or compulsory periodic returns to the dorm.
- No hard round timer in the first playable; completion times will be measured during testing.
- Individual escapes through a gate that stays unlocked for the team for that round.
- A brief skippable introduction, objective checklist, contextual controls and room signs.

## Development approach

Agree the remaining core rules → build and test a greybox round → validate solo and 2/3/4-player play → produce a representative section at intended visual/audio quality → expand into a focused public release → beta and limited launch.

Detailed art production, progression, classes, additional hunters and monetization follow validation of the core experience. Exact budgets, schedule, device baseline and tuning remain open.

See the current decision record for the next open discussion. Proposed answers remain proposals until the creator agrees.
