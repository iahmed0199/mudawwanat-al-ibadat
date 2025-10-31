import 'package:mudawanat_aleibadat/src/core/utils/result.dart';
import 'package:mudawanat_aleibadat/src/features/daily_deeds/domain/repositories/i_daily_deeds_repository.dart';

/// Use case to add missing days between last added date and today
class AddMissingDays {
  final IDailyDeedsRepository repository;

  AddMissingDays(this.repository);

  Future<Result<void>> call() {
    return repository.addMissingDays();
  }
}

