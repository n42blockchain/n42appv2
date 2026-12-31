#!/usr/bin/env bash
# Build release artifacts at the committed version; never upload or source .env.
# Usage: ./build_release.sh [apk|apk-arm64|aab|android|ipa|all] [--dart-define-from-file PATH]
set -euo pipefail

PROJECT_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TARGET="${1:-all}"
if [ "$#" -gt 0 ]; then shift; fi
case "$TARGET" in
  apk|apk-arm64|aab|android|ipa|all) ;;
  *) echo "Unknown release target: $TARGET" >&2; exit 64 ;;
esac
unset N42_WEBSITE_ARM64
CONFIG_FILE=""
while [ "$#" -gt 0 ]; do
  case "$1" in
    --dart-define-from-file)
      if [ "$#" -lt 2 ] || [ ! -f "$2" ] || [ ! -r "$2" ]; then
        echo "Release configuration file is missing or unreadable" >&2; exit 64
      fi
      CONFIG_FILE="$(cd "$(dirname "$2")" && pwd)/$(basename "$2")"
      shift 2 ;;
    *) echo "Unknown release option" >&2; exit 64 ;;
  esac
done
cd "$PROJECT_ROOT"
python3 scripts/quality_gate.py version pubspec.yaml
if [ -z "$CONFIG_FILE" ] && [ -f .env ]; then CONFIG_FILE="$PROJECT_ROOT/.env"; fi
BUILD_ARGS=()
if [ -n "$CONFIG_FILE" ]; then
  python3 scripts/release/validate_release_config.py "$CONFIG_FILE"
  BUILD_ARGS+=("--dart-define-from-file=$CONFIG_FILE")
fi
if [ "$TARGET" != ipa ] && [ ! -f android/key.properties ]; then
  echo "Android release signing requires android/key.properties" >&2; exit 1
fi
# Flutter build must still refresh release registrants to exclude dev plugins.
flutter pub get --enforce-lockfile
mkdir -p build/release-evidence
python3 scripts/release/wallet_capability_manifest.py --output build/release-evidence/wallet-source.json
build_apk() {
  N42_WEBSITE_APK=1 flutter build apk --release ${BUILD_ARGS[@]+"${BUILD_ARGS[@]}"}
  python3 scripts/release/wallet_capability_manifest.py --artifact build/app/outputs/flutter-apk/app-release.apk --require-source build/release-evidence/wallet-source.json --output build/release-evidence/wallet-apk.json
  python3 scripts/release/android_updates.py build/app/outputs/flutter-apk/app-release.apk
}
build_arm64_candidate() (
  # Flutter writes both distributions to the same output paths. Preserve a
  # prior universal build and keep rejected candidates out of release uploads.
  local output=build/app/outputs
  local saved
  mkdir -p "$output"
  saved=$(mktemp -d "$output/.arm64-XXXXXXXX")
  local paths=(flutter-apk/app-release.apk flutter-apk/app-release.apk.sha1 apk/release)
  local ready=0
  restore_outputs() {
    local path
    for path in "${paths[@]}"; do
      if [[ $ready == 1 && -e "$output/$path" ]]; then
        mv "$output/$path" "$saved/new/$path"
      fi
      if [[ -e "$saved/old/$path" ]]; then
        mv "$saved/old/$path" "$output/$path"
      fi
    done
  }
  mkdir -p "$saved"/{old,new}/{flutter-apk,apk}
  trap restore_outputs EXIT
  for path in "${paths[@]}"; do
    if [[ -e "$output/$path" ]]; then
      mv "$output/$path" "$saved/old/$path"
    fi
  done
  ready=1
  unset N42_PREVIOUS_APK
  N42_WEBSITE_APK=1 N42_WEBSITE_ARM64=1 flutter build apk --release --target-platform android-arm64 ${BUILD_ARGS[@]+"${BUILD_ARGS[@]}"}
  local apk=build/app/outputs/flutter-apk/app-release.apk
  python3 scripts/release/wallet_capability_manifest.py --artifact "$apk" --require-source build/release-evidence/wallet-source.json --output build/release-evidence/wallet-apk-arm64.json
  python3 scripts/release/android_updates.py --arm64-candidate "$apk"
)
build_aab() {
  N42_WEBSITE_APK=0 flutter build appbundle --release ${BUILD_ARGS[@]+"${BUILD_ARGS[@]}"}
  python3 scripts/release/wallet_capability_manifest.py --artifact build/app/outputs/bundle/release/app-release.aab --require-source build/release-evidence/wallet-source.json --output build/release-evidence/wallet-aab.json
  python3 scripts/release/android_updates.py build/app/outputs/bundle/release/app-release.aab
}
build_ipa() {
  IPA_ARGS=(--no-bump)
  if [ -n "$CONFIG_FILE" ]; then IPA_ARGS+=(--dart-define-from-file "$CONFIG_FILE"); fi
  bash scripts/build_ipa.sh "${IPA_ARGS[@]}"
}
case "$TARGET" in
  apk) build_apk ;;
  apk-arm64) build_arm64_candidate ;;
  aab) build_aab ;;
  android) build_aab; build_apk ;;
  ipa) build_ipa ;;
  all) build_aab; build_apk; build_ipa ;;
esac
