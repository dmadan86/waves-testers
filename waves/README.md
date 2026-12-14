# Waves testers

Wiring that points the mobile-agent-testers template at the Waves app (github.com/dmadan86/waves).
Every run waits for the owner's approval in GitHub (environment `testers`) before anything builds.

```bash
REF=main BRIEF=waves/briefs/forecast.md bash waves/run.sh anna clara   # 1 Android + 1 iOS persona
bash waves/collect.sh <run id>                                          # decrypt into runs/<run id>/
bash waves/codex-review.sh <run id> [waves/briefs/forecast.md]          # runs/<run id>/CODEX_REVIEW.md
```

## Test logins (staging)

Testers sign in with their own email and password on the STAGING Supabase project
(waves-tester-<persona>@example.com, one per persona in personas.json, made with the admin API,
email already confirmed). The `TEST_EMAIL_LOGINS` secret holds `persona=email:password` lines;
waves/login.sh hands each tester only its own, as `results/<persona>/login.txt` (encrypted with
the results) and as the env vars TEST_EMAIL and TEST_PASSWORD. The `BUILD_ARGS` secret must point
the build at staging (made with `waves/set-config.sh` from a copy of the app's `.env` with the
staging URL and key). Phone sign-in is not used: Firebase phone auth fails on CI emulators.

## Feature briefs (`waves/briefs/`)

Step-by-step test cases with "Expect" lines, used as `BRIEF=`. Each one begins with signing in with
the test account (waves/brief.md, "How to get in").

| Brief | `REF` |
|---|---|
| `forecast.md` | `main` |
| `loans.md` | `feat/loan-events` (open PR; not on `main`) |
| `family-reminders.md` | `main` |
| `family-spaces.md` | `feat/retire-couple` (open PR; `main` still has Couple) |
| `expense-claim.md` | `main` |
| `business-layout.md` | `main` |

When the open PRs merge, switch their `REF` to `main`.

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
