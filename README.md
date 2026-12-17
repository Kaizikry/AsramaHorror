# Asrama: Lampu Padam

A Malaysian boarding-school stealth horror game being designed for solo through four players. Explore after lights out, avoid Warden Wan, and find a gate key and four-digit code to escape.

**Status:** guided greybox development. The saved Studio test place contains the corridor loop, two-entrance objective rooms, Dorm 8, a gate approach, cover and four locker placeholders. First-person camera, stamina sprinting, crouching, an unlimited flashlight, a first night-lighting pass, shared gate-key pickup and a Prep code note/shared journal are implemented. Gate interactions, round loop, Wan, locker interactions and final art remain pending. An intermittent missing movement HUD report is not yet reproduced; a Roblox controller animation warning also needs investigation. The repository stores planning, progress, build commands and gameplay source; it is not a complete place backup.

## Start here

- [Next session: movement failure and gate/keypad](SESSION_HANDOFF_GATE_AND_MOVEMENT.md): latest learner request, current implementation and priorities. Read this first when continuing.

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
