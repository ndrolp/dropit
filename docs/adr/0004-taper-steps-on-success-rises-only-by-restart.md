# The taper steps down on success and rises only through a Plan restart

The Daily plan target steps down only after a run of On-target days (how many depends on the Taper pace) and otherwise holds. The app never raises a target on its own: the only way up is a Plan restart the user chooses, which starts a fresh taper from their recent actual smoking. We rejected dropping the target every day, because a heavy smoker reached zero in one to three weeks whatever happened, and a bad day was followed by a harder target. We also rejected raising the target automatically after relapses, because a plan that loosens itself whenever the user smokes more teaches them that smoking more pays off. Leaving the decision to raise the target with the user keeps the plan honest without trapping them on a zero-target plan they can no longer follow.

## Consequences

- A user who lapses repeatedly stays on their current target until they choose a Plan restart, so the app has to suggest one (after 3 or more lapse days in the last 7 on a zero-target plan) rather than wait for them to find it.
- Counting On-target days requires fully resolved days, so unresolved Pending confirmations pause progress. Recording reliably now directly affects how fast the plan moves.
- Changing the Goal never raises the target either: switching from Quit to a higher Reduce Goal holds at the current target.
