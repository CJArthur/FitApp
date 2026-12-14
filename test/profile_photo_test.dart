import 'dart:io';
import 'dart:typed_data';

import 'package:fitapp/data/dao/profile_dao.dart';
import 'package:fitapp/data/dao/workouts_dao.dart';
import 'package:fitapp/data/database.dart';
import 'package:fitapp/data/models/user_profile.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as path;
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

void main() {
  test('Миграция сохраняет профиль, тренировки и уже существующее фото', () async {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
    final directory = await Directory.systemTemp.createTemp('profile_photo_');
    final databasePath = path.join(directory.path, 'workouts.db');
    await databaseFactory.setDatabasesPath(directory.path);
    addTearDown(() async {
      await (await AppDatabase.instance.database).close();
      await directory.delete(recursive: true);
    });

    // Установленная база версии 2 уже может содержать таблицу фото.
    final oldDatabase = await openDatabase(
      databasePath,
      version: 2,
      onCreate: (db, _) async {
        await db.execute('''
          CREATE TABLE workouts (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            date TEXT NOT NULL,
            title TEXT NOT NULL,
            time TEXT NOT NULL,
            coach TEXT NOT NULL,
            duration_minutes INTEGER NOT NULL
          )
        ''');
        await db.execute('''
          CREATE TABLE profile (
            id INTEGER PRIMARY KEY,
            first_name TEXT NOT NULL,
            last_name TEXT NOT NULL,
            middle_name TEXT NOT NULL,
            birth_date TEXT NOT NULL,
            email TEXT NOT NULL,
            phone TEXT NOT NULL,
            height REAL,
            weight REAL,
            target_weight REAL
          )
        ''');
        await db.execute('''
          CREATE TABLE profile_photo (
            id INTEGER PRIMARY KEY CHECK (id = 1),
            photo BLOB NOT NULL
          )
        ''');
      },
    );
    await oldDatabase.insert(
      'profile',
      const UserProfile(firstName: 'Анна').toMap(),
    );
    await oldDatabase.insert('workouts', {
      'date': '2026-12-14',
      'title': 'Бег',
      'time': '10:00',
      'coach': '',
      'duration_minutes': 30,
    });
    await oldDatabase.insert('profile_photo', {
      'id': 1,
      'photo': Uint8List.fromList([1, 2, 3]),
    });
    await oldDatabase.close();

    final dao = ProfileDao();
    final workouts = await WorkoutsDao().getByDate('2026-12-14');
    expect(workouts.single.title, 'Бег');
    expect(await dao.getPhoto(), [1, 2, 3]);
    expect((await dao.getProfile()).firstName, 'Анна');

    await dao.save(const UserProfile(firstName: 'Мария'));
    expect(await dao.getPhoto(), [1, 2, 3]);
    await dao.savePhoto(Uint8List.fromList([4, 5, 6]));

    await (await AppDatabase.instance.database).close();
    final reopened = await openDatabase(databasePath);
    addTearDown(reopened.close);
    expect(await reopened.getVersion(), 4);
    final rows = await reopened.query('profile_photo');
    expect(rows.single['photo'], [4, 5, 6]);
    expect((await reopened.query('profile')).single['first_name'], 'Мария');
  });
}
