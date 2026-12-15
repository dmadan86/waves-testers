#!/usr/bin/env bash
# Runs ONE allowed command on ONE emulator: bash waves/dev.sh <a|b|c> <adb|python3 ...> args
# a = emulator-5554, b = emulator-5556, c = emulator-5558. adb, screen.py and type.py all honour ANDROID_SERIAL.
set -euo pipefail
case "${1:-}" in a) S=emulator-5554 ;; b) S=emulator-5556 ;; c) S=emulator-5558 ;; *) echo "device must be a, b or c"; exit 2 ;; esac
shift
case "${1:-} ${2:-}" in
  "adb "*|"python3 scripts/android/screen.py"|"python3 scripts/android/type.py") ;;
  *) echo "allowed: adb ..., python3 scripts/android/screen.py <dir> <name>, python3 scripts/android/type.py <text>"; exit 2 ;;
esac
export ANDROID_SERIAL=$S
exec "$@"
