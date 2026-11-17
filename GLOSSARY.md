# Dropit

A smoking-cessation app: the user follows a tapering Daily plan of Planned cigarettes, records what they actually smoke, and watches savings and health recovery accumulate.

## Plan

**Daily plan**:
The set of Planned cigarettes for one calendar day, with a target count that tapers over time: each day's target is the previous Daily plan's target minus a step, held (never raised) when the user went over target.
_Avoid_: Schedule, day plan

**Planned cigarette**:
One cigarette the Daily plan allows at a specific time; plan bookkeeping, not evidence of smoking.
_Avoid_: Planed cigarrete, slot, cigar

**Advice**:
A short tip attached to a Planned cigarette suggesting how to get through or delay it; at most one per Planned cigarette.
_Avoid_: Note, phrase (Notes belong to Smoking events)

**Smoking window**:
The part of one calendar day, from the user's first cigarette time to their last, in which Planned cigarettes are placed; it never crosses midnight.
_Avoid_: Day range, active hours

**Recovery allowance**:
The few Planned cigarettes added to a zero-target Daily plan after the user smokes on it, to ease them back; the day's target stays zero.
_Avoid_: Recovery target

**Scheduled**:
A Planned cigarette still ahead of the user today, not yet smoked or skipped.
_Avoid_: Planed, pending (reserved for Pending confirmation)

**Skipped**:
A Planned cigarette the user chose not to smoke.
_Avoid_: Missed

**Pending confirmation**:
A Planned cigarette from a past day the user never resolved, awaiting "smoked" or "skipped".

**Resolution**:
Turning a Scheduled cigarette or Pending confirmation into Smoked or Skipped, or Delaying/rescheduling a Scheduled one; Smoked and Skipped are final.

**Delay**:
Moving a Planned cigarette N minutes later, counted from now or its planned time, whichever is later.
_Avoid_: Postpone, snooze

**Next cigarette**:
The pending Planned cigarette nearest in time to now; the point the plan timeline centres on.
_Avoid_: Nearest cigarette

## Smoking

**Smoking event**:
The record that the user actually smoked a cigarette at a given time; the single history of real smoking, whether planned or unplanned.
_Avoid_: Smoke, register

**Unplanned smoke**:
A Smoking event with no Planned cigarette behind it.
_Avoid_: Extra, extras

**Craving**:
A recorded urge to smoke, with an intensity and a Trigger, that did not necessarily lead to smoking.

**Trigger**:
A situation from a fixed shared catalogue (stress, coffee, after a meal…) that the user names as the cause of a Smoking event or Craving.

## Progress

**Baseline**:
The user's cigarettes per day before starting, from their profile.

**Savings**:
Money not spent compared to Baseline: for each finished, fully resolved day with a Daily plan, Baseline minus that day's Smoking events (never below zero), times the price per cigarette.
_Avoid_: Saved money from skipped cigarettes

**Smoke-free since**:
The time of the most recent Smoking event, counted only once the user is on a zero-target Daily plan; health milestones are measured from it, so a relapse resets them.
_Avoid_: Quit date, target date

**Smoke-free day**:
A fully resolved day with zero Smoking events; the unit of streaks and achievements.
_Avoid_: Clean day
