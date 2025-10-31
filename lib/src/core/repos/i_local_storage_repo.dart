import 'package:flutter/material.dart';
import 'package:mudawanat_aleibadat/src/core/utils/result.dart';
import 'package:mudawanat_aleibadat/src/features/daily_statistics/data/models/time_range.dart';

/// Interface for local storage operations
/// 
/// This abstracts the local storage implementation, making it testable
/// and allowing for different implementations (Hive, SharedPreferences, etc.)
abstract class ILocalStorageRepo {
  /// Initialize the local storage repository
  Future<Result<void>> init();

  ///* ******* App folder path ******* */
  Result<String?> get appFolderPath;
  Future<Result<void>> changeAppFolderPath({required String value});

  ///* ******* Desktop Window Size ******* */
  Result<Size?> get desktopWindowSize;
  Future<Result<void>> changeDesktopWindowSize(Size value);

  ///* ******* Themes ******* */
  Result<Brightness> getBrightness();
  Future<Result<void>> setBrightness(Brightness brightness);

  Result<bool> getUseMaterial3();
  Future<Result<void>> setUseMaterial3(bool useMaterial3);

  Result<bool> getUseOldTheme();
  Future<Result<void>> setUseOldTheme(bool useOldTheme);

  Result<Color> getColor();
  Future<Result<void>> setColor(Color color);

  ///* ******* App language ******* */
  Result<Locale?> getLocale();
  Future<Result<void>> changeLocale(Locale locale);

  ///* ******* Statistics time range ******* */
  Result<TimeRange> getStatisticsTimeRange();
  Future<Result<void>> changeStatisticsTimeRange(TimeRange timeRange);
}


