# Brief (Waves): Family spaces without Couple

Read AGENT_BRIEF.md and waves/brief.md first: tools, rules and report files all apply.
Only the mission changes: follow the steps below and check each "Expect".

Needs: `REF=feat/retire-couple` (open pull request; on main the Couple space still exists, so
step 2 correctly fails there). Creating a Family space needs a verified phone number, so a guest
can look at the pickers (part A) but not finish creating one. Part B needs a signed-in test
account with a verified phone (see waves/README.md).

## A. Pickers (a guest can do this)
1. First run, or Home: find every place a kind of space can be picked: the onboarding question
   "What brings you to Waves?" (if you still see it), "New space" ("Trip . Home . Family"), the
   new group form and the space switcher.
2. Expect: the words "Couple", "Couple space" and a heart icon for a kind of space appear
   NOWHERE. "Family" is offered. Any "Couple" on a screen is a finding with its screen.
3. Open the new group form, pick Family. Expect a people step "Who is in your family?" asking for
   phone numbers (not names), with an add button. Add one number in the test format your persona
   gives, then add a second and a third. Expect no limit of two ("A couple is two people ..."
   must not show).
4. Tap create as a guest. Expect a clear message that a verified number is needed, no
   half-created group left on Home. Write "B blocked: guest" if so.

## B. Family of 2, 3 and more (signed-in test account with a verified phone)
5. Create "Test family" as Family with one other number (2 people in all). Expect it to create,
   land on the Family home and show an invite pending for that number.
6. Open Members from the space. Expect the pending invite to be listed and cancellable
   ("Cancel invite"). Invite two more numbers: expect all accepted, no "too many" refusal below
   a sensible limit.
7. Add an expense in the space. Expect the split defaults to everyone (no money question).
8. Switch spaces with the switcher: Family shows its own name or "Family", not "Couple space".
9. Layout: the people step with several numbers (list not cut, keyboard not covering "Create").

## Report
Screens: "New space", "New group", "Family people", "Members", "Space switcher".
