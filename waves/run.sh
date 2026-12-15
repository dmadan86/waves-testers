#!/usr/bin/env bash
# Start a run of AI testers on Waves.
#   bash waves/run.sh                          # 2 Android (anna small phone, ben big phone) + 1 iOS tester on main
#   bash waves/run.sh anna,malik clara,jonas   # pick personas (personas.json), or "all" / "none"
#   MODE=sync bash waves/run.sh                # two emulators, one agent, shared group (sync-company: three)
#   REF=my-branch BRIEF=waves/briefs/home.md bash waves/run.sh
set -euo pipefail
ANDROID=${1:-anna,ben}
IOS=${2:-clara}
MODEARG=()
case "${MODE:-}" in   # MODE=sync (anna + ben, 2 emulators) | sync-company (ben owner, anna + malik, 3 emulators)
  sync) MODEARG=(-f mode=sync); ANDROID=anna; IOS=none; BRIEF=${BRIEF:-waves/briefs/sync-two-devices.md} ;;
  sync-company) MODEARG=(-f mode=sync-company); ANDROID=anna; IOS=none; BRIEF=${BRIEF:-waves/briefs/sync-company.md} ;;
esac
args=(${MODEARG[@]+"${MODEARG[@]}"} -f source_repo=dmadan86/waves -f ref="${REF:-main}" -f app_dir=apps/mobile
  -f app_id=app.waves.mobile -f framework=expo
  -f android_build='bash "$GITHUB_WORKSPACE/waves/android.sh"' -f apk_path=waves.apk
  -f ios_build='bash "$GITHUB_WORKSPACE/waves/ios.sh"' -f ios_app_path=waves-sim.app
  -f android_personas="$ANDROID" -f ios_personas="$IOS")
args+=(-f brief="${BRIEF:-waves/brief.md}")
gh workflow run agent-testers.yml -R dmadan86/waves-testers "${args[@]}"
sleep 5
gh run list -R dmadan86/waves-testers --workflow agent-testers.yml -L 1
