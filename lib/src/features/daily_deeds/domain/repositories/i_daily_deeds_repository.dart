import 'package:mudawanat_aleibadat/src/core/utils/result.dart';
import 'package:mudawanat_aleibadat/src/features/daily_deeds/data/models/daily_deeds.dart';

/// Repository interface for daily deeds operations
/// 
/// This abstracts the data source implementation, making it testable
/// and allowing for different implementations (SQLite, Hive, etc.)
abstract class IDailyDeedsRepository {
  /// Insert or replace a single daily deeds record
  Future<Result<void>> insertDailyDeeds(DailyDeeds dailyDeeds);

  /// Delete daily deeds for a specific date
  Future<Result<void>> deleteDailyDeeds(DateTime date);

  /// Insert or replace multiple daily deeds records
  Future<Result<void>> insertList(List<DailyDeeds> list);

  /// Get all daily deeds
  Future<Result<List<DailyDeeds>>> getAllDailyDeeds();

  /// Get all daily deeds sorted by date ascending
  Future<Result<List<DailyDeeds>>> getAllDailyDeedsSortedByDate();

  /// Get daily deeds within a date range
  Future<Result<List<DailyDeeds>>> getDailyDeedsByDateRange(
    DateTime startDate,
    DateTime endDate,
  );

  /// Delete all daily deeds
  Future<Result<void>> deleteAllDailyDeeds();

  /// Get daily deeds for a specific date
  Future<Result<DailyDeeds?>> getDailyDeedsByDate(DateTime date);

  /// Get the last added date in the database
  Future<Result<DateTime?>> getLastAddedDate();

  /// Add missing days between last added date and today
  Future<Result<void>> addMissingDays();

  /// Sum values in a specific column
  Future<Result<int>> sumColumn(String columnName);

  /// Count non-zero values in a specific column
  Future<Result<int>> countNonZeroValues(String columnName);

  /// Get total count of days in database
  Future<Result<int>> daysCount();

  /// Get a map of dates to summed column values
  /// 
  /// [columnNames] - List of column names to sum
  /// [days] - Optional limit to last N days
  Future<Result<Map<DateTime, int>>> getMapDateColumn(
    List<String> columnNames, [
    int? days,
  ]);
}

