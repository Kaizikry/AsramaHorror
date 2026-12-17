# Capture developer checks

17 December 2026; saved place version 47. These checks deliberately position characters and Wan, clear protection to simulate expiry, or drive server-only service interfaces. Those fixtures isolate lifecycle assertions; they are not all natural playthroughs. Run only in disposable Studio Play sessions.

Learner acceptance: the creator subsequently reported that the capture playtest passes. This confirms the supplied learner check; the unverified cases below remain unverified.

## One connected player

Wait for movement readiness. Run these files in the Play server, in this order:

1. `wan_vision.spec.luau`, then `wan_lifecycle.spec.luau` while the player is Active. Protection is temporarily cleared/restored by these fixtures.
2. `capture_cycle.spec.luau`: starts a fresh attempt; validates stale round/wrong target/wall/range rejection, duplicate contact, keypad release and shared discoveries, actual character reloads at Dorm 8 with full stamina, protection, and third-catch solo failure. Ends in Results.
3. `round_restart.spec.luau`: requires Results, produces a fresh Active round and verifies capture state is zero.
4. `capture_stale_recovery.spec.luau`: requires Active; cancels pending capture recovery through a terminal transition and starts another round before the old callback fires. Verifies the fresh character remains unchanged.
5. `round_escape.spec.luau`, then `round_restart.spec.luau`: existing crossing/eligibility/reset regressions, with new capture reset assertions. The escape spec includes a synthetic roster member; it is not evidence of two clients.

All passed after final capture source installation. An initial out-of-order stale-recovery run correctly failed its Active precondition because capture_cycle had left Results; restarting and running in the order above passed. No production failure was attributed to that fixture error.

Separately checked natural AI acquisition and capture without calling TryCapture: placed a visible real player with keypad open in Wan's path, let Spotting complete and Chase catch them. The recovery panel appeared, keypad closed, target memory cleared, automatic recovery completed and the actual six-second protection expired. Production values remained two/six seconds. Extended deadlines used for UI screenshots are temporary Play fixtures only.

## Two real clients

Use StudioTestService's two-client local test. First-connected policy may leave the second arrival spectating; finish the warm-up and use native NEW ROUND to admit both. Wait for both characters to be Active/MovementReady and have zero catches.

Run `capture_coop.spec.luau` in the server. It catches one player three times using validated Chase/position fixtures and real recovery reloads. The other player's count remains zero and the round stays Playing after elimination. Shared key/journal survive. The eliminated client was observed spectating the survivor; the survivor used real client movement across the unlocked gate. Results were one escape/team success with distinct Eliminated/Escaped outcomes.

Native NEW ROUND reset both players to zero. A separate final-chance fixture set both counts to two and performed valid captures: the first elimination left the teammate playing; the second ended with no escapes/team failure. Native NEW ROUND restored controls, Custom camera, MovementReady, light and zero warnings.

## Departure during recovery

Passed in a separate actual two-client session. Start both Active. Temporarily protect the idle teammate while setting up. Arm the chosen client's watcher **before** triggering capture; tool-to-tool latency exceeds the two-second production warning:

```luau
local p=game.Players.LocalPlayer
local member=game.ReplicatedStorage.AsramaRound.Members[tostring(p.UserId)]
task.spawn(function()
 local deadline=os.clock()+35
 repeat task.wait(.02) until member:GetAttribute("Status")=="Recovering" or os.clock()>deadline
 if member:GetAttribute("Status")=="Recovering" then
  local test=game:GetService("StudioTestService")
  if test:CanLeaveTest() then test:LeaveTest() end
 end
end)
return "armed"
```

Then server-side clear only the victim's fixture protection, arrange a valid visible target within three studs, and call CaptureService.TryCapture with the current RoundId. After three seconds verified: one connected player, departed record Disconnected with exactly one catch, teammate Active, round Playing, no delayed recovery or duplicate admission. Ended the test and discarded fixtures. This is a real local client departure, not abrupt network timeout or same-account reconnection.

An earlier attempt armed no watcher and missed Recovering before the next tool ran. It did not disconnect and is not counted as passing evidence.

## Presentation and remaining checks

Desktop active warning count/protection and recovery panel were inspected. Capture hides keypad, movement HUD and light while inactive; the panel explains that shared key/code persist. During solo tool inspection, execute_luau explicitly rolled a camera change back to Scriptable as its own cleanup; deferred Play-only camera restoration and short reads confirmed the normal Custom camera. Native two-client recovery/restart also restored Custom without a game camera workaround.

No new production errors appeared in final server/client Output. Test-precondition errors and the simulator API argument probe are developer-tool output; previously documented CCL old-character loading warnings remain external caveats. Core Reset Character during the capture delay and injected LoadCharacterAsync failure were reviewed but not separately exercised. Abrupt network loss, actual same-account reconnection, three/four simultaneous active players, physical phones, capture balance and unfamiliar-player understanding remain unverified. Lockers are not implemented.
