import 'dart:io';

import 'package:mudawanat_aleibadat/src/core/utils/print.dart';
import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
import 'package:sqflite/sqflite.dart';

/// Data source for daily deeds SQLite database operations
/// 
/// This handles low-level database operations and is used by the repository
class DailyDeedsDataSource {
  static const String dbName = 'daily_deeds.db';
  static const String tableName = 'daily_deeds';

  /// 1 => initial database
  /// 2 => add lastUpdated column
  static const int dbVersion = 3;

  Database? _database;

  Future<Database> get database async {
    _database ??= await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    late final String path;
    if (Platform.isWindows) {
      final dbPath = (await getApplicationSupportDirectory()).path;
      path = join(dbPath, dbName);
    } else {
      final dbPath = await getDatabasesPath();
      path = join(dbPath, dbName);
    }

    return openDatabase(
      path,
      version: dbVersion,
      onCreate: _onCreate,
      onUpgrade: _onUpgrade,
      onDowngrade: _onDowngrade,
    );
  }

  Future<void> _onCreate(Database db, int version) async {
    appPrint("Creating $tableName Database");
    await db.execute('''
          CREATE TABLE $tableName (
            date INTEGER PRIMARY KEY,
            lastUpdated INTEGER,
            fasting INTEGER,
            
            -- additional
            fajrPre INTEGER,
            dhuhrPre INTEGER,
            dhuhrAfter INTEGER,
            asrPre INTEGER,
            maghribPre INTEGER,
            maghribAfter INTEGER,
            ishaaPre INTEGER,
            ishaaAfter INTEGER,
            doha INTEGER,
            nightPrayer INTEGER,
            
            -- obligatory
            fajr INTEGER,
            dhuhr INTEGER,
            asr INTEGER,
            maghrib INTEGER,
            ishaa INTEGER,
            
            -- awrad
            quran INTEGER,
            azkar INTEGER
          )
        ''');
  }

  Future<void> _onUpgrade(
    Database db,
    int oldVersion,
    int newVersion,
  ) async {
    ///
    if (oldVersion < 2) {
      await db.execute('''
      ALTER TABLE $tableName
      ADD COLUMN lastUpdated INTEGER DEFAULT 0;
      ''');
      await db.execute('''
      UPDATE $tableName
      SET lastUpdated = date;
      ''');
    }

    ///
    if (oldVersion < 3) {
      await db.execute('''
      UPDATE $tableName
      SET azkar = azkar * 5;
      ''');
    }
  }

  Future<void> _onDowngrade(
    Database db,
    int oldVersion,
    int newVersion,
  ) async {}

  Future<void> close() async {
    final db = await database;
    await db.close();
  }
}

