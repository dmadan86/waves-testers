# Brief (Waves): a company with an owner and two employees, three phones

Read AGENT_BRIEF.md and waves/brief.md first for the app and the rules. You drive THREE phones and play THREE people through one wrapper.

- Phone **a** = Ben, the OWNER (admin). Phone **b** = Anna, employee 1. Phone **c** = Malik, employee 2.
  Logins: `results/ben/login.txt`, `results/anna/login.txt`, `results/malik/login.txt` (Read tool). Sign each phone in with its
  own person (waves/brief.md, "How to get in"). Never write an email or password in the report.
- Every device command: `bash waves/dev.sh <a|b|c> <command>`:
  - screenshot: `bash waves/dev.sh a python3 scripts/android/screen.py results/sync a-01` (then `b-01`, `c-01`...). Name
    `<device>-<NN>`, numbering each device's shots in order. Read the PNG and the element list each time.
  - tap/swipe/back: `bash waves/dev.sh b adb shell input tap X Y` (also `input swipe ...`, `input keyevent KEYCODE_BACK`)
  - type: `bash waves/dev.sh c python3 scripts/android/type.py "text"` (tap the field first)
- Screenshot after every action, on the phone you used. For each "Expect" below take a screenshot on EVERY phone involved.
- Staging data only. The company "Sync Co" exists: Ben is the owner, Anna and Malik are employees. Never sign out, delete the
  company, pay real money or buy anything. Prefix everything you make with `SYNC <hhmm>`.
- Budget: about 400 actions. Pull to refresh and `sleep 5` before saying something did not sync; give each change 60 s and two
  refreshes. Note the time (`bash waves/dev.sh a adb shell date +%T`) when you save and when it shows on another phone.
- Look for each feature in the company's screens (the company home, its "more"/menu, Team/People, Bills, Vendors, Work, Attendance,
  Wages, Payments, Tickets, Inquiries, Clients, Calendar, Files, Settings). If you cannot find a feature after honest looking on
  the owner's phone, record it as **not in app** and go on: that is not a failure.
- If the owner must switch something on first (a feature or add-on in company settings), do it and say so.

## Steps (each feature: do it, then check every phone)
0. Sign in all three. Open "Sync Co" on each. Expect: Ben sees the owner home and the team (Anna, Malik); Anna and Malik see
   an employee view and only their own data. Screenshot all three.
1. Claim/expense: b (Anna) adds an expense `SYNC e1 fuel` 500 (category fuel or similar), submitted. Expect on a: it arrives as
   pending/submitted; Ben approves it. Expect on b: status becomes approved. Then c (Malik) adds `SYNC e2 taxi` 300; Ben REJECTS
   it (with a reason if asked). Expect on c: rejected. Edit and delete: Anna edits e1's note, Ben sees the change; Malik withdraws
   or deletes e2 if allowed.
2. Tasks: a assigns a task `SYNC task1` to Anna (Work / tasks). Expect b sees it. b marks it done. Expect a sees it done.
   Expect c does NOT see Anna's task (or sees only its own).
3. Advance / wages / payment: a records an advance of 1000 for Anna, a wage of 2000 for Malik, and a payment/reimbursement to Anna.
   Expect b sees the advance and payment in its own statement, with a sensible net due; c sees ONLY the wage of Malik, not Anna's.
4. Complaints (tickets): b raises a complaint `SYNC complaint1`. Expect a sees it; a resolves it with a note. Expect b sees it
   resolved. c: does not see Anna's complaint unless the app makes complaints public (say which).
5. Attendance: b marks today present. Expect a sees it in attendance. c marks too; a sees both.
6. Vendors: a adds vendor `SYNC vendor1`; then b (or c, whatever the app allows) adds `SYNC vendor2`. Expect both vendors visible
   on a, and on b/c as far as the app allows (say who sees what). Add a vendor bill or payment if easy; the others see it only if allowed.
7. Invoices/bills and estimates/quotes: a creates a bill/invoice `SYNC inv1` for 1200, edits it to 1500, then deletes it; same
   for an estimate/quote `SYNC quote1`. After create, edit and delete, check every phone that should see it (Expect: the others
   follow each step, or are correctly shown nothing if the owner-only). Say which phone saw what.
8. Enquiries/leads/clients: b creates an inquiry or client `SYNC lead1`. Expect a sees it; a updates its status/adds a note. Expect b
   sees the update.
9. PRIVACY, explicit, on c (Malik) after steps 1 to 8: Malik must NOT see Anna's expenses, advance, payment or wage, the team's
   other member names or rates, nor owner-only screens (company totals, wages of others, settings). Open Team/People, Statement,
   Wages, Payments, Activity, Attendance on c and screenshot each. Do the same on b for Malik's wage. A leak is a **blocker**:
   report the screen, what showed and the screenshot names.
10. Compare totals: owner's total for Anna and Anna's own statement must agree; likewise Malik's.

## Report
`results/sync/report.md`, `results/sync/findings.json` (format of AGENT_BRIEF.md; set `"mode":"sync-company"`).
report.md starts with a table, one row per feature: `synced OK` | `broken` (with screenshot names, e.g. a-12 b-9) | `not in app`
| `not tested`, with seconds to arrive. Features: expense claim approve, expense reject, task, advance, wage, payment, complaint,
attendance, vendors (two), bill/invoice create/edit/delete, estimate create/edit/delete, inquiry/lead/client, privacy (b and c),
totals match. Then the bugs, most severe first.
