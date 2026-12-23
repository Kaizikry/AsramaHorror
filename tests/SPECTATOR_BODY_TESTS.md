# Spectator body visibility regression

Reported during the two-player integrated playtest: surviving player sees the eliminated teammate still standing/frozen in Dorm 8. Screenshot includes the other player's nametag. The first camera interpretation was investigated separately: developer probe retained LockFirstPerson/Custom/current own Humanoid, camera about 0.5 studs from head, before elimination of teammate and after own recovery. No camera override added.

Root cause: terminal RoundService transition anchored but did not conceal the body or nametag; CaptureService parks third-catch characters at Dorm 8. These models were still visible to the other client. Fix belongs in shared lifecycle so escaped players and terminal character reloads are covered too.

RoundService now conceals terminal and spectator character parts, decals and nametags, disables touch/query and assigns a noncolliding AsramaSpectators group. Late descendants inherit concealment. Existing models are retained for lifecycle references; New Round uses fresh ordinary characters. Locker release precedes terminal concealment, preventing restored locker appearance from exposing a terminal body. Recovering/Active players keep their normal lifecycle.

`spectator_body.spec.luau` is a developer-only two-real-client probe using explicit transitions/protection and a character reload. It checks concealment, survivor unchanged, late parts, terminal reload, mixed-result bookkeeping and fresh visible New Round bodies. It is not an uninterrupted gameplay acceptance test.

Initial runs caught Humanoid restoring torso CanCollide even with server state evaluation disabled. Discarded that approach; no EvaluateStateMachine change remains. The supported collision group filter prevents collision regardless of that flag; tests check filtering and a ray query. A further regression exposed CharacterRootParts/HeldObjects/DroppedObjects being registered after Round.Init. The final code refreshes group filters on concealment and again when terminal character movement setup finishes, including parts initialized by that setup. Recheck this setup if future systems dynamically register more groups after movement readiness. Final run result and save are recorded below after verification. No camera/gameplay authority/objective/AI changes intended.

## Final verification — 18 December 2026

- `spectator_body.spec.luau` PASSED with two actual clients: terminal elimination/escape, survivor unchanged, late part, terminal LoadCharacterAsync, noncolliding group/query filtering, mixed-result bookkeeping and visible bodies after reset.
- Existing `capture_coop.spec.luau` PASSED using explicit positioning/capture fixtures: two actual recovery reloads, third-catch elimination, other player unchanged/Active, retained shared key/code and usable gate. This is a developer regression, not another learner integrated mixed escape.
- Client read-back after actual third-catch service path: both clients see eliminated Player1 Head.Transparency 1, nametag None, AsramaSpectators group. Player2 remains visible with default group. Survivor camera Custom, LockFirstPerson, own current Humanoid, about 0.49 studs from head; eliminated client Scriptable spectator camera. No camera code changed.
- Server Output only Main services ready. Installed Edit RoundService exactly matched local source after newline normalization. Ended developer session and discarded temporary protection/positioning/test characters. Learner retest of reported scene remains pending; no-escape/reset integrated acceptance remains pending.
- Saved to Roblox TeamCreate successfully as version 69, unpublished; left Edit. No GitHub export or full place backup was performed.
