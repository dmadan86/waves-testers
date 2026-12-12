#!/usr/bin/env bash
# Second opinion on a collected run, from Codex, on this machine.
#   bash waves/collect.sh <run id>
#   bash waves/codex-review.sh <run id> [brief file]     # writes runs/<id>/CODEX_REVIEW.md
# The brief defaults to "the one in waves/ that matches the reports". WAVES_APP_DIR (optional) is
# a local checkout of dmadan86/waves for Codex to read; it is never changed.
# The run's folder (reports, screenshots) is read by Codex and so leaves this machine: only run
# it on runs you are happy to share with that service. runs/ is git-ignored.
set -euo pipefail
ID=${1:?usage: bash waves/codex-review.sh <run id> [brief file]}
BRIEF=${2:-}
cd "$(dirname "$0")/.."
REPO=$PWD
RUN=runs/$ID
[ -d "$RUN" ] || { echo "No $RUN: run 'bash waves/collect.sh $ID' first" >&2; exit 1; }
command -v codex >/dev/null || { echo "codex is not installed" >&2; exit 1; }
[ -n "$BRIEF" ] && [ ! -f "$BRIEF" ] && { echo "No brief file $BRIEF" >&2; exit 1; }

if [ -n "$BRIEF" ]; then
  WHICH="The brief the testers followed is $BRIEF (read it, and AGENT_BRIEF.md)."
else
  WHICH="Read AGENT_BRIEF.md, waves/brief.md and the files in waves/briefs/, and decide from the reports which brief the testers followed."
fi
if [ -n "${WAVES_APP_DIR:-}" ] && [ -d "$WAVES_APP_DIR" ]; then
  CODE="The app source is checked out at $WAVES_APP_DIR (read only): search it for the labels and screens in each finding."
else
  CODE="The app source (github.com/dmadan86/waves, apps/mobile/src) is not on this machine: name the likely area from the screen names and visible labels, and say it is a guess."
fi

PROMPT="You review a run of AI mobile testers on the Waves app. The decrypted run is in $RUN (one folder per tester under it; each has report.md, findings.json and numbered screenshots; $RUN/SUMMARY.md lists them). $WHICH $CODE
For every tester, compare their report and screenshots with the Expect lines of the brief, then write ONE markdown review with these parts:
1. Run overview: brief, platforms and personas, which steps were reached and which were blocked (and why: guest wall, wrong build, missing data).
2. Confirmed bugs: each issue that the screenshots or report prove, with severity (blocker, major, minor, cosmetic), the tester screenshot numbers, the steps and the expected result from the brief.
3. Tester mistakes and doubtful findings: things the tester misread, an expected behaviour (check the brief), a step done wrongly, a tool problem (screen capture, typing, the persona's own device setting), or a claim the screenshots do not show. Say why, and open the screenshot before calling a finding confirmed.
4. Duplicates across devices: group the same issue seen by several testers, and note issues that appear on one platform only.
5. Likely code area for each confirmed bug in dmadan86/waves: the screen or component, with file paths when you can verify them.
6. Top three things to fix first.
Be short and concrete. Do not invent screenshots or file paths. Do not change any file."

codex exec -m gpt-6-luna --sandbox read-only -C "$REPO" -o "$REPO/$RUN/CODEX_REVIEW.md" "$PROMPT" </dev/null
echo "Review: $RUN/CODEX_REVIEW.md"
