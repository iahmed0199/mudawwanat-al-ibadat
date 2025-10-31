import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:mudawanat_aleibadat/src/core/constants/deeds_columns.dart';
import 'package:mudawanat_aleibadat/src/core/di/injection_container.dart';
import 'package:mudawanat_aleibadat/src/core/extension/extension_string.dart';
import 'package:mudawanat_aleibadat/src/core/repos/i_local_storage_repo.dart';
import 'package:mudawanat_aleibadat/src/features/daily_deeds/domain/usecases/get_statistics.dart';
import 'package:mudawanat_aleibadat/src/features/daily_deeds/presentation/controller/bloc/deeds_calender_bloc.dart';
import 'package:mudawanat_aleibadat/src/features/daily_statistics/data/models/plot_card_item.dart';
import 'package:mudawanat_aleibadat/src/features/daily_statistics/data/models/time_range.dart';

part 'deeds_statistics_state.dart';

class DeedsStatisticsCubit extends Cubit<DeedsStatisticsState> {
  final DeedsCalenderBloc deedsCalenderBloc;
  final GetStatistics _getStatistics;
  late StreamSubscription deedsCalenderSubscription;

  DeedsStatisticsCubit(
    this.deedsCalenderBloc, {
    GetStatistics? getStatistics,
  })  : _getStatistics = getStatistics ?? sl<GetStatistics>(),
        super(DeedsStatisticsLoading()) {
    deedsCalenderSubscription = deedsCalenderBloc.stream.listen((event) {
      init();
    });
  }

  Future init() async {
    final localStorageRepo = sl<ILocalStorageRepo>();
    final timeRangeResult = localStorageRepo.getStatisticsTimeRange();
    final TimeRange timeRange = timeRangeResult.dataOrNull ?? TimeRange.all;
    await loadData(timeRange);
  }

  Future loadData(TimeRange timeRange) async {
    final daysCountResult = await _getStatistics.getDaysCount();
    final totalDays = daysCountResult.dataOrNull ?? 0;

    final List<Future> futures = [
      _loadSeparatedAdditional(timeRange),
      _loadSeparatedObligatory(timeRange),
      _loadObligatory(timeRange),
      _loadAdditional(timeRange),
      _loadQuranData(timeRange),
      _loadAzkarData(timeRange),
    ];

    final List results = await Future.wait(futures);

    emit(
      DeedsStatisticsLoaded(
        timeRange: timeRange,
        totalDays: totalDays,
        additionalSeparatedSpots: results[0] as List<PlotCardItem>,
        obligatorySeparatedSpots: results[1] as List<PlotCardItem>,
        obligatorySpots: results[2] as List<FlSpot>,
        additionalSpots: results[3] as List<FlSpot>,
        quranSpots: results[4] as List<FlSpot>,
        azkarSpots: results[5] as List<FlSpot>,
      ),
    );
  }

  Future<List<FlSpot>> _loadObligatory(TimeRange timeRange) async {
    final List<FlSpot> spots = [];
    final result = await _getStatistics.getMapDateColumn(
      obligatoryColumn,
      timeRange.daysNumber(),
    );
    final map = result.dataOrNull ?? {};

    map.forEach((key, value) {
      spots.add(
        FlSpot(key.millisecondsSinceEpoch.toDouble(), value.toDouble()),
      );
    });

    return spots;
  }

  Future<List<PlotCardItem>> _loadSeparatedObligatory(
    TimeRange timeRange,
  ) async {
    final List<PlotCardItem> spots = [];

    for (final element in obligatoryColumn) {
      final spots0 = <FlSpot>[];
      final result = await _getStatistics.getMapDateColumn(
        [element],
        timeRange.daysNumber(),
      );
      final map = result.dataOrNull ?? {};

      map.forEach((key, value) {
        spots0.add(
          FlSpot(key.millisecondsSinceEpoch.toDouble(), value.toDouble()),
        );
      });

      spots.add(
        PlotCardItem(
          label: element.readableColumnName(),
          spots: spots0,
        ),
      );
    }
    return spots;
  }

  Future<List<FlSpot>> _loadAdditional(TimeRange timeRange) async {
    final List<FlSpot> spots = [];
    final result = await _getStatistics.getMapDateColumn(
      additionalColumn,
      timeRange.daysNumber(),
    );
    final map = result.dataOrNull ?? {};

    map.forEach((key, value) {
      spots.add(
        FlSpot(key.millisecondsSinceEpoch.toDouble(), value.toDouble()),
      );
    });

    return spots;
  }

  Future<List<PlotCardItem>> _loadSeparatedAdditional(
    TimeRange timeRange,
  ) async {
    final List<PlotCardItem> spots = [];

    for (final element in additionalColumn) {
      final spots0 = <FlSpot>[];
      final result = await _getStatistics.getMapDateColumn(
        [element],
        timeRange.daysNumber(),
      );
      final map = result.dataOrNull ?? {};

      map.forEach((key, value) {
        spots0.add(
          FlSpot(key.millisecondsSinceEpoch.toDouble(), value.toDouble()),
        );
      });

      spots.add(
        PlotCardItem(label: element.readableColumnName(), spots: spots0),
      );
    }

    return spots;
  }

  Future<List<FlSpot>> _loadQuranData(TimeRange timeRange) async {
    final List<FlSpot> spots = [];
    final result = await _getStatistics.getMapDateColumn(
      ["quran"],
      timeRange.daysNumber(),
    );
    final quranMap = result.dataOrNull ?? {};
    quranMap.forEach((key, value) {
      spots.add(
        FlSpot(key.millisecondsSinceEpoch.toDouble(), value.toDouble()),
      );
    });

    return spots;
  }

  Future<List<FlSpot>> _loadAzkarData(TimeRange timeRange) async {
    final List<FlSpot> spots = [];

    final result = await _getStatistics.getMapDateColumn(
      ["azkar"],
      timeRange.daysNumber(),
    );
    final azkarMap = result.dataOrNull ?? {};
    azkarMap.forEach((key, value) {
      spots.add(
        FlSpot(key.millisecondsSinceEpoch.toDouble(), value.toDouble()),
      );
    });

    return spots;
  }

  Future changeTimeRange(TimeRange timeRange) async {
    final state = this.state;
    if (state is! DeedsStatisticsLoaded) return;

    final localStorageRepo = sl<ILocalStorageRepo>();
    await localStorageRepo.changeStatisticsTimeRange(timeRange);
    loadData(timeRange);
  }

  @override
  Future<void> close() {
    deedsCalenderSubscription.cancel();
    return super.close();
  }
}
