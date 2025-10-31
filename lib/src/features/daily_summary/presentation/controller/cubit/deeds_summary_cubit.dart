// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:mudawanat_aleibadat/src/core/constants/deeds_columns.dart';
import 'package:mudawanat_aleibadat/src/core/di/injection_container.dart';
import 'package:mudawanat_aleibadat/src/core/extension/extension_string.dart';
import 'package:mudawanat_aleibadat/src/features/daily_deeds/domain/usecases/get_statistics.dart';
import 'package:mudawanat_aleibadat/src/features/daily_deeds/presentation/controller/bloc/deeds_calender_bloc.dart';
import 'package:mudawanat_aleibadat/src/features/daily_summary/data/models/stats_model.dart';

part 'deeds_summary_state.dart';

class DeedsSummaryCubit extends Cubit<DeedsSummaryState> {
  final DeedsCalenderBloc deedsCalenderBloc;
  final GetStatistics _getStatistics;
  late StreamSubscription deedsCalenderSubscription;

  DeedsSummaryCubit(
    this.deedsCalenderBloc, {
    GetStatistics? getStatistics,
  })  : _getStatistics = getStatistics ?? sl<GetStatistics>(),
        super(DeedsSummaryLoading()) {
    deedsCalenderSubscription = deedsCalenderBloc.stream.listen((state) {
      loadData();
    });
  }
  static const String fastingColumn = "fasting";

  Future loadData() async {
    final daysCountResult = await _getStatistics.getDaysCount();
    final int totalDays = daysCountResult.dataOrNull ?? 0;

    final List<Future> futures = [
      _loadFasting(totalDays),
      _loadObligatory(totalDays),
      _loadAdditional(totalDays),
      _loadAwrad(totalDays),
    ];

    final List results = await Future.wait(futures);

    final fastingElement = results[0];
    final obligatoryElements = results[1];
    final additionalElements = results[2];
    final awradElements = results[3];

    emit(
      DeedsSummaryLoaded(
        totalDays: totalDays,
        obligatoryElements: obligatoryElements as List<StatsElement>,
        additionalElements: additionalElements as List<StatsElement>,
        awradElements: awradElements as List<StatsElement>,
        fastingElement: fastingElement as StatsElement,
      ),
    );
  }

  Future<StatsElement> _loadFasting(int totalDays) async {
    final double percentage;
    final int count;

    if (totalDays == 0) {
      percentage = 1;
      count = 0;
    } else {
      final result = await _getStatistics.countNonZeroValues(fastingColumn);
      count = result.dataOrNull ?? 0;
      percentage = count / totalDays;
    }

    return StatsElement(
      label: fastingColumn.readableColumnName(),
      times: count,
      percentage: percentage,
    );
  }

  Future<List<StatsElement>> _loadObligatory(int totalDays) async {
    final List<StatsElement> elements = [];

    for (final element in obligatoryColumn) {
      final String label = element;
      final double percentage;
      final int times;

      if (totalDays == 0) {
        percentage = 1;
        times = 0;
      } else {
        final result = await _getStatistics.countNonZeroValues(label);
        times = result.dataOrNull ?? 0;

        percentage = times / totalDays;
      }

      elements.add(
        StatsElement(
          label: label.readableColumnName(),
          times: totalDays - times,
          percentage: percentage,
        ),
      );
    }
    return elements;
  }

  Future<List<StatsElement>> _loadAdditional(int totalDays) async {
    final List<StatsElement> elements = [];

    for (final element in additionalColumn) {
      final String label = element;
      final double percentage;
      final int times;
      final int count;

      if (totalDays == 0) {
        percentage = 1;
        times = 0;
        count = 0;
      } else {
        final sumResult = await _getStatistics.sumColumn(label);
        count = sumResult.dataOrNull ?? 0;
        final result = await _getStatistics.countNonZeroValues(label);
        times = result.dataOrNull ?? 0;
        percentage = times / totalDays;
      }

      elements.add(
        StatsElement(
          label: label.readableColumnName(),
          times: times,
          percentage: percentage,
          count: count,
        ),
      );
    }
    return elements;
  }

  Future<List<StatsElement>> _loadAwrad(int totalDays) async {
    final List<StatsElement> elements = [];
    for (final element in awradColumn) {
      final String label = element;
      final double percentage;
      final int times;
      final int count;

      if (totalDays == 0) {
        percentage = 1;
        times = 0;
        count = 0;
      } else {
        final sumResult = await _getStatistics.sumColumn(label);
        count = sumResult.dataOrNull ?? 0;
        final result = await _getStatistics.countNonZeroValues(label);
        times = result.dataOrNull ?? 0;
        percentage = times / totalDays;
      }

      elements.add(
        StatsElement(
          label: label.readableColumnName(),
          times: times,
          percentage: percentage,
          count: count,
        ),
      );
    }

    return elements;
  }

  @override
  Future<void> close() {
    deedsCalenderSubscription.cancel();
    return super.close();
  }
}
