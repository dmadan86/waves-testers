# Brief (Waves): bank loans (type, EMI, schedule, prepayment, payoff planner)

Read AGENT_BRIEF.md and waves/brief.md first: tools, rules and report files all apply.
Only the mission changes: follow the steps below and check each "Expect".

Needs: `REF=feat/loan-events` (the work is in an open pull request, not on main yet; on main
the Loans screen only has the simple "I borrowed / I lent" form, so every step below fails
there). Loans live in Personal, which is behind a sign-in wall: a guest cannot reach them.
Needs a signed-in test account (see waves/README.md, "What a guest can reach"). If you are a
guest, open the Personal tab, confirm the sign-in wall, write "blocked: guest" in report.md
and stop.

## Steps
1. Personal tab, then the Planning area: the switch "Recurring | Budgets | Loans". Tap "Loans".
   Expect: "Loans" title; a net line; the empty state "No loans yet." with an "Add loan" button.
2. Tap "Add loan". Expect the form "Add loan" with the tabs "I borrowed" and "I lent",
   an "Amount" field, "Interest rate (optional)", "Repayment type" with "Instalment" and
   "One-time", a type picker (Home or property, Personal, Car or vehicle, Education, Gold,
   Business), "Starts on", "Repeats", "Tenure" with Years/Months, an "End date".
3. Choose "I borrowed". Amount 500000. Interest rate 9. Repayment type "Instalment".
   Tenure 5 years (or 60 months). Type "Car or vehicle".
   Expect: the instalment field fills by itself with the monthly amount (about 10,379 for these
   numbers; a different figure within a few percent is fine, a blank or zero is a bug). The
   "End date" fills in (grey, "Worked out from the start date and tenure").
4. Change the tenure to 3 years. Expect the instalment to change at once (higher). Put it back to 5.
5. Type a different instalment yourself (e.g. 11000). Expect the hint "Worked out from the rate
   and tenure: ... Yours is used." Put the calculated amount back.
6. Under "Repeats" choose each of Monthly, Quarterly, Half-yearly, Yearly. Expect the label to
   show the day, e.g. "12th of every month" / "every 3 months", and the instalment to scale.
   Finish on Monthly. Payment to: "Test bank". Tap "Save loan".
7. Expect: back on the Loans list with the new loan showing the outstanding amount. Open the loan.
   Expect the detail: "Instalment", "Next due", "Balance left", "Instalments left", "Total
   interest", "Debt-free by", a "x% repaid" bar, and a "Schedule" list with one row per
   instalment, each with a "Mark paid" button.
8. Tap "Mark paid" on the first instalment. Expect it to turn paid (or leave the list), "Balance
   left" to go down, "Instalments left" to drop by 1 and the "% repaid" to rise. Mark the same
   one again if it is still tappable: it must not double count.
9. Prepayment: tap "Prepayment". Expect a sheet with Date, Amount and "What changes?" with
   "Change tenure" and "Change instalment". Enter 50000, choose "Change tenure", save.
   Expect a "Timeline" entry "Prepaid", a shorter "Debt-free by" date, less "Total interest".
   Do it again with "Change instalment": the instalment drops, the date does not move.
10. Rate change: tap "Rate change", new rate 8, save. Expect a "Rate change" timeline entry and a
    new instalment or date.
11. Payoff planner: it appears only with 2 or more loans you owe. Add a second loan (I borrowed,
    200000, 12%, 2 years, instalment). Back on the Loans list, scroll to the bottom.
    Expect "Payoff planner" with "Avalanche" and "Snowball", "Extra per month", "Debt-free by",
    "Total interest". Enter 2000 extra: the dates must move earlier and the line "Interest -..."
    shows what is saved. Switch Avalanche/Snowball: the numbers may change, nothing breaks.
12. Edge cases, one at a time: amount 0 and Save (expect a clear refusal, not a crash); rate 0
    (instalment = amount / months); tenure 0; a very long tenure (40 years); the keyboard
    covering the Save button.
13. Layout: cut text, the schedule not scrolling, sheets that cover the whole screen.

## Report
Screens: "Loans", "Add loan", "Loan detail", "Payoff planner". Put the numbers you typed and the
numbers you saw in each finding.
