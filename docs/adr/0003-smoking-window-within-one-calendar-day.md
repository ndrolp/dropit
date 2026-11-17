# The Smoking window stays within one calendar day

The user sets a first and a last cigarette time, and the last must come after the first on the same calendar day, so a Smoking window like 20:00 → 04:00 is rejected. We chose this over supporting windows that cross midnight because a Daily plan is one calendar day, and that boundary decides when Scheduled cigarettes become Pending confirmations, which days count toward Savings, and what a Smoke-free day is. Letting the window cross midnight would mean moving all of those to a "user day" boundary.

## Consequences

- Night-shift users can't have Planned cigarettes after midnight; supporting them later means introducing a user-defined day start everywhere, not just in the scheduler.
