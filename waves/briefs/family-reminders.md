# Brief (Waves): Family reminders

Read AGENT_BRIEF.md and waves/brief.md first: tools, rules and report files all apply.
Only the mission changes: follow the steps below and check each "Expect".

Needs: `REF=main`; the build must show the "Reminders preview" switch (waves/android.sh and
waves/ios.sh patch that in). A Family space needs an account with a verified phone number, so
a guest cannot create one (part A only). Part B needs a signed-in test account with a verified
phone (see waves/README.md). Alone in the space you can only assign a reminder to "You", which
is enough for every step below.

## A. Switch and guest limit (a guest can do this)
1. Profile, scroll the settings list. Expect a row "Reminders preview" ("Family reminders on
   this phone"). Open it, turn on "Show Family reminders", go back and open it again: still on.
2. Home, create a new space and pick Family. Expect, as a guest, a message that a verified phone
   number is needed (not a crash and not a half-created group). Note the exact wording. Write
   "B blocked: guest" in report.md and stop.

## B. The flow (signed-in test account with a verified phone)
3. Open (or create) a Family space. Expect, on its home, a card "Reminders" with the line
   "Medicine, school, trips and more". If it is missing, check the switch from step 1 first.
4. Tap it. Expect the screen "Reminders" with sections Today, Upcoming, Done and the empty
   lines "Nothing due today", "Nothing coming up", "Nothing done yet", plus an "Add" button.
5. Tap "Add". Expect "New reminder": "What to remember", "Type" (Medicine, School, Exam, Trip,
   Bill, Other), "When" with Date and Time, "Repeat" (Once, Daily, Weekly, Monthly), "Note
   (optional)", "Who should remember?" ("Pick anyone, including you") and "Save reminder".
6. Tap "Save reminder" with nothing filled. Expect "Add what to remember". Fill the title
   "Give grandma her tablet", type Medicine, a time 5 minutes from now, repeat Once. Save again
   without picking a person. Expect "Pick at least one person".
7. Pick "You" and save. Expect to land on the list with the reminder under Today, and a status
   pill "Pending".
8. Open the reminder. Expect the buttons "Accept", "Decline" and "Mark done". Tap "Accept":
   the pill becomes "Accepted". Leave and reopen the list: it must still say Accepted.
9. Tap "Mark done". Expect the reminder moves to Done with the pill "Done". Check that Today
   and Upcoming no longer show it.
10. Add a second reminder with Repeat "Weekly" and pick weekdays ("On these days"). Expect the
    weekday chips Sun to Sat. Save and check the Upcoming section.
11. Wait for the time of the first reminder if a notification is possible on this device and
    note whether one arrives ("Reminder"). Do not fail the run if none does.
12. Layout: pills cut off, status text overlapping the title, the form hidden by the keyboard.

## Report
Screens: "Profile", "Family home", "Reminders", "New reminder". Quote the status pill text.
