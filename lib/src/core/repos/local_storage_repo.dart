import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:mudawanat_aleibadat/src/core/constants/constants.dart';
import 'package:mudawanat_aleibadat/src/core/errors/failures.dart';
import 'package:mudawanat_aleibadat/src/core/repos/i_local_storage_repo.dart';
import 'package:mudawanat_aleibadat/src/core/utils/print.dart';
import 'package:mudawanat_aleibadat/src/core/utils/result.dart';
import 'package:mudawanat_aleibadat/src/features/daily_statistics/data/models/time_range.dart';

class LocalStorageRepo implements ILocalStorageRepo {
  late final Box _box;

  @override
  Future<Result<void>> init() async {
    try {
      _box = await Hive.openBox(kHiveBoxName);
      return const Result.success(null);
    } catch (e, stackTrace) {
      return Result.failure(
        LocalStorageFailure(
          'Failed to initialize Hive box: $e',
          stackTrace,
        ),
      );
    }
  }

  ///* ******* App folder path ******* */
  static const String appFolderPathKey = "appFolderPath";
  
  @override
  Result<String?> get appFolderPath {
    try {
      return Result.success(_box.get(appFolderPathKey) as String?);
    } catch (e, stackTrace) {
      return Result.failure(
        LocalStorageFailure('Failed to get app folder path: $e', stackTrace),
      );
    }
  }

  @override
  Future<Result<void>> changeAppFolderPath({required String value}) async {
    try {
      await _box.put(appFolderPathKey, value);
      return const Result.success(null);
    } catch (e, stackTrace) {
      return Result.failure(
        LocalStorageFailure('Failed to change app folder path: $e', stackTrace),
      );
    }
  }

  ///* ******* desktop Window Size ******* */
  static const String desktopWindowSizeKey = "desktopWindowSize";
  
  @override
  Result<Size?> get desktopWindowSize {
    try {
      final data =
          jsonDecode(_box.get(desktopWindowSizeKey) as String? ?? "{}") as Map<String, dynamic>;

      final double width = (data['width'] as num).toDouble();
      final double height = (data['height'] as num).toDouble();

      return Result.success(Size(width, height));
    } catch (e, stackTrace) {
      // Try to set default and return it
      try {
        final screenSize = {
          'width': 400.0,
          'height': 800.0,
        };
        final String data = jsonEncode(screenSize);
        _box.put(desktopWindowSizeKey, data);
        appPrint(e);
        return Result.success(const Size(400, 800));
      } catch (e2) {
        return Result.failure(
          LocalStorageFailure(
            'Failed to get desktop window size: $e',
            stackTrace,
          ),
        );
      }
    }
  }

  @override
  Future<Result<void>> changeDesktopWindowSize(Size value) async {
    try {
      final screenSize = {
        'width': value.width,
        'height': value.height,
      };
      final String data = jsonEncode(screenSize);
      await _box.put(desktopWindowSizeKey, data);
      return const Result.success(null);
    } catch (e, stackTrace) {
      return Result.failure(
        LocalStorageFailure('Failed to change desktop window size: $e', stackTrace),
      );
    }
  }

  ///* ******* Themes ******* */
  static const String brightnessKey = "ThemeBrightness";

  @override
  Result<Brightness> getBrightness() {
    try {
      final String? brightness = _box.get(brightnessKey) as String?;
      return Result.success(
        brightness == Brightness.light.toString() ? Brightness.light : Brightness.dark,
      );
    } catch (e, stackTrace) {
      return Result.failure(
        LocalStorageFailure('Failed to get brightness: $e', stackTrace),
      );
    }
  }

  @override
  Future<Result<void>> setBrightness(Brightness brightness) async {
    try {
      await _box.put(brightnessKey, brightness.toString());
      return const Result.success(null);
    } catch (e, stackTrace) {
      return Result.failure(
        LocalStorageFailure('Failed to set brightness: $e', stackTrace),
      );
    }
  }

  static const String themeUseMaterial3Key = "themeUseMaterial3";

  @override
  Result<bool> getUseMaterial3() {
    try {
      final bool? useMaterial3 = _box.get(themeUseMaterial3Key) as bool?;
      return Result.success(useMaterial3 ?? true);
    } catch (e, stackTrace) {
      return Result.failure(
        LocalStorageFailure('Failed to get useMaterial3: $e', stackTrace),
      );
    }
  }

  @override
  Future<Result<void>> setUseMaterial3(bool useMaterial3) async {
    try {
      await _box.put(themeUseMaterial3Key, useMaterial3);
      return const Result.success(null);
    } catch (e, stackTrace) {
      return Result.failure(
        LocalStorageFailure('Failed to set useMaterial3: $e', stackTrace),
      );
    }
  }

  static const String useOldThemeKey = "themeUseOldTheme";

  @override
  Result<bool> getUseOldTheme() {
    try {
      final bool? useOldTheme = _box.get(useOldThemeKey) as bool?;
      return Result.success(useOldTheme ?? false);
    } catch (e, stackTrace) {
      return Result.failure(
        LocalStorageFailure('Failed to get useOldTheme: $e', stackTrace),
      );
    }
  }

  @override
  Future<Result<void>> setUseOldTheme(bool useOldTheme) async {
    try {
      await _box.put(useOldThemeKey, useOldTheme);
      return const Result.success(null);
    } catch (e, stackTrace) {
      return Result.failure(
        LocalStorageFailure('Failed to set useOldTheme: $e', stackTrace),
      );
    }
  }

  static const String themeColorKey = "ThemeColor";

  @override
  Result<Color> getColor() {
    try {
      final int? colorValue = _box.get(themeColorKey) as int?;
      return Result.success(colorValue != null ? Color(colorValue) : Colors.brown);
    } catch (e, stackTrace) {
      return Result.failure(
        LocalStorageFailure('Failed to get color: $e', stackTrace),
      );
    }
  }

  @override
  Future<Result<void>> setColor(Color color) async {
    try {
      await _box.put(themeColorKey, color.toARGB32());
      return const Result.success(null);
    } catch (e, stackTrace) {
      return Result.failure(
        LocalStorageFailure('Failed to set color: $e', stackTrace),
      );
    }
  }

  ///* ******* app language ******* */

  static const String _localeKey = "locale";
  
  @override
  Result<Locale?> getLocale() {
    try {
      final value = _box.get(_localeKey) as String?;
      return Result.success(value == null ? null : Locale(value));
    } catch (e, stackTrace) {
      return Result.failure(
        LocalStorageFailure('Failed to get locale: $e', stackTrace),
      );
    }
  }

  @override
  Future<Result<void>> changeLocale(Locale locale) async {
    try {
      await _box.put(_localeKey, locale.languageCode);
      return const Result.success(null);
    } catch (e, stackTrace) {
      return Result.failure(
        LocalStorageFailure('Failed to change locale: $e', stackTrace),
      );
    }
  }

  ///* ******* timeRange ******* */

  static const String _statisticsTimeRangeKey = "statisticsTimeRange";
  
  @override
  Result<TimeRange> getStatisticsTimeRange() {
    try {
      final value = _box.get(_statisticsTimeRangeKey) as String?;
      return Result.success(value == null ? TimeRange.all : TimeRange.values.byName(value));
    } catch (e, stackTrace) {
      return Result.failure(
        LocalStorageFailure('Failed to get statistics time range: $e', stackTrace),
      );
    }
  }

  @override
  Future<Result<void>> changeStatisticsTimeRange(TimeRange timeRange) async {
    try {
      await _box.put(_statisticsTimeRangeKey, timeRange.name);
      return const Result.success(null);
    } catch (e, stackTrace) {
      return Result.failure(
        LocalStorageFailure('Failed to change statistics time range: $e', stackTrace),
      );
    }
  }
}
