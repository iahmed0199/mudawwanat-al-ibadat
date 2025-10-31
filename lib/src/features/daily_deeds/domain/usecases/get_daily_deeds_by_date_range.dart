import 'package:mudawanat_aleibadat/src/core/utils/result.dart';
import 'package:mudawanat_aleibadat/src/features/daily_deeds/data/models/daily_deeds.dart';
import 'package:mudawanat_aleibadat/src/features/daily_deeds/domain/repositories/i_daily_deeds_repository.dart';

/// Use case to get daily deeds within a date range
class GetDailyDeedsByDateRange {
  final IDailyDeedsRepository repository;

  GetDailyDeedsByDateRange(this.repository);

  Future<Result<List<DailyDeeds>>> call({
    required DateTime startDate,
    required DateTime endDate,
  }) {
    return repository.getDailyDeedsByDateRange(startDate, endDate);
  }
}

