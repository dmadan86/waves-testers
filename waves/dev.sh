#!/usr/bin/env bash
# Runs ONE allowed command on ONE emulator: bash waves/dev.sh <a|b|c> <command...>
# a = emulator-5554, b = emulator-5556, c = emulator-5558 (the serial is fixed here, never taken from the agent).
# Allowed (anything else: exit 2): python3 scripts/android/screen.py|type.py, and adb [-s <that serial>]
#   shell input ... | exec-out screencap -p | shell screencap ... | shell dumpsys window ... | shell date ...
#   shell svc wifi|data enable|disable | shell cmd connectivity airplane-mode enable|disable
#   shell am start ...<app id>... | shell monkey -p <app id> ...
# No pull, push, install, forward, reverse, root or free-form shell. Shell metacharacters are refused.
set -euo pipefail
deny() { echo "waves/dev.sh: not allowed: $*" >&2; exit 2; }
case "${1:-}" in a) S=emulator-5554 ;; b) S=emulator-5556 ;; c) S=emulator-5558 ;; *) deny "device must be a, b or c" ;; esac
shift
export ANDROID_SERIAL=$S
case "${1:-} ${2:-}" in
  "python3 scripts/android/screen.py"|"python3 scripts/android/type.py") exec "$@" ;;
  "adb "*) ;;
  *) deny "$*" ;;
esac
shift   # adb
if [[ "${1:-}" = -s ]]; then [[ "${2:-}" = "$S" ]] || deny "-s must be $S"; shift 2; fi
case "$*" in *[\;\|\&\$\`\<\>\(\)\\\"\']*|*$'\n'*) deny "metacharacters: $*" ;; esac
APP=${APP_ID:-app.waves.mobile}
case "${1:-} ${2:-} ${3:-}" in
  "shell input "*|"shell screencap "*|"shell dumpsys window"*|"shell date "*|"shell date") ;;
  "exec-out screencap -p") [[ $# -eq 3 ]] || deny "$*" ;;
  "shell svc wifi"|"shell svc data") case "${4:-}" in enable|disable) [[ $# -eq 4 ]] || deny "$*" ;; *) deny "$*" ;; esac ;;
  "shell cmd connectivity") [[ "${4:-}" = airplane-mode ]] && case "${5:-}" in enable|disable) [[ $# -eq 5 ]] ;; *) false ;; esac || deny "$*" ;;
  "shell am start") case "$*" in *"$APP"*) ;; *) deny "am start only for $APP" ;; esac ;;
  "shell monkey -p") [[ "${4:-}" = "$APP" ]] || deny "monkey only for $APP" ;;
  *) deny "$*" ;;
esac
exec adb "$@"
