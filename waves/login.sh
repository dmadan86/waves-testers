#!/usr/bin/env bash
# Gives the tester of $PERSONA its own staging email and password, and nobody else's.
# TEST_EMAIL_LOGINS (secret) has one "persona=email:password" line per persona; the
# accounts live on the staging Supabase project only.
# Writes results/<persona>/login.txt (encrypted with the rest of the results) and
# TEST_EMAIL / TEST_PASSWORD for later steps. Both values are masked in the logs. Never prints them.
set -euo pipefail
line=$(printf '%s\n' "${TEST_EMAIL_LOGINS:-}" | grep "^${PERSONA}=" | head -1) || true
[[ -n "$line" ]] || { echo "No test login for $PERSONA: the tester has no account to sign in with"; exit 0; }
v=${line#*=}; email=${v%%:*}; password=${v#*:}
echo "::add-mask::$email"; echo "::add-mask::$password"
printf 'TEST_EMAIL=%s\nTEST_PASSWORD=%s\n' "$email" "$password" >> "$GITHUB_ENV"
mkdir -p "results/$PERSONA"
printf 'TEST_EMAIL=%s\nTEST_PASSWORD=%s\n' "$email" "$password" > "results/$PERSONA/login.txt"
echo "Test login ready for $PERSONA"
