import 'package:mudawanat_aleibadat/src/core/utils/result.dart';
import 'package:mudawanat_aleibadat/src/features/daily_deeds/data/models/daily_deeds.dart';
import 'package:mudawanat_aleibadat/src/features/daily_deeds/domain/repositories/i_daily_deeds_repository.dart';

/// Use case to insert or update daily deeds
class InsertDailyDeeds {
  final IDailyDeedsRepository repository;

  InsertDailyDeeds(this.repository);

  Future<Result<void>> call(DailyDeeds dailyDeeds) {
    return repository.insertDailyDeeds(dailyDeeds);
  }
}

