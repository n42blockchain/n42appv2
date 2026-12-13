# Chat recovery simulator checks · 2026-12-13

Wallet base f467fc696, Chat 48664ce4d146130a08e6b84fdf9a193d05a1f865, Flutter 3.47.8. The debug builds used the clean local Chat checkout. The final Git pin resolved to the same commit and the two lib trees matched. The test target replaces the wallet entry point. Never install this build over user data.

| Dedicated target | Seed | Verified process restarts | Median seconds per restart and checks |
|---|---:|---:|---:|
| iPhone Duo, iOS 27.2, iPhone19,4 | 1 | 25/25 | 4.42 |
| Android API 36 arm64 emulator, read-only AVD | 1 | 25/25 | 6.42 |

Each runner observed consecutive cycles 1 through 26. The timing includes host commands, polling, debug startup and all assertions. It is not a production latency estimate.

- Real native storage and process termination. The next process reads the previous history-clear boundary and confirms a different account cannot see that boundary.
- Injected timeline timeout. The next sync retries once and a third sync makes no additional request. Changing tokens during preparation rejects a scheduled send before the mocked room sends.
- Synthetic device mismatch blocks bootstrap before key lookup. A fresh identity succeeds. This does not test actual server token expiration.
- A delayed Mini App policy completes after the initiating account becomes stale. The UI shows the login prompt and removes retry. A delayed old link response cannot replace the current destination. Both final screens were inspected.
- Separate local Tuwunel 1.9.4 protocol tests used disposable accounts and independent SQLite databases. Five clients, five encrypted events, 16 decrypted deliveries, one rejected wrong recovery key, four sessions restored, old token rejected and revoked device unable to decrypt the new session. Three members received 100 unique events each including one file after one client paused sync. No missing, repeated or unreadable messages in those 300 deliveries.
- The Git-pinned wallet passed 141 chat-focused Flutter tests. Dart analysis of the probe was clean.

## Repeat on empty, dedicated simulators

Use a configured wallet build environment. Set IOS_ID to a booted simulator UDID and ANDROID_ID to a booted emulator serial. The launcher stops the app between rounds. Use a fresh simulator for a new independent run.

```sh
flutter pub get
target=integration_test/chat_recovery_probe.dart
flutter build ios --simulator --debug --no-pub -t "$target"
xcrun simctl install "$IOS_ID" build/ios/iphonesimulator/Runner.app
python3 scripts/run_chat_recovery_probe.py ios "$IOS_ID"
flutter build apk --target-platform android-arm64 --debug --no-pub -t "$target"
adb -s "$ANDROID_ID" install -t build/app/outputs/flutter-apk/app-debug.apk
python3 scripts/run_chat_recovery_probe.py android "$ANDROID_ID"
```

The original full fault matrix remains open. Test real wallet login and account switching, network interruption, lost acknowledgements, token expiry, signed Mini App re-entry and wallet callbacks with controlled fixtures. The 25 restarts per platform do not establish the proposed 99% recovery rate over 100 independent faults per platform. No payment, push, physical-device, production or release acceptance is implied.

## Second pass with a loopback homeserver

These builds used the wallet Git pin for Chat 48664ce4 and Matrix SDK 16.0.4. The local service ran Tuwunel 1.9.4 with federation disabled and an empty disposable database. Use an empty, dedicated simulator only. The wallet application ID is reused. Keep registration material outside the repository. Never supply production credentials.

Each launch runs the previous native persistence and injected checks plus these assertions.

1. Register a generated account and validate the fresh device with the Chat token bootstrap code.
2. Send a fixture into a private room. A local HTTP relay closes its downstream socket after the homeserver acknowledges the SDK send. Repeat with the original transaction ID. Require the same event ID and exactly one message in history.
3. Log out and request history with the revoked token. Require HTTP 401, M_UNKNOWN_TOKEN and no history chunk. Sign in to the same account on a fresh device, validate it, read one message and log out.
4. Sign a Mini App destination with a throwaway Ed25519 key. Check that the signed envelope is stripped. Only the public key and synthetic URL persist. On the next launch, verify that the previous signed URL is rejected specifically as a used nonce. A stale or expired link alone cannot satisfy that assertion.

The runner requires an explicit loopback result and proof of replay rejection on every restart. Seeding the first link is excluded from the restart count. The invite is passed through a temporary app file and removed at runner exit.

### Reproduce the isolated setup

Run from the wallet root after setting IOS_ID and ANDROID_ID. The temporary directory must be outside the repository. The test image uses the amd64 platform.

```bash
set -eu
umask 077
qa=$(mktemp -d)
openssl rand -hex 32 > "$qa/invite"
cat > "$qa/runtime.env" <<CONFIG
TUWUNEL_SERVER_NAME=qa.n42.invalid
TUWUNEL_DATABASE_PATH=/var/lib/tuwunel
TUWUNEL_ADDRESS=0.0.0.0
TUWUNEL_PORT=6167
TUWUNEL_ALLOW_REGISTRATION=true
TUWUNEL_ALLOW_FEDERATION=false
TUWUNEL_TRUSTED_SERVERS=[]
TUWUNEL_REGISTRATION_TOKEN=$(cat "$qa/invite")
CONFIG
server=$(docker run -d --rm --platform linux/amd64 --env-file "$qa/runtime.env" \
  -p 127.0.0.1:18973:6167 --mount type=volume,destination=/var/lib/tuwunel \
  jevolk/tuwunel@sha256:0e86c6164d6c9f5b60291938eb61ad8395021c37fe58d47a963ea7edddbedaec)
trap 'docker stop "$server"; rm "$qa/invite" "$qa/runtime.env"; rmdir "$qa"' EXIT
flutter pub get
target=integration_test/chat_recovery_probe.dart
flutter build ios --simulator --debug --no-pub --dart-define=CHAT_LOOPBACK_QA=true -t "$target"
flutter build apk --target-platform android-arm64 --debug --no-pub --dart-define=CHAT_LOOPBACK_QA=true -t "$target"
curl -fsS http://127.0.0.1:18973/_matrix/client/versions >/dev/null
xcrun simctl install "$IOS_ID" build/ios/iphonesimulator/Runner.app
python3 scripts/run_chat_recovery_probe.py ios "$IOS_ID" --loopback-invite "$qa/invite"
adb -s "$ANDROID_ID" install -t build/app/outputs/flutter-apk/app-debug.apk
adb -s "$ANDROID_ID" reverse tcp:18973 tcp:18973
python3 scripts/run_chat_recovery_probe.py android "$ANDROID_ID" --loopback-invite "$qa/invite"
adb -s "$ANDROID_ID" reverse --remove tcp:18973
```

The room is unencrypted so the check can compare event IDs and count server messages directly. The original E2EE test remains separate. These checks cover SDK retry semantics, explicit revocation and the native launch policy. They do not prove automatic outbox reconciliation after a process dies during send, elapsed token expiry, full wallet login, external WebView or payment authorization.

### Loopback results on December 13

| Debug target | Seed | Verified consecutive restarts | Median wall time per restart and checks |
|---|---:|---:|---:|
| iPhone Duo 27.2 | 1 | 25/25 | 4.45 s |
| Android API 36 arm64 | 1 | 25/25 | 7.49 s |

Both runners exited with code 0. Across the 50 measured restarts every transaction retry returned the original event ID, all 50 revoked tokens were denied, same-account reauthentication restored access in every case, and all 50 prior signed links were rejected as used. These are repeated checks within 50 restarts, not 200 independent fault trials. The 141 wallet checks and 3 Python driver tests passed. Both app invite files were absent after cleanup. The disposable service and both simulators were stopped.
