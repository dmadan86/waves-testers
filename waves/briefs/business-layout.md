# Brief (Waves): Business hero, Complaints and Clients layout

Read AGENT_BRIEF.md and waves/brief.md first: tools, rules and report files all apply.
Only the mission changes: this is a layout and consistency check, and every step works for a
signed-in test user (see waves/brief.md, "How to get in").

Needs: `REF=main`. Sign in with your test account first.

1. On Home, create a new group and choose Business ("For work?" in the new group form, or
   "Create a new business"). Name it "Test Business". Create it. Expect to land on the Business
   home (overview) with its hero at the top.
2. The hero: expect a compact hero in the same blue dashboard style as Home, one figure block,
   no duplicated total, small icons, a divider before the actions. Check the top under the status
   bar, the edges, and the tab bar at the bottom. Compare it with the Personal or Home tab if you
   can reach them.
3. Open More (every action), find "Complaints" and open it. Expect the title "Complaints", tabs
   "Open", "Escalated", "Resolved" with counts, the empty state "No complaints yet", a
   "New complaint" action. Check that the title style, spacing and back arrow are the same as on
   the other Business screens.
4. Tap "New complaint". Expect "Client" with "Choose client" and "Search clients", the title field
   "What is the complaint?", "Details (optional)". Fill and save one complaint. Expect it under
   Open.
5. Open "Clients" (also "Clients & enquiries"). Expect the title "Clients", a search box "Search
   clients", the stats Total, Active, Follow-up, Inactive, a "New inquiry" action and the
   subtitle "Track your clients, invoices & payments". Add one client or inquiry and check the list.
6. Compare the three screens (hero, Complaints, Clients): same header height, same title weight,
   same card radius and spacing, same gap above the list. Report each place where one differs.
7. Pull down on each screen to refresh. Expect no gap and no endless spinner. Rotate if
   your device allows: nothing cut off.
8. Large text (if your persona uses it): chips and stats wrap or scroll, none overlap.

## Report
Screens: "Business home", "Complaints", "New complaint", "Clients". Use "cosmetic" for spacing
and style drift, "minor" or higher for cut-off or overlapping text.
