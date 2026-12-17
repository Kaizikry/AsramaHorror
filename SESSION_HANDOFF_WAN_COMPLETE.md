# Asrama: Wan patrol/spotting/pursuit checkpoint

17 December 2026. Saved Studio **version 45**, not published; left Edit. Source and detailed evidence: latest GREYBOX_PROGRESS.md entry and Wan section in src/README.md.

User requested moving on from the escape loop. Three/four simultaneous active-player tests remain UNVERIFIED, despite their assumption that they would pass. Actual same-account network reconnection also remains unverified and explicitly deferred. Learner personally confirmed solo and both two-player escape orders/restarts before this milestone.

Installed: additive Wan block character/torch, seven patrol destinations, server vision/navigation/state service and warning HUD. Patrol -> Spotting pause -> Chase -> last-seen Investigate -> bounded local Search -> Patrol. No live position tracking behind cover. Current target retention, new target warning, immediate same-target reacquisition and inactive eligibility are enforced. Authoritative state lives on Instances and old async paths cannot cross round resets.

Wan is intentionally unanimated and noncolliding, moved along checked paths on this flat greybox. Close encounters stop/log but DO NOT apply captures, damage, chances, recovery or elimination. Capture and lockers remain the next milestone. Do not describe them as already implemented. Existing CCL player controls, objectives, escape/results/restart source were preserved.

Tests passed: vision/lifecycle specs, all seven patrol destinations, native lowered-body low-cover occlusion, true two-client target selection/retention/switch/escaped exclusion, round escape/restart regression and Results/reset cleanup. Phone preview warning stays readable while keypad is open and avoids touch controls. All Play-only positioning, pinned characters and navigation probes were discarded. Default simulator/orientation/quality restored.

Next learner check: find Wan, interrupt his warning using cover, permit a chase, break sight and move elsewhere unseen, observe old-location search/patrol return, then escape/restart. No catches yet. Learner has not personally accepted this Wan checkpoint.

Local project is the existing Roblox asrama workspace. Runtime source, setup and tests are local copies, not a full place backup. The user explicitly requested uploading Wan AI scripts, tests and latest notes to Kaizikry/AsramaHorror. The previous GitHub checkpoint is 4634a33b2055ded28634d71fa347aefbef35f997 (rejoin UI fix); the Wan upload commit and verification receipt are recorded locally after the save. Local Git remains unsynchronized/unborn. Save via connected tools only when authorized; do not force refs. Do not publish or retry external diagnostics disclosure.

Keep external Roblox CCL loading/old-character warnings documented; investigate only a new actionable failure. No subagents were used or needed.
