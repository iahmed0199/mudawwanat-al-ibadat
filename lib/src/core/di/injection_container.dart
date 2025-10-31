import 'package:get_it/get_it.dart';
import 'package:mudawanat_aleibadat/src/core/repos/i_local_storage_repo.dart';
import 'package:mudawanat_aleibadat/src/core/repos/local_storage_repo.dart';
import 'package:mudawanat_aleibadat/src/features/daily_deeds/data/data_source/daily_deeds_data_source.dart';
import 'package:mudawanat_aleibadat/src/features/daily_deeds/data/repositories/daily_deeds_repository.dart';
import 'package:mudawanat_aleibadat/src/features/daily_deeds/domain/repositories/i_daily_deeds_repository.dart';
import 'package:mudawanat_aleibadat/src/features/daily_deeds/domain/usecases/add_missing_days.dart';
import 'package:mudawanat_aleibadat/src/features/daily_deeds/domain/usecases/get_daily_deeds_by_date.dart';
import 'package:mudawanat_aleibadat/src/features/daily_deeds/domain/usecases/get_daily_deeds_by_date_range.dart';
import 'package:mudawanat_aleibadat/src/features/daily_deeds/domain/usecases/get_statistics.dart';
import 'package:mudawanat_aleibadat/src/features/daily_deeds/domain/usecases/insert_daily_deeds.dart';

/// Global service locator instance
final GetIt sl = GetIt.instance;

/// Initialize dependency injection container
/// 
/// Registers all dependencies needed by the application.
/// Call this during app initialization in [initServices].
Future<void> initDependencyInjection() async {
  // Register LocalStorageRepo as singleton
  sl.registerLazySingleton<ILocalStorageRepo>(
    () => LocalStorageRepo(),
  );

  // Initialize LocalStorageRepo
  final localStorageRepo = sl<ILocalStorageRepo>();
  final initResult = await localStorageRepo.init();
  if (initResult.isFailure) {
    throw Exception('Failed to initialize LocalStorageRepo: ${initResult.failureOrNull}');
  }

  // Register DailyDeedsDataSource as singleton
  sl.registerLazySingleton<DailyDeedsDataSource>(
    () => DailyDeedsDataSource(),
  );

  // Register DailyDeedsRepository as singleton
  sl.registerLazySingleton<IDailyDeedsRepository>(
    () => DailyDeedsRepository(sl<DailyDeedsDataSource>()),
  );

  // Register use cases as singletons
  sl.registerLazySingleton<GetDailyDeedsByDate>(
    () => GetDailyDeedsByDate(sl<IDailyDeedsRepository>()),
  );

  sl.registerLazySingleton<GetDailyDeedsByDateRange>(
    () => GetDailyDeedsByDateRange(sl<IDailyDeedsRepository>()),
  );

  sl.registerLazySingleton<InsertDailyDeeds>(
    () => InsertDailyDeeds(sl<IDailyDeedsRepository>()),
  );

  sl.registerLazySingleton<AddMissingDays>(
    () => AddMissingDays(sl<IDailyDeedsRepository>()),
  );

  sl.registerLazySingleton<GetStatistics>(
    () => GetStatistics(sl<IDailyDeedsRepository>()),
  );
}


