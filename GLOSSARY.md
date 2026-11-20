# Dropit

A smoking-cessation app: the user follows a tapering Daily plan of Planned cigarettes, records what they actually smoke, and watches savings and health recovery accumulate.

## Plan

**Goal**:
Where the user's taper is heading: either Quit (a zero target) or Reduce to N cigarettes per day; the Daily plan target never tapers below it.
_Avoid_: Target (a Daily plan's count), quit date, floor

**Daily plan**:
The set of Planned cigarettes for one calendar day, with a target count that tapers toward the Goal: the target steps down after enough On-target days in a row (see Taper pace), and otherwise holds; it never rises except through a Plan restart.
_Avoid_: Schedule, day plan

**Taper pace**:
How many On-target days in a row the user needs before the Daily plan target steps down: gentle, normal or fast.
_Avoid_: Speed, difficulty

**On-target day**:
A fully resolved day whose Smoking events are at or under that day's target; a day over target breaks the run; an unresolved day, or a day with no Daily plan, pauses it.
_Avoid_: Good day, success day

**Lapse day**:
A day on a zero-target Daily plan with at least one Smoking event.
_Avoid_: Relapse (reserved for losing Smoke-free since), slip

**Plan restart**:
A user-chosen fresh taper starting from the next Daily plan, with its target taken from their recent actual smoking; the only way a target ever rises.
_Avoid_: Reset, regenerate (the rest-of-day replan)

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

**Resisted**:
A Craving that passed without the user smoking.
_Avoid_: Resolved (reserved for Planned cigarettes), overcome

**Craving pause**:
A short guided breathing moment the user can start during a Craving, ending with whether it was Resisted.
_Avoid_: SOS, panic button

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

**Day at Goal**:
For a Reduce Goal, a fully resolved day whose Smoking events are at or under the Goal's N.
_Avoid_: Smoke-free day (zero only)

**Smoke-free day**:
A fully resolved day with zero Smoking events; the unit of streaks and achievements.
_Avoid_: Clean day
