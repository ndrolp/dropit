import 'package:dropit/database/database.dart';
import 'package:dropit/domain/clock.dart';
import 'package:dropit/domain/smoking_tracker_provider.dart';
import 'package:dropit/domain/today_snapshot.dart';
import 'package:dropit/domain/watch_database.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Today, opened with [SmokingTracker.startDay] and kept current.
final todaySnapshotProvider = StreamProvider<TodaySnapshot>((ref) async* {
  final db = ref.watch(databaseProvider);
  await ref.read(smokingTrackerProvider).startDay();
  yield* watchDatabase(
    db,
    () => loadTodaySnapshot(db, ref.read(clockProvider)()),
  );
});

/// Pending confirmations from earlier days, newest first.
final pendingConfirmationsProvider = StreamProvider<List<PlannedCigaretteData>>(
  (ref) {
    final db = ref.watch(databaseProvider);
    return watchDatabase(db, db.plannedCigaretteDao.getPendingConfirmations);
  },
);
