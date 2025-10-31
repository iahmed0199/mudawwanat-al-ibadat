import 'package:mudawanat_aleibadat/src/core/extension/date_time.dart';
import 'package:mudawanat_aleibadat/src/core/errors/failures.dart';
import 'package:mudawanat_aleibadat/src/core/utils/print.dart';
import 'package:mudawanat_aleibadat/src/core/utils/result.dart';
import 'package:mudawanat_aleibadat/src/features/daily_deeds/data/data_source/daily_deeds_data_source.dart';
import 'package:mudawanat_aleibadat/src/features/daily_deeds/data/models/daily_deeds.dart';
import 'package:mudawanat_aleibadat/src/features/daily_deeds/domain/repositories/i_daily_deeds_repository.dart';
import 'package:sqflite/sqflite.dart';

/// Repository implementation for daily deeds operations
/// 
/// Uses DailyDeedsDataSource for database access and implements
/// IDailyDeedsRepository interface with Result pattern error handling
class DailyDeedsRepository implements IDailyDeedsRepository {
  final DailyDeedsDataSource _dataSource;

  DailyDeedsRepository(this._dataSource);

  @override
  Future<Result<void>> insertDailyDeeds(DailyDeeds dailyDeeds) async {
    try {
      final Database db = await _dataSource.database;
      await db.insert(
        DailyDeedsDataSource.tableName,
        dailyDeeds.toMap(),
        conflictAlgorithm: ConflictAlgorithm.replace,
      );
      return const Result.success(null);
    } catch (e, stackTrace) {
      return Result.failure(
        DatabaseFailure('Failed to insert daily deeds: $e', stackTrace),
      );
    }
  }

  @override
  Future<Result<void>> deleteDailyDeeds(DateTime date) async {
    try {
      final Database db = await _dataSource.database;
      await db.delete(
        DailyDeedsDataSource.tableName,
        where: "date = ?",
        whereArgs: [date.dateOnly.millisecondsSinceEpoch],
      );
      return const Result.success(null);
    } catch (e, stackTrace) {
      return Result.failure(
        DatabaseFailure('Failed to delete daily deeds: $e', stackTrace),
      );
    }
  }

  @override
  Future<Result<void>> insertList(List<DailyDeeds> list) async {
    try {
      final Database db = await _dataSource.database;
      final Batch batch = db.batch();

      for (final DailyDeeds dailyDeeds in list) {
        batch.insert(
          DailyDeedsDataSource.tableName,
          dailyDeeds.toMap(),
          conflictAlgorithm: ConflictAlgorithm.replace,
        );
      }

      await batch.commit(noResult: true);
      return const Result.success(null);
    } catch (e, stackTrace) {
      return Result.failure(
        DatabaseFailure('Failed to insert list of daily deeds: $e', stackTrace),
      );
    }
  }

  @override
  Future<Result<List<DailyDeeds>>> getAllDailyDeeds() async {
    try {
      final Database db = await _dataSource.database;
      final List<Map<String, dynamic>> maps = await db.query(
        DailyDeedsDataSource.tableName,
      );

      final deeds = List.generate(maps.length, (i) {
        return DailyDeeds.fromMap(maps[i]);
      });

      appPrint("getAllDailyDeeds  ${deeds.length}");
      return Result.success(deeds);
    } catch (e, stackTrace) {
      return Result.failure(
        DatabaseFailure('Failed to get all daily deeds: $e', stackTrace),
      );
    }
  }

  @override
  Future<Result<List<DailyDeeds>>> getAllDailyDeedsSortedByDate() async {
    try {
      final Database db = await _dataSource.database;
      final List<Map<String, dynamic>> maps = await db.query(
        DailyDeedsDataSource.tableName,
        orderBy: 'date ASC',
      );

      final deeds = List.generate(maps.length, (i) {
        return DailyDeeds.fromMap(maps[i]);
      });

      appPrint("getAllDailyDeedsSortedByDate  ${deeds.length}");
      return Result.success(deeds);
    } catch (e, stackTrace) {
      return Result.failure(
        DatabaseFailure('Failed to get all daily deeds sorted: $e', stackTrace),
      );
    }
  }

  @override
  Future<Result<List<DailyDeeds>>> getDailyDeedsByDateRange(
    DateTime startDate,
    DateTime endDate,
  ) async {
    try {
      final Database db = await _dataSource.database;
      final List<Map<String, dynamic>> maps = await db.query(
        DailyDeedsDataSource.tableName,
        where: 'date >= ? AND date <= ?',
        whereArgs: [
          startDate.dateOnly.millisecondsSinceEpoch,
          endDate.dateOnly.millisecondsSinceEpoch,
        ],
      );

      final deeds = List.generate(maps.length, (i) {
        return DailyDeeds.fromMap(maps[i]);
      });

      return Result.success(deeds);
    } catch (e, stackTrace) {
      return Result.failure(
        DatabaseFailure('Failed to get daily deeds by date range: $e', stackTrace),
      );
    }
  }

  @override
  Future<Result<void>> deleteAllDailyDeeds() async {
    try {
      final Database db = await _dataSource.database;
      await db.delete(DailyDeedsDataSource.tableName);
      return const Result.success(null);
    } catch (e, stackTrace) {
      return Result.failure(
        DatabaseFailure('Failed to delete all daily deeds: $e', stackTrace),
      );
    }
  }

  @override
  Future<Result<DailyDeeds?>> getDailyDeedsByDate(DateTime date) async {
    try {
      final Database db = await _dataSource.database;
      final List<Map<String, dynamic>> maps = await db.query(
        DailyDeedsDataSource.tableName,
        where: 'date = ?',
        whereArgs: [date.dateOnly.millisecondsSinceEpoch],
      );

      if (maps.isEmpty) {
        return const Result.success(null);
      }

      return Result.success(DailyDeeds.fromMap(maps.first));
    } catch (e, stackTrace) {
      return Result.failure(
        DatabaseFailure('Failed to get daily deeds by date: $e', stackTrace),
      );
    }
  }

  @override
  Future<Result<DateTime?>> getLastAddedDate() async {
    try {
      final Database db = await _dataSource.database;
      final maps = await db.rawQuery(
        'SELECT MAX(date) as maxDate FROM ${DailyDeedsDataSource.tableName}',
      );

      appPrint(maps);

      if (maps.isNotEmpty) {
        final maxDateMilliseconds = maps.first['maxDate'] as int?;
        if (maxDateMilliseconds == null) {
          return const Result.success(null);
        }
        return Result.success(
          DateTime.fromMillisecondsSinceEpoch(maxDateMilliseconds),
        );
      }

      return const Result.success(null);
    } catch (e, stackTrace) {
      return Result.failure(
        DatabaseFailure('Failed to get last added date: $e', stackTrace),
      );
    }
  }

  @override
  Future<Result<void>> addMissingDays() async {
    try {
      final lastAddedResult = await getLastAddedDate();
      if (lastAddedResult.isFailure) {
        return Result.failure(lastAddedResult.failureOrNull!);
      }

      final DateTime? dbLastAdded = lastAddedResult.dataOrNull;
      final List<DateTime> dates;

      if (dbLastAdded == null) {
        dates = [DateTime.now().dateOnly];
      } else {
        dates = _missingDays(dbLastAdded);
      }

      appPrint("LastDate: $dbLastAdded || Missing Days: ${dates.length}");
      appPrint("Missing Days:");
      for (final date in dates) {
        appPrint(date);
      }

      final insertResult = await insertList(
        dates.map((e) {
          return DailyDeeds.empty(date: e.dateOnly);
        }).toList(),
      );

      return insertResult;
    } catch (e, stackTrace) {
      return Result.failure(
        DatabaseFailure('Failed to add missing days: $e', stackTrace),
      );
    }
  }

  List<DateTime> _missingDays(DateTime lastAddedDate) {
    final DateTime currentDate = DateTime.now();

    if (lastAddedDate == currentDate) return [];

    final List<DateTime> missingDates = [];

    for (DateTime date = lastAddedDate.add(const Duration(days: 1));
        date.isBefore(currentDate);
        date = date.add(const Duration(days: 1))) {
      missingDates.add(date);
    }

    return missingDates;
  }

  @override
  Future<Result<int>> sumColumn(String columnName) async {
    try {
      final Database db = await _dataSource.database;
      final List<Map<String, dynamic>> result = await db.rawQuery('''
        SELECT SUM($columnName) as total FROM ${DailyDeedsDataSource.tableName}
      ''');

      final int total = result.first['total'] as int? ?? 0;
      return Result.success(total);
    } catch (e, stackTrace) {
      return Result.failure(
        DatabaseFailure('Failed to sum column: $e', stackTrace),
      );
    }
  }

  @override
  Future<Result<int>> countNonZeroValues(String columnName) async {
    try {
      final Database db = await _dataSource.database;
      final List<Map<String, dynamic>> result = await db.rawQuery('''
        SELECT COUNT($columnName) as count FROM ${DailyDeedsDataSource.tableName} WHERE $columnName != 0
      ''');

      final int count = Sqflite.firstIntValue(result) ?? 0;
      return Result.success(count);
    } catch (e, stackTrace) {
      return Result.failure(
        DatabaseFailure('Failed to count non-zero values: $e', stackTrace),
      );
    }
  }

  @override
  Future<Result<int>> daysCount() async {
    try {
      final Database db = await _dataSource.database;
      final List<Map<String, dynamic>> result = await db.rawQuery('''
        SELECT COUNT(*) as count FROM ${DailyDeedsDataSource.tableName}
      ''');

      final int count = Sqflite.firstIntValue(result) ?? 0;
      return Result.success(count);
    } catch (e, stackTrace) {
      return Result.failure(
        DatabaseFailure('Failed to get days count: $e', stackTrace),
      );
    }
  }

  @override
  Future<Result<Map<DateTime, int>>> getMapDateColumn(
    List<String> columnNames, [
    int? days,
  ]) async {
    try {
      final Database db = await _dataSource.database;
      final daysCondition = days != null
          ? """
(
  SELECT *
  FROM ${DailyDeedsDataSource.tableName}
  ORDER BY date DESC
  limit $days
) AS subquery
    """
          : DailyDeedsDataSource.tableName;
      final List<Map<String, dynamic>> rows = await db.rawQuery('''
        SELECT
          date,
          ${columnNames.map((col) => 'COALESCE(SUM($col), 0) AS $col').join(', ')}
        FROM $daysCondition
        GROUP BY date
        ORDER BY date
      ''');

      final Map<DateTime, int> result = {};

      for (final Map<String, dynamic> row in rows) {
        final DateTime date = DateTime.fromMillisecondsSinceEpoch(row['date'] as int);
        int sum = 0;

        for (final String columnName in columnNames) {
          sum += row[columnName] as int;
        }

        result[date] = sum;
      }

      return Result.success(result);
    } catch (e, stackTrace) {
      return Result.failure(
        DatabaseFailure('Failed to get map date column: $e', stackTrace),
      );
    }
  }
}

