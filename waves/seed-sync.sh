#!/usr/bin/env bash
# Idempotent staging seed for the multi-device scenarios (waves/briefs/sync-*.md).
#   bash waves/seed-sync.sh sync          # group "Sync test": anna admin, ben member
#   bash waves/seed-sync.sh sync-company  # company "Sync Co": ben owner, anna + malik employees
# Needs STAGING_SERVICE_ROLE_KEY and TEST_EMAIL_LOGINS. STAGING ONLY: the URL below is fixed and
# the script refuses anything else. The group is made by the app's own RPC (waves_create_group),
# signed in as the owner; the other members are added with plain rows (the stamp trigger sets updated_seq).
set -euo pipefail
URL=https://qalcpmujdzosuvuyacew.supabase.co
MODE=${1:?sync or sync-company}
K=${STAGING_SERVICE_ROLE_KEY:?missing STAGING_SERVICE_ROLE_KEY}
echo "::add-mask::$K"
case "$MODE" in
  sync) NAME="Sync test"; TYPE=other; OWNER=anna; OTHERS="ben" ;;
  sync-company) NAME="Sync Co"; TYPE=company; OWNER=ben; OTHERS="anna malik" ;;
  *) echo "unknown mode $MODE"; exit 1 ;;
esac
cred() { printf '%s\n' "$TEST_EMAIL_LOGINS" | grep "^$1=" | head -1 | cut -d= -f2-; }
api() { # on failure print the HTTP status and the server's error body (never the request: it can hold a password)
  local out code; out=$(mktemp)
  code=$(curl -sS -o "$out" -w '%{http_code}' -H "apikey: $K" -H "Authorization: Bearer ${TOKEN:-$K}" -H "Content-Type: application/json" "$@") || { rm -f "$out"; return 1; }
  if [[ "$code" -ge 400 ]]; then echo "seed: HTTP $code: $(head -c 400 "$out")" >&2; rm -f "$out"; return 1; fi
  cat "$out"; rm -f "$out"
}
login() { # sets TOKEN_<persona> and ID_<persona>
  local v email pw r
  v=$(cred "$1"); email=${v%%:*}; pw=${v#*:}
  r=$(TOKEN=$K api -X POST "$URL/auth/v1/token?grant_type=password" -d "$(jq -n --arg e "$email" --arg p "$pw" '{email:$e,password:$p}')")
  printf -v "TOKEN_$1" %s "$(jq -r .access_token <<<"$r")"; printf -v "ID_$1" %s "$(jq -r .user.id <<<"$r")"
}
for p in $OWNER $OTHERS; do
  login "$p"; id=ID_$p
  # a profile row must exist before the app first runs (ignore if already there)
  TOKEN=$K api -X POST "$URL/rest/v1/profiles?on_conflict=id" -H "Prefer: resolution=ignore-duplicates" \
    -d "$(jq -n --arg i "${!id}" --arg n "$p" '{id:$i,display_name:$n}')" >/dev/null
done
oid=ID_$OWNER
G=$(TOKEN=$K api -G "$URL/rest/v1/groups" --data-urlencode "select=id" --data-urlencode "name=eq.$NAME" \
  --data-urlencode "created_by=eq.${!oid}" --data-urlencode "deleted_at=is.null" --data-urlencode "limit=1" | jq -r '.[0].id // empty')
if [[ -z "$G" ]]; then
  tok=TOKEN_$OWNER
  if [[ "$TYPE" = company ]]; then # staging only: a second company needs a paid slot, so give the owner a fake active one
    TOKEN=$K api -X POST "$URL/rest/v1/company_slots?on_conflict=store_txn_id" -H "Prefer: resolution=ignore-duplicates" \
      -d "$(jq -n --arg p "${!oid}" --arg t "seed-sync-$OWNER" '{store_txn_id:$t,profile_id:$p,active:true}')" >/dev/null
  fi
  G=$(TOKEN=${!tok} api -X POST "$URL/rest/v1/rpc/waves_create_group" \
    -d "$(jq -n --arg n "$NAME" --arg t "$TYPE" '{p_name:$n,p_type:$t,p_currency:"INR"}')" | jq -r .)
  echo "created $NAME"
fi
for p in $OTHERS; do
  pid=ID_$p
  row=$(TOKEN=$K api -G "$URL/rest/v1/group_members" --data-urlencode "select=id,left_at" --data-urlencode "group_id=eq.$G" \
    --data-urlencode "profile_id=eq.${!pid}" --data-urlencode "limit=1")
  if [[ "$(jq length <<<"$row")" = 0 ]]; then
    TOKEN=$K api -X POST "$URL/rest/v1/group_members" \
      -d "$(jq -n --arg g "$G" --arg p "${!pid}" '{group_id:$g,profile_id:$p,role:"member",joined_via:"seed"}')" >/dev/null
    echo "added $p"
  elif [[ "$(jq -r '.[0].left_at' <<<"$row")" != null ]]; then
    TOKEN=$K api -X PATCH "$URL/rest/v1/group_members?id=eq.$(jq -r '.[0].id' <<<"$row")" -d '{"left_at":null}' >/dev/null
    echo "re-added $p"
  fi
done
echo "Seed ready: $NAME"
