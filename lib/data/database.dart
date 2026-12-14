import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class AppDatabase {
  AppDatabase._internal();
  static final AppDatabase instance = AppDatabase._internal();

  // Храним Future открытия: оба контроллера при старте ждут одно подключение,
  // даже если одновременно впервые обратились к базе.
  Future<Database>? _db;

  // Версия миграции бд
  static const _currentVersion = 4;

  // Геттер который возвращает бд. если null откроет, если нет то просто бд вернет
  Future<Database> get database => _db ??= _open();

  Future<void> _createProfileTable(Database db) async {
    await db.execute('''
      CREATE TABLE profile (
        id INTEGER PRIMARY KEY CHECK (id = 1),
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
  }

  Future<void> _createProfilePhotoTable(Database db) async {
    await db.execute('''
      CREATE TABLE IF NOT EXISTS profile_photo (
        id INTEGER PRIMARY KEY CHECK (id = 1),
        photo BLOB NOT NULL
      )
    ''');
  }

  Future<Database> _open() async {
    final dbPath =
        await getDatabasesPath(); // системный путь для хранения БД на телефоне
    final path = join(dbPath, 'workouts.db'); // склейка путей

    return openDatabase(
      path,
      version: _currentVersion,
      onCreate: (db, version) async {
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
        await _createProfileTable(db);
        await _createProfilePhotoTable(db);
      },

      onUpgrade: (db, oldVersion, newVersion) async {
        for (var v = oldVersion + 1; v <= newVersion; v++) {
          switch (v) {
            case 1:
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
              break;
            case 2:
              // Для уже установленного приложения добавляем только профиль.
              // Таблица тренировок и её записи остаются на месте.
              await _createProfileTable(db);
              break;
            case 4:
              // В разных ветках схема версии 3 различалась. Проверяем, что
              // таблица фото есть, в том числе при обновлении с версии 3.
              await _createProfilePhotoTable(db);
              break;
          }
        }
      },
    );
  }
}
