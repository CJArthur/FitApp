import 'dart:io';
import 'dart:typed_data';

import 'package:fitapp/data/dao/profile_dao.dart';
import 'package:fitapp/data/database.dart';
import 'package:fitapp/data/models/user_profile.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as path;
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

void main() {
  test('Фото хранится отдельно от данных профиля после миграции', () async {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
    final directory = await Directory.systemTemp.createTemp('profile_photo_');
    final databasePath = path.join(directory.path, 'workouts.db');
    await databaseFactory.setDatabasesPath(directory.path);
    addTearDown(() async {
      await (await AppDatabase.instance.database).close();
      await directory.delete(recursive: true);
    });

    // В версии 2 таблица профиля уже существовала, а таблицы фото ещё не было.
    final oldDatabase = await openDatabase(
      databasePath,
      version: 2,
      onCreate: (db, _) async {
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
      },
    );
    await oldDatabase.insert(
      'profile',
      const UserProfile(firstName: 'Анна').toMap(),
    );
    await oldDatabase.close();

    final dao = ProfileDao();
    expect(await dao.getPhoto(), isNull);
    await dao.savePhoto(Uint8List.fromList([1, 2, 3]));
    expect((await dao.getProfile()).firstName, 'Анна');

    await dao.save(const UserProfile(firstName: 'Мария'));
    expect(await dao.getPhoto(), [1, 2, 3]);
    await dao.savePhoto(Uint8List.fromList([4, 5, 6]));

    await (await AppDatabase.instance.database).close();
    final reopened = await openDatabase(databasePath, version: 3);
    addTearDown(reopened.close);
    final rows = await reopened.query('profile_photo');
    expect(rows.single['photo'], [4, 5, 6]);
    expect((await reopened.query('profile')).single['first_name'], 'Мария');
  });
}
