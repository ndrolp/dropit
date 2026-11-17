import 'package:drift/drift.dart';

import "../tables/user_profile.dart";
import "../database.dart";

part "user_profile_dao.g.dart";

@DriftAccessor(tables: [UserProfile])
class UserProfileDao extends DatabaseAccessor<AppDatabase>
    with _$UserProfileDaoMixin {
  UserProfileDao(AppDatabase db) : super(db);

  Future<List<UserProfileData>> getAllUserProfiles() async {
    return await select(userProfile).get();
  }

  Future<void> insertUserProfile(
    UserProfileCompanion userProfileCompanion,
  ) async {
    await into(userProfile).insert(userProfileCompanion);
  }

  Future<void> updateUserProfile(UserProfileData userProfileData) async {
    await update(userProfile).replace(userProfileData);
  }

  /// Writes only the fields present in [changes] to profile [id].
  Future<void> writeUserProfile(int id, UserProfileCompanion changes) async {
    await (update(
      userProfile,
    )..where((tbl) => tbl.id.equals(id))).write(changes);
  }

  Future<void> deleteUserProfile(int id) async {
    await (delete(userProfile)..where((tbl) => tbl.id.equals(id))).go();
  }

  Future<UserProfileData?> getLastUserProfile() async {
    return await (select(userProfile)
          ..orderBy([(tbl) => OrderingTerm.desc(tbl.createdAt)])
          ..limit(1))
        .getSingleOrNull();
  }
}
