# Corrected Dart names over legacy SQL names

Dart identifiers use corrected spellings (`PlannedCigarette`, `plannedTime`, `timestamp`) while SQL table and column names keep the legacy misspellings (`planed_cigarrete`, `planed_time`, `timestampt`), mapped with Drift's `.named()`. Renaming the SQL names would cost a table-rebuild migration and break older backups for no user-visible gain.

The exception is the stored status enum values: Drift `textEnum` persists the Dart name, so `planed` → `scheduled` and `missed` → `skipped` are migrated in schema v7 to keep code and UI language aligned.
