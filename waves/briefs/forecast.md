# Brief (Waves): Forecast in Personal

Read AGENT_BRIEF.md and waves/brief.md first: tools, rules and report files all apply.
Only the mission changes: follow the steps below and check each "Expect".

Needs: `REF=main`. The build must show the "Forecast preview" switch (waves/android.sh
and waves/ios.sh patch that in). Personal is behind a sign-in wall, so a guest can only
do part A. Part B needs a signed-in test account (see waves/README.md, "What a guest can
reach"). If you are a guest, do A, write "B blocked: guest" in report.md and stop.

## A. The switch (a guest can do this)
1. Open Profile (the avatar or settings entry on Home). Scroll the settings list.
   Expect: a row "Forecast preview" with the line "Today's target and goals, worked out on your phone".
   If the row is missing: major, say that the build is a public build (switch hidden).
2. Open the row, turn on "Show Forecast". Go back to Profile and open it again.
   Expect: the switch is still on (settings are read when a screen opens).
3. Open the Personal tab as a guest.
   Expect: a sign-in wall for Personal, not the ledger. Note the wording. A crash or an empty
   white screen is a blocker.

## B. The card and the screen (signed-in test account only)
4. Open the Personal tab. Expect, top to bottom: the hero (verdict card), then the Forecast card,
   then the Ask card. The Forecast card must sit directly under the hero, above Ask.
5. Expect the hero to show "So far" with the spent figure. The words "Safe to spend today" and
   the caption under the figure must NOT appear anywhere on this screen.
6. With no income and under 2 weeks of spending, expect the Forecast card line to say
   "Add your income, and N more weeks of spending ..." style text ("Add {items} so Waves can
   forecast for you"), not a blank card and not a zero.
7. Tap the card. Expect, when income is missing: the Forecast screen opens with the
   "Your income" sheet already open. Close the sheet.
8. Back on Personal, if the card now asks for spending instead, tap it. Expect: the add-expense
   entry opens (kind expense). Add one small expense and come back.
9. Open the Forecast screen again. Expect a title "Forecast", "Today's target" (once data is
   enough), the "How is this worked out?" link, a Goals section ("Goals", "Add a goal") and an
   income section ("Income", "Add income").
10. Income shape: tap "Add income". Expect "How do you get paid?" with five shapes: Monthly
    salary, Every few months, Rent I receive, Daily wages, Business, it varies. Pick "Monthly
    salary", name it "Test pay", amount 50000, a next payment date, then "Save income".
    Expect the sheet to close and the income to be listed. Open another shape and check the
    fields change (e.g. "Days you work" for Daily wages, "Lease ends" for Rent).
11. Goals: tap "Add a goal", pick the "Vacation" quick pick, amount 30000, a date 6 months ahead.
    Expect the live line "... a month, about ... a day", then "Add goal". The goal shows a
    status: On track, Tight or Short. Open it: "The maths" and "Ways to close the gap" show for
    Tight or Short.
12. Go back to Personal. Expect the card to read "Today's target ..." plus a goal status.
13. Layout: text cut off, a card taller than the screen, the card overlapping the hero, anything
    that differs from the other cards on this tab.

## Report
In `findings.json` use `screen` names "Profile", "Personal", "Forecast". Mark each step you could
not do with the reason (guest wall, switch missing, no data).
