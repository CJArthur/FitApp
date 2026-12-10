import 'dart:convert';

import 'package:fitapp/data/database.dart';
import 'package:fitapp/data/models/workout.dart';

class WorkoutsDao {
  WorkoutsDao({this.onSyncQueued});

  final void Function()? onSyncQueued;
  final AppDatabase _db = AppDatabase.instance;

  Future<List<Workout>> getByDate(String date) async {
    final db = await _db.database;
    final rows = await db.query(
      'workouts',
      where: 'date = ?',
      whereArgs: [date],
      orderBy: 'time ASC',
    );
    return rows.map(Workout.fromMap).toList();
  }

  Future<int> insert(Workout workout) async {
    final db = await _db.database;
    final values = workout.toMap()..remove('id');
    // Тренировка и задание на отправку сохраняются вместе.
    final id = await db.transaction((transaction) async {
      final id = await transaction.insert('workouts', values);
      if (onSyncQueued != null) {
        await transaction.insert('workout_sync_queue', {
          'workout_id': id,
          'payload': jsonEncode(values),
        });
      }
      return id;
    });
    // Запускаем отправку после того, как SQLite сохранила обе записи.
    onSyncQueued?.call();
    return id;
  }

  Future<void> delete(int id) async {
    final db = await _db.database;
    final deleted = await db.transaction((transaction) async {
      final deleted = await transaction.delete(
        'workouts',
        where: 'id = ?',
        whereArgs: [id],
      );
      if (deleted > 0 && onSyncQueued != null) {
        // Для удаления в Firestore достаточно ID тренировки.
        await transaction.insert('workout_sync_queue', {'workout_id': id});
      }
      return deleted;
    });
    if (deleted > 0) onSyncQueued?.call();
  }
}
