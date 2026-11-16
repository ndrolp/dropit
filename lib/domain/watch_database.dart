import 'package:dropit/database/database.dart';

/// Emits [load] now and again after every write to [db], so screens built on
/// it stay current whoever writes: a page, a notification action, startDay.
Stream<T> watchDatabase<T>(AppDatabase db, Future<T> Function() load) async* {
  yield await load();
  await for (final _ in db.tableUpdates()) {
    yield await load();
  }
}
