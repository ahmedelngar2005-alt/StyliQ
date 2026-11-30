import '../../../core/database/app_database.dart';
import '../../../core/database/db_schema.dart';
import '../models/app_notification.dart';

/// SQLite-backed repository for [AppNotification] records.
class NotificationsRepository {
  NotificationsRepository({AppDatabase? database})
      : _db = database ?? AppDatabase.instance;

  final AppDatabase _db;

  Future<List<AppNotification>> getNotifications() async {
    await _db.init();
    final rows = await _db.db.query(
      DbSchema.notifications,
      orderBy: 'id ASC',
    );
    return rows.map(AppNotification.fromMap).toList(growable: false);
  }

  Future<void> markAllAsRead() async {
    await _db.init();
    await _db.db.update(
      DbSchema.notifications,
      {'is_read': 1},
    );
  }

  Future<void> markAsRead(int id) async {
    await _db.init();
    await _db.db.update(
      DbSchema.notifications,
      {'is_read': 1},
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}
