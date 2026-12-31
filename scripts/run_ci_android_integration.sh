#!/usr/bin/env bash
set -euo pipefail

# Flutter reinstalls the test app between suites. Grant camera access only
# on the disposable CI emulator, including after each reinstall.
grant_camera() {
  while true; do
    if adb shell pm path ai.n42.www 2>/dev/null | grep -q '^package:'; then
      adb shell pm grant ai.n42.www android.permission.CAMERA 2>/dev/null || true
    fi
    sleep 1
  done
}
grant_camera &
grant_pid=$!
trap 'kill "$grant_pid" 2>/dev/null || true' EXIT
flutter test integration_test/ --no-pub --reporter expanded \
  --dart-define=N42_E2E_INCLUDE_CHAT=false 2>&1 | tee android-integration.log
