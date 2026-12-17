# Asrama: rounds and rejoin UI checkpoint

17 December 2026. Latest saved Studio version **40**, not published; left Edit. Read the newest GREYBOX_PROGRESS.md entries and src/README.md for interfaces and full evidence.

## Current behavior

Individual outward crossings of the unlocked gate award personal escape. Escaped players spectate while active teammates continue. Results appear when no Active/Recovering members remain; at least one escape is team success. Native NEW ROUND resets the definitive Prep code, shared objectives/journal, gate/operator/retry, roster and characters at Dorm 8. Camera, movement, stamina and flashlight restore.

A connected client matching a retained Disconnected member record now sees Rejoined / You can play next round rather than remaining on Preparing the round. That member's result stays Disconnected for the current attempt. The next round creates a fresh Active record. Only client presentation changed for this fix; server eligibility remains authoritative.

## Verification

- Learner personally confirmed two solo rounds and both two-player escape orders/restarts pass.
- Real two-client tests passed shared progress, both escape orders, teammate camera follow, inactive escaped behavior, individual/team results and repeatable shared restart. Stale restart requests were rejected; both players restored at Dorm 8.
- Real client departures passed: a departing key/code finder and keypad operator leaves discoveries available and frees occupancy; the active teammate continues. Departure of the last active member after a teammate escaped ends the round with Escaped/Disconnected results and one escape. Next-round roster excludes departed players and restores the remaining player.
- New late-joining clients spectate until the next round.
- A controlled retained-record fixture inserted a Disconnected entry for anticipated UserId -3 before a new real test client arrived with that ID. This exercised existing-record initialization, not an actual reconnect. tests/rejoin_record.client.spec.luau failed on the loading panel before the UI fix and passed after it. Server rejected current-round participation/objectives. The fixture client's native NEW ROUND admitted it normally, with camera/HUD/movement/light restored.

## Explicit limits and user decision

**Actual same-account network reconnection remains UNVERIFIED.** The user tests alone and explicitly agreed to defer it. Do not relabel the retained-record fixture, new-client late join, respawn or a fresh server as a genuine reconnect. Do not publish or request another tester just to unblock this checkpoint.

Abrupt network loss, same-server/same-account reconnect, 3/4 simultaneous clients and physical-phone/latency tests remain pending. Existing external CCL package-loading and animation caveats remain; do not restart their investigation without a new failure. No Roblox diagnostics disclosure was authorized.

## Saves and continuation

The existing repository is Kaizikry/AsramaHorror, main. Earlier 21-file gameplay checkpoint: 85658e51235980f25d9bf74916cdbaa35f66f3b7. User explicitly requested upload of the rejoin UI fix and latest test notes; the resulting commit/verification receipt is recorded locally after upload. Local Git remains unsynchronized/unborn; use the connected repository tools carefully and do not force refs.

Studio save of version 40 returned Saved, then NotNeeded. Installed client source was compared to the local copy. All temporary Play-only fixtures were discarded and test clients/server ended. Source/build scripts are not a complete place backup. No Wan/locker/capture systems were added.
