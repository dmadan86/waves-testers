#!/usr/bin/env bash
# Gives the tester of $PERSONA its own staging test phone and code, and nobody else's.
# TEST_PHONE_LOGINS (secret) has one "persona=+1555...:code" line per persona.
# Writes results/<persona>/login.txt (encrypted with the rest of the results) and
# TEST_PHONE / TEST_OTP for later steps. Both values are masked in the logs. Never prints them.
set -euo pipefail
line=$(printf '%s\n' "${TEST_PHONE_LOGINS:-}" | grep "^${PERSONA}=" | head -1) || true
[ -n "$line" ] || { echo "No test login for $PERSONA: the tester has no phone to sign in with"; exit 0; }
v=${line#*=}; phone=${v%%:*}; otp=${v#*:}
echo "::add-mask::$phone"; echo "::add-mask::$otp"
printf 'TEST_PHONE=%s\nTEST_OTP=%s\n' "$phone" "$otp" >> "$GITHUB_ENV"
mkdir -p "results/$PERSONA"
printf 'TEST_PHONE=%s\nTEST_OTP=%s\n' "$phone" "$otp" > "results/$PERSONA/login.txt"
echo "Test login ready for $PERSONA"
