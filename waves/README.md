# Waves testers

Wiring that points the mobile-agent-testers template at the Waves app (github.com/dmadan86/waves).
Every run waits for the owner's approval in GitHub (environment `testers`) before anything builds.

```bash
REF=main BRIEF=waves/briefs/forecast.md bash waves/run.sh anna clara   # 1 Android + 1 iOS persona
bash waves/collect.sh <run id>                                          # decrypt into runs/<run id>/
bash waves/codex-review.sh <run id> [waves/briefs/forecast.md]          # runs/<run id>/CODEX_REVIEW.md
```

## Feature briefs (`waves/briefs/`)

Step-by-step test cases with "Expect" lines, used as `BRIEF=`. Each one starts with a part a guest
can do and marks the part that needs a signed-in account.

| Brief | `REF` | Guest can reach |
|---|---|---|
| `forecast.md` | `main` | The "Forecast preview" switch and the Personal sign-in wall. Not the card or screen |
| `loans.md` | `feat/loan-events` (open PR; not on `main`) | Nothing: Loans sit in Personal |
| `family-reminders.md` | `main` | The "Reminders preview" switch and the "verified number needed" refusal |
| `family-spaces.md` | `feat/retire-couple` (open PR; `main` still has Couple) | The pickers (no Couple), not the create |
| `expense-claim.md` | `main` | Path B only (Business space); Path A (Personal "Work claims") needs sign-in |
| `business-layout.md` | `main` | Everything, when the Business space is the guest's one group |

When the open PRs merge, switch their `REF` to `main`.

## What a guest cannot reach

A guest (Skip or Continue as guest) is an anonymous session with one group and ten days.
From the app code: the Personal tab is a sign-in wall for guests (a guest session cannot be signed
back into, so private records are not kept under one), which closes Forecast, Loans and Work
claims. A Family space needs a verified phone number, which a guest does not have. Sign-in is by
phone code or an e-mail code; Google and Apple sign-in cannot work on the test phones, and no
tester can read an SMS or a mailbox.

No test account exists, and none is invented here. Proposed fix, for the owner:

1. On a staging Supabase project (not production, because tester runs create data), add Supabase
   "test phone numbers with fixed OTPs" for two or three numbers, and mark the accounts verified.
2. Store the number and code as GitHub secrets (`WAVES_TEST_PHONE`, `WAVES_TEST_OTP`) and add them
   to the BUILD_ARGS `.env` pointing the build at that staging project (`waves/set-config.sh`).
3. Hand the number and code to the agent at run time through a file the workflow writes from the
   secrets (never in a brief or an input, which are public on a public repo), and add a line to
   the briefs: "sign in with the phone in `results/<persona>/login.txt`".

Until then the signed-in parts report "blocked: guest" and the run is a smoke test. Note that
today's builds use the config from `set-config.sh`: check it does not point at production before
the first signed-in run.

## The Codex review

`waves/codex-review.sh <run id>` calls `codex exec -m gpt-6-luna --sandbox read-only` with stdin
closed, on the decrypted run. It writes `runs/<run id>/CODEX_REVIEW.md`: for each tester, the
report and screenshots checked against the brief's "Expect" lines, confirmed bugs against tester
mistakes with severity, duplicates across devices, the likely code area in dmadan86/waves, and the
top three fixes. Set `WAVES_APP_DIR` to a local checkout of the app so Codex can name real files
(it is only read). `runs/` is git-ignored; the reports and screenshots go to Codex, so run it only
on runs you are happy to share.

## Tester build changes

`common.sh` patches the build's copy of `src/lib/forecast/enabled.ts` so the Forecast and
Reminders preview switches show (the app hides them in public builds). It warns if the app changed.
`android.sh` builds `:app:assembleRelease` only, not the Wear OS module.
