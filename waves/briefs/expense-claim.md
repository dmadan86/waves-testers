# Brief (Waves): expense claim PDF

Read AGENT_BRIEF.md and waves/brief.md first: tools, rules and report files all apply.
Only the mission changes: follow the steps below and check each "Expect".

Needs: `REF=main`. Path A (Personal "Work claims") needs a signed-in test account, since
Personal is behind a sign-in wall. Path B (a Business space) can be done as a guest if the
Business space is your one guest group. Do the path you can reach and say which in report.md.

## A. Personal, Work claims (signed-in test account)
1. Personal tab, then its tools: open "Work claims". Expect the title "Work claims" and the hint
   "Pick dates or tap the expenses to claim, then make one PDF with the bills."
2. Expect period chips "Today", "This week", "This month", "All", a "Work claims only" switch and
   an "Expenses" list, or the empty state "No expenses here" ("Turn on Work claim when you add
   an expense ..."). If empty: add two expenses first (Personal, add expense, turn on the Work
   claim switch, amounts 120 and 80, a category, one with a bill photo if you can), then return.
3. Tap two expenses. Expect "2 selected" and a "Make claim" button.
4. Fill the optional fields: "Name on the claim", "Employer (optional)" with "Test Co". Leave
   "Include bill photos" in each state once.
5. Tap "Make claim". Expect a preview of the PDF titled "Expense claim" with Claimant, Employer,
   Period, "Claim no.", a table (Date, Time, Description, Category, Place, Amount, Bill), a
   "Total" that equals the sum of the picked rows, and signature lines "Employee" and "Approved
   by". Expect "Generated with Waves" at the foot.
6. Try the layouts "Classic", "Compact" and "Modern" if they are offered ("Claim PDF layout").
   Expect the same data in each. Try "Print" and "Add place". Expect no crash.
7. Go back with nothing selected and tap "Make claim" again: expect it to refuse politely.

## B. Business space (works as a guest)
8. Create a Business space as your one guest group (Home, new group, "For work?" or the Business
   option). Open it, find Team or People and open your own statement (a member's page with
   "Make claim"). Tap "Make claim".
   Expect the same kind of preview. If your own member page has no such button, say so.

## Report
Screens: "Work claims", "Claim preview", "Business statement". For the PDF preview, report
any total that does not equal the picked rows, clipped columns and missing bill pages.
