# Brief (Waves): two phones, one shared group

Read AGENT_BRIEF.md and waves/brief.md first for the app and the rules. Three things change:
you drive TWO phones at once, you are TWO people, and the tools go through one wrapper.

- Phone **a** is Anna, phone **b** is Ben. Both are signed out at the start, on the Waves first screen.
  Each person's login is in `results/anna/login.txt` and `results/ben/login.txt` (Read tool).
  Sign each phone in with its own person (waves/brief.md, "How to get in"). Never write the email or password in the report.
- Every device command goes through `bash waves/dev.sh <a|b> <command>`:
  - screenshot: `bash waves/dev.sh a python3 scripts/android/screen.py results/sync a-01` (then `b-01`...). Name them
    `<device>-<NN>`, numbering each device's shots in order. Read the PNG and the element list each time.
  - tap/swipe/back: `bash waves/dev.sh b adb shell input tap X Y`, `... input swipe ...`, `... input keyevent KEYCODE_BACK`
  - type: `bash waves/dev.sh a python3 scripts/android/type.py "text"` (tap the field first)
- Take a screenshot after every action, on the device you just used. For each "Expect" below, take a screenshot on BOTH
  phones so the report can show them side by side.
- Staging data only. The group "Sync test" already exists with both people in it. Never sign out, delete the group or buy anything.
  Use the title prefix `SYNC <hhmm>` (the minute you start) on everything you make, and write the amounts exactly as below.
- Budget: about 150 actions. Wait with `sleep 5` and pull down to refresh before calling something "not synced". Time every arrival:
  note the clock (`bash waves/dev.sh a adb shell date +%T`) when you save on one phone and when it shows on the other.
  A change that has not arrived after 60 s and two pull-to-refresh is a bug.

## Steps
1. Phone a: sign in as Anna. Phone b: sign in as Ben. Skip any tour. Open Home on both: Expect the group "Sync test" on both
   (pull to refresh if not). Open it on both. Note each phone's balance line.
2. a: add an expense in "Sync test": title `SYNC t1 dinner`, amount 600, paid by Anna, split equally with Ben. Expect on a: the
   expense in the list. Note the time.
3. b: stay on the group (pull to refresh). Expect `SYNC t1 dinner` 600 within 60 s, and Ben's balance "you owe" 300.
   Expect a's balance "you are owed" 300. Screenshot both. Note the arrival time.
4. b: open the expense and edit it: title `SYNC t1 dinner EDITED`, amount 800. Save. Expect on b the new title and 800.
5. a: pull to refresh. Expect `SYNC t1 dinner EDITED` and 800 within 60 s; balances now 400 / 400 on both phones. Screenshot both.
6. a: delete the expense (open it, the delete action, confirm). Expect it gone on a.
7. b: pull to refresh. Expect it gone within 60 s; both balances back to what they were in step 1. Screenshot both.
8. Offline edit (skip if it takes more than 15 actions): a: add `SYNC t2 coffee`, 100, paid by Anna, split equally. b: confirm it arrives.
   Then b: airplane mode on (`bash waves/dev.sh b adb shell cmd connectivity airplane-mode enable`; if that is refused or does nothing, `adb shell svc wifi disable` and `svc data disable`), edit the expense to 200 and save. Expect it saved locally and maybe a "pending" mark.
   a: still shows 100. Turn airplane mode off on b (`... airplane-mode disable`, or `svc wifi enable`), wait 30 s. Expect a shows 200.
   Then a deletes `SYNC t2 coffee` and b confirms it is gone.
9. Compare the balance on both phones after every step: they must agree. Any difference is a bug.

## Report
`results/sync/report.md`, `results/sync/findings.json` (format of AGENT_BRIEF.md; set `"mode":"sync"`).
In report.md include a table: step, what you did, expected, a-shot, b-shot, seconds until it arrived, pass/fail.
Say plainly for each of: add, receive, edit, edit received, delete, delete received, offline edit, balances match.
List any sync bug with both screenshot names. Do not call slow UI a bug, only things that never arrive, arrive wrong or differ.
