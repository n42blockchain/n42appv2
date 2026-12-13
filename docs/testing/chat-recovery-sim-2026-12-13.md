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
