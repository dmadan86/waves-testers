#!/usr/bin/env bash
# Runs inside android-emulator-runner (the action booted emulator-5554). Boots the other emulators,
# installs the app on all of them and hands them to ONE Claude agent that plays the people through
# waves/dev.sh. Output goes to results/ (encrypted later), never to the public log.
set -uo pipefail
case "$MODE" in
  sync) DEVS="a:anna b:ben"; BRIEF_FILE=waves/briefs/sync-two-devices.md ;;
  sync-company) DEVS="a:ben b:anna c:malik"; BRIEF_FILE=waves/briefs/sync-company.md ;;
  *) echo "bad MODE"; exit 1 ;;
esac
[[ "$BRIEF" = AGENT_BRIEF.md ]] || BRIEF_FILE=$BRIEF   # a brief typed by hand wins
SDK=${ANDROID_HOME:-/usr/local/lib/android/sdk}
ser() { case $1 in a) echo emulator-5554 ;; b) echo emulator-5556 ;; c) echo emulator-5558 ;; esac; }
mkdir -p results/sync
adb -s emulator-5554 wait-for-device
for d in $DEVS; do
  k=${d%%:*}; [[ "$k" = a ]] && continue
  port=$((5554 + 2 * ($(printf '%d' "'$k") - 97)))
  echo no | "$SDK/cmdline-tools/latest/bin/avdmanager" create avd -n "sync_$k" -k "system-images;android-34;google_apis;x86_64" -d pixel_6 --force >/dev/null
  nohup "$SDK/emulator/emulator" -avd "sync_$k" -port "$port" -no-window -gpu swiftshader_indirect -no-snapshot -noaudio -no-boot-anim -dns-server 127.0.0.1 -memory 2560 -cores 2 > "/tmp/emu_$k.log" 2>&1 &
  for i in $(seq 1 120); do [[ "$(adb -s "emulator-$port" shell getprop sys.boot_completed 2>/dev/null | tr -d '\r')" = 1 ]] && break; sleep 5; done
  for s in window_animation_scale transition_animation_scale animator_duration_scale; do adb -s "emulator-$port" shell settings put global $s 0; done
done
for d in $DEVS; do
  k=${d%%:*}; s=$(ser "$k")
  adb -s "$s" install -r -g app.apk >/dev/null 2>&1 || adb -s "$s" install -r app.apk || echo "install failed on $s"
  adb -s "$s" shell monkey -p "$APP_ID" -c android.intent.category.LAUNCHER 1 >/dev/null 2>&1
done
sleep 15
{ echo "devices:"; adb devices; free -m; } > results/sync/devices.txt 2>&1
PEOPLE=""; for d in $DEVS; do PEOPLE="$PEOPLE device ${d%%:*} is ${d#*:} (login in results/${d#*:}/login.txt);"; done
source scripts/llm_env.sh || exit 1
ALLOWED="Bash(bash waves/dev.sh:*),Bash(sleep:*),Bash(ls:*),Bash(mkdir:*),Read(AGENT_BRIEF.md),Read(waves/brief.md),Read(waves/briefs/**),Read(personas.json),Read(results/**),Write(./results/**),Edit(./results/**)"
# The agent gets an env allowlist: no logins list, service-role key, passphrase or GitHub token.
KEEP=""; for v in PATH HOME LANG TERM TMPDIR ANDROID_HOME ANDROID_SDK_ROOT APP_ID MODEL CLAUDE_CODE_OAUTH_TOKEN ANTHROPIC_API_KEY ANTHROPIC_AUTH_TOKEN ANTHROPIC_BASE_URL ANTHROPIC_MODEL ANTHROPIC_DEFAULT_OPUS_MODEL ANTHROPIC_DEFAULT_SONNET_MODEL ANTHROPIC_DEFAULT_HAIKU_MODEL CLAUDE_CODE_SUBAGENT_MODEL FORCE_PROMPT_CACHING_5M AGENT_TOOLS; do
  [[ -n "${!v+x}" ]] && KEEP="$KEEP $v=${!v}"
done
env -i $KEEP claude -p "Read $BRIEF_FILE, then do it until the final report. One agent, several phones: $PEOPLE. Every adb, screenshot and type command goes through 'bash waves/dev.sh <a|b|c> ...' (see the brief); there is no other way to reach a phone. Screenshots go to results/sync/ named <device>-<NN> (a-01, b-01...)." \
  --model "${MODEL:-sonnet}" --max-turns 600 --output-format json --tools "$AGENT_TOOLS" --allowedTools "$ALLOWED" \
  > results/agent-output.json 2> results/agent-errors.txt
CODE=$?
python3 scripts/agent_status.py results/agent-output.json results/agent-errors.txt sync || true
for d in $DEVS; do adb -s "$(ser "${d%%:*}")" logcat -d -t 4000 '*:W' ReactNativeJS:V AndroidRuntime:E > "results/sync/logcat-${d%%:*}.txt" 2>&1; done
echo "Agent finished (exit $CODE), $(find results -type f | wc -l) files"
