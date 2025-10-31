import 'package:mudawanat_aleibadat/src/core/utils/result.dart';
import 'package:mudawanat_aleibadat/src/features/daily_deeds/domain/repositories/i_daily_deeds_repository.dart';

/// Use case to get statistics about daily deeds
class GetStatistics {
  final IDailyDeedsRepository repository;

  GetStatistics(this.repository);

  /// Get total count of days
  Future<Result<int>> getDaysCount() {
    return repository.daysCount();
  }

  /// Sum values in a column
  Future<Result<int>> sumColumn(String columnName) {
    return repository.sumColumn(columnName);
  }

  /// Count non-zero values in a column
  Future<Result<int>> countNonZeroValues(String columnName) {
    return repository.countNonZeroValues(columnName);
  }

  /// Get map of dates to summed column values
  Future<Result<Map<DateTime, int>>> getMapDateColumn(
    List<String> columnNames, [
    int? days,
  ]) {
    return repository.getMapDateColumn(columnNames, days);
  }
}

