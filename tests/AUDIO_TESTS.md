# Audio checkpoint — 18 December 2026

Installed and saved in Studio version **64**, unpublished. Four custom clips uploaded, Approved and verified ready with decoded audio signals. Developer audio checks passed with the real clips. The learner subsequently confirmed: **"The audio playtest passes."** Listening/comfort acceptance is recorded for the creator's tested setup; additional devices/listeners and actual multiplayer audio remain unverified.

## Sources and installation

Install studio/setup_audio.luau in Edit, then ReplicatedStorage.AsramaAudio.Config (ModuleScript) and StarterPlayer.StarterPlayerScripts.AsramaAudio (LocalScript). Original generated MP3s, transcripts, IDs, generation metadata and Creator Store source links are in assets/audio/manifest.json; upload operations/current metadata are in roblox_upload_receipt.json beside it. Unavailable cues are dropped. ServerStorage.AsramaAudioReferences contains the four inserted stock Sound references; these are provenance records, not playing runtime sounds. Runtime uses AudioPlayer/Wire/AudioEmitter with the camera listener.

## Developer evidence

- Four stock clips loaded ready. Three hum loops and courtyard ambience run only during Playing. Initial streaming of GB_NightLighting exposed a startup race; finite local attachments at inspected fixture positions now avoid it. No map geometry or gameplay authority changed.
- PositionType/PositionInstance is documented but Studio reported that PositionType is not enabled. Removed those setters; supported parented attachment emitters now play without warnings.
- audio_spatial.client.spec.luau: engine audibility was 1 at six studs and 0 beyond 65 studs after allowing an audio update. A separate AudioAnalyzer wired from the camera AudioListener measured peak 0.2192275 during a nearby whistle. Direct whistle signal peak was 0.20326996. This establishes signal and finite falloff, not subjective loudness or pronunciation.
- audio_cues.client.spec.luau passed with the four pending generated clips temporarily replaced **on the disposable client only** by the ready stock whistle. Checks state cues, voice priority, whistle cooldown, movement-driven steps, stationary silence, teleport suppression, Results silence, round cooldown reset and one reusable graph. This is a control-flow fixture; generated clip loading/playback is UNVERIFIED. Temporary substitutions were restored and Play stopped. The strict saved test requires every real configured asset ready and will fail until import is finished.
- The movement fixture initially failed: a zero-delta sample cleared accumulated step distance between received position updates. Fixed by retaining the partial stride while stationary; no stationary sample emits a step. Rerun passed.
- Actual server-validated LockerService entry and exit each played one locker cue (0→1→2). Hidden camera remained Scriptable with ambience running; exit returned Custom camera. No locker mechanics were changed.
- Actual RoundService terminal transition produced Results and stopped all 13 sources. Existing round_restart.spec.luau passed, including stale/duplicate rejection, definitive code/objective reset and fresh Dorm 8 body. Client retained one 13-source graph and resumed loops in the new RoundId.
- Final tested Play Output: Main M0 services ready only. Test protection, local Wan/state/round fixtures and asset substitutions were discarded on Stop. System volume/mute was not changed.

## Final checks with real assets

- After the user saved folder permission, the upload tool accepted the exact project path despite get_permissions continuing to report an old directory list. A place reload and one Studio restart did not update that metadata. No files were moved and no alternate upload route was used. Each MP3 was uploaded once under user7402304826 with expectedPrice0; all four operations completed. A later GET of each asset confirmed Approved. The place was not published.
- Config now uses spotting119792490372570, search82316187943124, patrol97254359934282, selipar106003665800086. All eight distinct audio assets were IsReady in the real client. Direct AudioAnalyzer peaks: spotting .2889649, search .12492086, patrol .06180636, footstep .25427857.
- Strict audio_cues.client.spec.luau passed without substitutions, with added assertions that competing barks stop. Cue transitions, whistle cooldown, observed-distance footsteps, stationary/teleport handling, Results and round reset passed. Whistle signal peak .19725037. audio_spatial.client.spec.luau passed (near1/far0).
- audio_loading.client.spec.luau passed: an empty/unready spotting asset was skipped once; restoring the real asset did not replay the old cue. A fresh cloned controller bound while the local Wan fixture was already Chase stayed silent; the next Idle→Chase cued once. This isolates startup behavior; it is **not an actual multiplayer join or network reconnect test**. Stopped Play immediately to discard both probe graphs.
- The real patrol line played on the next 25-second boundary with a stationary Patrol fixture. All four custom clips separately produced nonzero decoded signals.
- With real assets installed, two server restart regressions passed. An initial client assertion incorrectly expected the lifetime diagnostic Played counter to be zero. Replaced that expectation with a before/after comparison; a fresh real Results/restart run passed: all13 sources stopped, the same13 resumed/loaded, ambience returned, no old whistle, objectives/definitive code/body reset and stale requests rejected. No production code change was needed for the counter.
- Final Play Output: Main M0 services ready only. Stopped Play, discarded protection/fixtures, saved version64 and verified installed Config matches local source. Edit has the original Wan and no test model.

## Learner listening check

1. F5: listen for quiet Dorm hum and courtyard insects. Move around Wan for positional selipar; let him notice you for “Siapa tu?” then whistle. Break sight for search speech and wait for the occasional patrol line.
2. Enter/leave a locker, listen inside, get caught, finish and restart twice. Check no stacked steps/barks or old whistle after restart.
3. At your comfortable existing Roblox volume, then muted, confirm visual warnings still communicate threat. Report unclear Malay pronunciation, harsh whistle, overpowering ambience or cues audible too far away.

Audio is client presentation of server-replicated state/observed position. It grants Wan no hearing. Spectators/hidden players use their existing camera listener; Results is silent. There are no runtime synthesis calls, voice chat, microphones, new remotes, gameplay sound-driven detection or publishing. Real headphones/speakers/device mix, actual multiplayer audio synchronization and unfamiliar-listener readability remain unverified. Earlier network/3–4-player/physical-device/performance limits still apply.
