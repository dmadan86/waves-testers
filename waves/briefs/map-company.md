# Map every Business screen, as owner and as employee

Three phones, already signed in through `waves/dev.sh <a|b|c>`:
- **a: Ben**, OWNER of the business "Sync Co".
- **b: Anna**, EMPLOYEE of "Sync Co".
- **c: Malik**, EMPLOYEE of "Sync Co".

Switch each phone to "Sync Co" (space switcher). The goal is a full screen map of the Business space for both roles, not a sync test.

## On a (owner)
1. Open every tab: Home, Team, Payments, Vendors, More. Take one screenshot of each.
2. Open every row under More and every header or settings entry: Calendar, Departments, Statements & export, Files, Business details, Budgets & sites, Storage, Clients, Follow-ups, Complaints, Estimates & Bills, Pending, Business settings, Import, and anything else listed.
3. Inside each list, open its **Add** form and one **existing item's detail/edit** screen. Fill one test entry where it's harmless (a vendor "Map Vendor", a client "Map Client", a follow-up, an estimate, a complaint), and Save so the detail screen exists.
4. Team: open Anna's and Malik's employee pages, Pay wages (now enabled), Advances, and the Attendance tab. Attendance is a known bug (taps may not respond); try once, note it, and move on.
5. Look at the archive, leave and delete menus, but don't tap them.

## On b and c (employees)
6. Map what an employee sees: every tab, every More row, every Add form they're offered. Note anything they're shown but can't use, and anything that looks like owner-only data.
7. On c only: check that Malik can't see Anna's wages, advances or private entries.

## Expect
- Every screen opens without a crash, a blank page or "Document not found".
- Owner-only screens are hidden or read-only for employees.
- Text isn't cut off and buttons aren't hidden behind the bottom bar.

## Report
Screenshots are named `a-NN.png`, `b-NN.png`, `c-NN.png`. In `results/sync/report.md`:
- one table per role (Screen | Shots | Path);
- a "Not opened" list with the reason for each;
- then findings, ranked major/minor/cosmetic, with shot numbers and steps.

Stay within about 120 screenshots in total.
