import 'dart:async';
import 'dart:convert';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:fitapp/data/database.dart';
import 'package:flutter/foundation.dart';

class WorkoutSync {
  bool _isSending = false;
  bool _sendRequested = false;
  Timer? _retry;

  void sendPending() {
    if (_isSending) {
      // Текущая отправка ещё идёт. После неё заглянем в очередь ещё раз.
      _sendRequested = true;
      return;
    }
    _retry?.cancel();
    _sendRequested = false;
    _isSending = true;
    unawaited(_sendPending());
  }

  Future<void> _sendPending() async {
    try {
      final db = await AppDatabase.instance.database;
      final auth = FirebaseAuth.instance;
      User? user;

      while (true) {
        // Берём самое старое задание, чтобы удаление не обогнало добавление.
        final rows = await db.query(
          'workout_sync_queue',
          orderBy: 'id ASC',
          limit: 1,
        );
        if (rows.isEmpty) return;

        // Обычно UID уже есть. При первом запуске Firebase выдаст его сам.
        user ??= auth.currentUser ?? (await auth.signInAnonymously()).user;
        if (user == null) {
          throw StateError('Firebase не вернул анонимного пользователя');
        }

        final change = rows.single;
        final workoutId = change['workout_id'];
        final document = FirebaseFirestore.instance.doc(
          'users/${user.uid}/workouts/$workoutId',
        );
        final payload = change['payload'] as String?;
        // У задания на удаление есть только ID тренировки.
        if (payload == null) {
          await document.delete();
        } else {
          await document.set(jsonDecode(payload) as Map<String, dynamic>);
        }

        // Удаляем задание только после успешной записи в Firestore.
        await db.delete(
          'workout_sync_queue',
          where: 'id = ?',
          whereArgs: [change['id']],
        );
      }
    } catch (error) {
      // Задание осталось в SQLite. Попробуем снова через 10 секунд.
      debugPrint('Синхронизация тренировок отложена: $error');
      _retry = Timer(const Duration(seconds: 10), sendPending);
    } finally {
      _isSending = false;
      if (_sendRequested) sendPending();
    }
  }
}
