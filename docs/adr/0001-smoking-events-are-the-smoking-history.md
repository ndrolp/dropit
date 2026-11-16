# Smoking events are the single history of smoking

Every cigarette the user smokes — planned or unplanned — produces a Smoking event; a planned one links to its Planned cigarette via `plannedCigaretteId`, and "planned" is derived from that link. A Planned cigarette's status is plan bookkeeping only. We chose this over keeping planned smokes only as `actualTime` on the Planned cigarette because the adaptive scheduler, Savings and Smoke-free since all need one timeline of real smoking, and merging two tables at every reader is where the inconsistencies came from.

## Consequences

- All Resolutions go through one module, which writes the Smoking event and the status change in one transaction.
- Schema v7 backfills Smoking events for previously smoked Planned cigarettes, timed at `actualTime ?? plannedTime`.
