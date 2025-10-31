import 'package:mudawanat_aleibadat/src/core/utils/result.dart';
import 'package:mudawanat_aleibadat/src/features/daily_deeds/data/models/daily_deeds.dart';
import 'package:mudawanat_aleibadat/src/features/daily_deeds/domain/repositories/i_daily_deeds_repository.dart';

/// Use case to get daily deeds for a specific date
class GetDailyDeedsByDate {
  final IDailyDeedsRepository repository;

  GetDailyDeedsByDate(this.repository);

  Future<Result<DailyDeeds?>> call(DateTime date) {
    return repository.getDailyDeedsByDate(date);
  }
}

