# Three-player integrated playtest

Native Studio multiplayer launch with three local clients. The server reported Player1 active in warm-up RoundId 1 and no round membership for the other two connected players. After Player1's third catch and Results, the existing NEW ROUND button was clicked on Player2's client. Server read-back confirmed Playing, RoundId 2, with Player1, Player2 and Player3 all Active in RoundId 2 at zero catches.

Gameplay checkpoints pending: shared discoveries and keypad handoff, per-camera audio and three credited crossings; locker contention and release, recovery with shared progress retained and mixed elimination/escape; zero-escape failure and a full three-player reset.

The learner accepted the first checkpoint and explicitly observed two remaining players after the first crossing, one after the second and team success with three escapes after the third. On follow-up, the live server had already advanced to RoundId 3 Results: all three members Eliminated at three catches, EscapedCount 0, TeamSuccess false. The shared key was found, the journal was blank and the gate was locked. This independently confirms the later zero-escape terminal state. The earlier three-escape Results screen was unavailable for server read-back.
## Mixed outcome and failure restart follow-up

The learner reported Player1 eliminated, Player2 escaped, Player3 still playing and then escaping, with two escapes and team success. At inspection, the connected server and all three clients instead reported RoundId 4 Results with zero escapes and team failure. All three server members were Eliminated at three catches. The live state did not corroborate the reported mixed result. No cause for the discrepancy was established.

Clicked the in-game NEW ROUND button on Player1's client. Server read-back showed RoundId 5 Playing, all three members Active in RoundId 5 at zero catches, zero escapes, no key, blank journal, both gate requirements false, gate locked and no keypad operator. Round 4 had ended with blank objectives; clearing previously completed gate objectives in a three-player failure restart still needs an integrated check.
## Final three-player failure and reset acceptance

The learner confirmed zero-escape Results, then all three players at 0/3 with working controls, the gate locked again and a fresh key pickup reflected on all three HUDs. The three-player integrated playthrough passes by learner observation.

Read-only follow-up returned matching state from the connected server and each of Player1, Player2 and Player3: RoundId 5, Results, zero escapes, team failure, all three Eliminated at 3 catches, no shared key, blank journal, locked gate and no keypad operator. This confirms the failure state. The reported post-reset key pickup was unavailable in these snapshots. The prior Round 4 to Round 5 restart independently verified three-player readmission at zero catches. The session was left untouched.
